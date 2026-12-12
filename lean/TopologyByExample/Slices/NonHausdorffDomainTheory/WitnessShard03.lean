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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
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
import TopologyByExample.Spaces.OrdinalSupportHomeo
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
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
import TopologyByExample.Theorems.CompactHausdorffProperties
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
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp1 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp2 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp4 := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp7 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp9 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp10 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp12 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp13 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp14 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp15 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp16 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp17 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp18 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp19 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp20 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp21 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp22 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp23 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp24 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp27 := (TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp32 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp33 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp34 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp35 := ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := (TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp37 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp38 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp39 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp40 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp41 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp42 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp43 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp44 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp45 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp46 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp47 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp48 := (TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp49 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp50 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp51 := TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp52 := TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp53 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp54 := (OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))
private noncomputable abbrev sp55 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp56 := (TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp57 := (TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp58 := (TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp61 := (TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp62 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev sp63 := (TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp64 := (TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp65 := OnePoint (TopologyByExample.ErdosSpace)
private theorem fact0 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
private theorem fact1 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4 : TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5 : TopologyByExample.TDSpace (sp36) :=
  propLogic93 _ _ _ fact4 Shared00.fact543 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(T1Space (sp36)) :=
  propLogic94 _ _ _ Shared00.fact547 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic94 _ _ _ Shared00.fact528 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(T2Space (sp36)) :=
  propLogic94 _ _ _ Shared00.fact549 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic94 _ _ _ Shared00.fact520 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic94 _ _ _ Shared00.fact550 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic94 _ _ _ Shared00.fact540 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact13 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
private theorem fact14 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact15 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact16 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic49 _ _ _ fact12 fact15 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact17 : ¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space) :=
  propLogic13 _ _ _ fact3 fact16 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact18 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic95 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space) :=
  propLogic10 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact20 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic95 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic10 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact22 : ¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact23 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic95 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic95 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact26 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic15 _ _ _ fact2 fact25 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact27 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic15 _ _ _ fact26 fact25 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact28 : TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact29 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic93 _ _ _ fact28 Shared00.fact516 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : CompactSpace (sp36) :=
  propLogic93 _ _ _ fact12 Shared00.fact507 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : LocallyCompactSpace (sp36) :=
  propLogic93 _ _ _ fact27 Shared00.fact529 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact33 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
private theorem fact35 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic108 _ _ _ _ fact33 fact2 fact34 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact36 : PrespectralSpace TopologyByExample.FortTwoToC.Space :=
  propLogic16 _ _ _ fact35 fact27 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact37 : PrespectralSpace (sp36) :=
  propLogic93 _ _ _ fact36 Shared00.fact510 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic94 _ _ _ Shared00.fact503 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic21 _ _ _ fact39 fact15 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic95 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic94 _ _ _ Shared00.fact551 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : ¬(Finite (sp36)) :=
  propLogic95 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact45 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact46 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic109 _ _ _ _ fact12 fact2 fact13 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
private theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic110 _ _ _ _ fact2 fact45 fact46 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact48 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact49 : ¬(Countable (sp36)) :=
  propLogic95 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic111 _ _ _ _ fact12 fact3 fact46 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact51 : ¬(FirstCountableTopology (sp36)) :=
  propLogic95 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(SecondCountableTopology (sp36)) :=
  propLogic95 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : ¬(BaireSpace (sp36)) :=
  propLogic94 _ _ _ Shared00.fact500 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact55 : T0Space (sp36) :=
  propLogic93 _ _ _ fact54 Shared00.fact545 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : TopologyByExample.TDSpace (sp58) :=
  propLogic76 _ _ _ Shared01.fact187 Shared03.fact209 («conditional_rule.sum-t-d» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact57 : T1Space (sp58) :=
  propLogic76 _ _ _ Shared01.fact162 Shared03.fact199 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact58 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic68 _ _ _ Shared03.fact205 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact59 : ¬(T2Space (sp58)) :=
  propLogic68 _ _ _ Shared03.fact212 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact60 : TopologyByExample.DSpace (sp58) :=
  propLogic76 _ _ _ Shared01.fact183 Shared03.fact200 («conditional_rule.sum-d-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact61 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic76 _ _ _ Shared01.fact190 Shared03.fact213 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact62 : TopologyByExample.SoberSpace (sp58) :=
  propLogic76 _ _ _ Shared01.fact180 Shared03.fact208 («conditional_rule.sum-sober» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact63 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic67 _ _ _ Shared01.fact165 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic67 _ _ _ Shared01.fact188 («conditional_rule.sum-scott» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact65 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic67 _ _ _ Shared01.fact168 («conditional_rule.sum-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact66 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic67 _ _ _ Shared01.fact177 («conditional_rule.sum-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact67 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic67 _ _ _ Shared01.fact181 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact68 : ¬(CompactSpace (sp58)) :=
  propLogic67 _ _ _ Shared01.fact179 («conditional_rule.sum-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact69 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic67 _ _ _ Shared01.fact176 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact70 : ¬(PrespectralSpace (sp58)) :=
  propLogic67 _ _ _ Shared01.fact167 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic76 _ _ _ Shared01.fact178 Shared03.fact189 («conditional_rule.sum-coherent» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact72 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic67 _ _ _ Shared01.fact186 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic67 _ _ _ Shared01.fact163 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact74 : ¬(Finite (sp58)) :=
  propLogic67 _ _ _ Shared01.fact184 («conditional_rule.sum-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact75 : ¬(Countable (sp58)) :=
  propLogic67 _ _ _ Shared01.fact182 («conditional_rule.sum-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact76 : ¬(FirstCountableTopology (sp58)) :=
  propLogic68 _ _ _ Shared03.fact204 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact77 : ¬(SecondCountableTopology (sp58)) :=
  propLogic68 _ _ _ Shared03.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact78 : ¬(BaireSpace (sp58)) :=
  propLogic67 _ _ _ Shared01.fact171 («conditional_rule.sum-baire» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact79 : T0Space (sp58) :=
  propLogic76 _ _ _ Shared01.fact189 Shared03.fact211 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact80 : T1Space (sp65) :=
  propLogic37 _ _ Shared01.fact162 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact81 : TopologyByExample.TDSpace (sp65) :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp65)))
private theorem fact82 : TopologyByExample.TDSpace (sp54) :=
  propLogic76 _ _ _ Shared03.fact209 fact81 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact83 : T1Space (sp54) :=
  propLogic76 _ _ _ Shared03.fact199 fact80 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact84 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic67 _ _ _ Shared03.fact205 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact85 : ¬(T2Space (sp65)) :=
  propLogic41 _ _ _ Shared01.fact175 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact86 : ¬(T2Space (sp54)) :=
  propLogic68 _ _ _ fact85 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact87 : TopologyByExample.DSpace (sp65) :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp65)))
private theorem fact88 : TopologyByExample.DSpace (sp54) :=
  propLogic76 _ _ _ Shared03.fact200 fact87 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact89 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic42 _ _ _ _ _ _ _ _ _ _ Shared01.fact161 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact90 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic76 _ _ _ Shared03.fact213 fact89 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact91 : TopologyByExample.SoberSpace (sp65) :=
  propLogic36 _ _ _ _ _ _ _ _ _ _ Shared01.fact161 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact92 : TopologyByExample.SoberSpace (sp54) :=
  propLogic76 _ _ _ Shared03.fact208 fact91 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact93 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact94 : TotallyDisconnectedSpace TopologyByExample.ErdosSpace :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact95 : ¬(LocallyConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic77 _ _ _ fact94 Shared01.fact164 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
private theorem fact96 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact97 : ¬(LocallyPathConnectedSpace (sp65)) :=
  propLogic40 _ _ fact96 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact98 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp65)))
private theorem fact99 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic68 _ _ _ fact98 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact100 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic10 _ _ _ fact81 fact98 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp65)))
private theorem fact101 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic68 _ _ _ fact100 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact102 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic34 _ _ _ _ _ _ _ _ _ _ Shared01.fact176 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact103 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp65)))
private theorem fact104 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp65)))
private theorem fact105 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic68 _ _ _ fact104 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact106 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic68 _ _ _ fact103 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact107 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic9 _ _ _ fact91 fact102 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp65)))
private theorem fact108 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic68 _ _ _ fact107 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact109 : CompactSpace (sp65) :=
  propLogic33 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact110 : CompactSpace (sp54) :=
  propLogic76 _ _ _ Shared03.fact190 fact109 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact111 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic68 _ _ _ fact102 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact112 : ¬(PrespectralSpace (sp65)) :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp65)))
private theorem fact113 : ¬(PrespectralSpace (sp54)) :=
  propLogic68 _ _ _ fact112 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact114 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic32 _ _ _ _ _ _ _ _ _ _ Shared01.fact161 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact115 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic76 _ _ _ Shared03.fact189 fact114 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact116 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic40 _ _ Shared01.fact186 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ErdosSpace)))
private theorem fact117 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic68 _ _ _ fact116 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic40 _ _ Shared01.fact163 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact119 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic68 _ _ _ fact118 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact120 : ¬(Finite (sp65)) :=
  propLogic38 _ _ Shared01.fact184 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact121 : ¬(Finite (sp54)) :=
  propLogic68 _ _ _ fact120 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact122 : ¬(Countable (sp65)) :=
  propLogic38 _ _ Shared01.fact182 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact123 : ¬(Countable (sp54)) :=
  propLogic68 _ _ _ fact122 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact124 : TopologyByExample.KCSpace (sp65) :=
  propLogic39 _ _ _ _ _ _ _ _ _ _ Shared01.fact161 Shared01.fact185 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact125 : TopologyByExample.UniqueSequentialLimitsSpace (sp65) :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp65)))
private theorem fact126 : ¬(FirstCountableTopology (sp65)) :=
  propLogic13 _ _ _ fact125 fact85 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp65)))
private theorem fact127 : ¬(FirstCountableTopology (sp54)) :=
  propLogic68 _ _ _ fact126 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact128 : ¬(SecondCountableTopology (sp65)) :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp65)))
private theorem fact129 : ¬(SecondCountableTopology (sp54)) :=
  propLogic68 _ _ _ fact128 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact130 : ¬(BaireSpace (sp65)) :=
  propLogic31 _ _ _ _ _ _ _ _ _ _ Shared01.fact171 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact131 : ¬(BaireSpace (sp54)) :=
  propLogic68 _ _ _ fact130 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact132 : T0Space (sp65) :=
  propLogic37 _ _ Shared01.fact189 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact133 : T0Space (sp54) :=
  propLogic76 _ _ _ Shared03.fact211 fact132 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp65)))
private theorem fact134 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic94 _ _ _ Shared02.fact703 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact135 : ¬(T1Space (sp23)) :=
  propLogic95 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact136 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic95 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact137 : ¬(T2Space (sp23)) :=
  propLogic95 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact138 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic94 _ _ _ Shared02.fact694 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact139 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic94 _ _ _ Shared02.fact707 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact140 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic94 _ _ _ Shared02.fact702 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact141 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic94 _ _ _ Shared02.fact684 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact142 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic94 _ _ _ Shared02.fact700 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact143 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic94 _ _ _ Shared02.fact685 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact144 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic94 _ _ _ Shared02.fact687 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact145 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic93 _ _ _ Shared00.fact109 Shared02.fact692 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact146 : CompactSpace (sp23) :=
  propLogic93 _ _ _ Shared00.fact100 Shared02.fact690 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact147 : LocallyCompactSpace (sp23) :=
  propLogic93 _ _ _ Shared00.fact125 Shared02.fact698 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact148 : PrespectralSpace (sp23) :=
  propLogic93 _ _ _ Shared00.fact104 Shared02.fact691 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact149 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic93 _ _ _ Shared00.fact97 Shared02.fact689 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact150 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic95 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact151 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic95 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact152 : ¬(Finite (sp23)) :=
  propLogic95 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact153 : ¬(Countable (sp23)) :=
  propLogic95 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact154 : ¬(FirstCountableTopology (sp23)) :=
  propLogic94 _ _ _ Shared02.fact696 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact155 : ¬(SecondCountableTopology (sp23)) :=
  propLogic95 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact156 : ¬(BaireSpace (sp23)) :=
  propLogic94 _ _ _ Shared02.fact686 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact157 : T0Space (sp23) :=
  propLogic93 _ _ _ Shared00.fact143 Shared02.fact704 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact158 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic94 _ _ _ Shared02.fact674 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact159 : ¬(T1Space (sp33)) :=
  propLogic95 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact160 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic95 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact161 : ¬(T2Space (sp33)) :=
  propLogic95 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact162 : TopologyByExample.DSpace (sp33) :=
  propLogic93 _ _ _ Shared00.fact112 Shared02.fact661 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact163 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic94 _ _ _ Shared02.fact680 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact164 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic94 _ _ _ Shared02.fact673 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact165 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic94 _ _ _ Shared02.fact649 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact166 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic94 _ _ _ Shared02.fact670 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact167 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic94 _ _ _ Shared02.fact650 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact168 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic94 _ _ _ Shared02.fact652 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact169 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic93 _ _ _ Shared00.fact109 Shared02.fact657 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact170 : CompactSpace (sp33) :=
  propLogic93 _ _ _ Shared00.fact100 Shared02.fact655 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact171 : LocallyCompactSpace (sp33) :=
  propLogic93 _ _ _ Shared00.fact125 Shared02.fact669 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact172 : PrespectralSpace (sp33) :=
  propLogic93 _ _ _ Shared00.fact104 Shared02.fact656 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact173 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic93 _ _ _ Shared00.fact97 Shared02.fact654 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact174 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic95 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact175 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic95 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact176 : ¬(Finite (sp33)) :=
  propLogic95 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact177 : ¬(Countable (sp33)) :=
  propLogic95 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact178 : ¬(FirstCountableTopology (sp33)) :=
  propLogic94 _ _ _ Shared02.fact666 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact179 : ¬(SecondCountableTopology (sp33)) :=
  propLogic95 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact180 : ¬(BaireSpace (sp33)) :=
  propLogic94 _ _ _ Shared02.fact651 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact181 : T0Space (sp33) :=
  propLogic93 _ _ _ Shared00.fact143 Shared02.fact675 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact182 : TopologyByExample.TDSpace (sp38) :=
  propLogic76 _ _ _ Shared00.fact142 Shared02.fact451 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact183 : ¬(T1Space (sp38)) :=
  propLogic67 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact184 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic68 _ _ _ Shared02.fact446 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact185 : ¬(T2Space (sp38)) :=
  propLogic68 _ _ _ Shared02.fact462 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact186 : TopologyByExample.DSpace (sp38) :=
  propLogic76 _ _ _ Shared00.fact112 Shared02.fact439 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact187 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic68 _ _ _ Shared02.fact445 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact188 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic68 _ _ _ Shared02.fact449 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact189 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic68 _ _ _ Shared02.fact468 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact190 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic68 _ _ _ Shared02.fact733 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact191 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic68 _ _ _ Shared02.fact472 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact192 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic68 _ _ _ Shared02.fact471 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact193 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic76 _ _ _ Shared00.fact109 Shared02.fact434 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact194 : CompactSpace (sp38) :=
  propLogic76 _ _ _ Shared00.fact100 Shared02.fact459 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact195 : LocallyCompactSpace (sp38) :=
  propLogic76 _ _ _ Shared00.fact125 Shared02.fact433 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact196 : PrespectralSpace (sp38) :=
  propLogic76 _ _ _ Shared00.fact104 Shared02.fact430 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact197 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic76 _ _ _ Shared00.fact97 Shared01.fact6 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact198 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic67 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact199 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic68 _ _ _ Shared02.fact466 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact200 : ¬(Finite (sp38)) :=
  propLogic68 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact201 : ¬(Countable (sp38)) :=
  propLogic67 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact202 : ¬(FirstCountableTopology (sp38)) :=
  propLogic68 _ _ _ Shared02.fact443 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact203 : ¬(SecondCountableTopology (sp38)) :=
  propLogic68 _ _ _ Shared02.fact492 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact204 : ¬(BaireSpace (sp38)) :=
  propLogic68 _ _ _ Shared02.fact424 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact205 : T0Space (sp38) :=
  propLogic76 _ _ _ Shared00.fact143 Shared02.fact454 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact206 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact207 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact208 : TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact207 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact209 : TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact210 : TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact207 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact211 : TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact212 : TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact213 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
private theorem fact214 : ¬(DiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact213 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact215 : ¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic13 _ _ _ fact207 fact214 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact216 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic10 _ _ _ fact208 fact215 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact217 : ¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic10 _ _ _ fact208 fact215 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact218 : ¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact219 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition220 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := by
  have h428 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  exact h428
private theorem fact221 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h429 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := condition220
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact222 : ¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic77 _ _ _ fact211 fact221 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact223 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic9 _ _ _ fact212 fact222 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact224 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic13 _ _ _ fact206 fact213 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact225 : ¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact226 : TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact209 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact227 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact228 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact229 : ¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact213 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact230 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
private theorem fact231 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact230 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact232 : ¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact233 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
private theorem fact234 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact233 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact235 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact236 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact231 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact237 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact207 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact238 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact411 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact239 : ¬(T1Space (sp35)) :=
  propLogic68 _ _ _ Shared01.fact415 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact240 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact405 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact241 : ¬(T2Space (sp35)) :=
  propLogic68 _ _ _ Shared01.fact416 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact242 : TopologyByExample.DSpace (sp63) :=
  propLogic15 _ _ _ Shared03.fact626 Shared03.fact560 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact243 : TopologyByExample.DSpace (sp35) :=
  propLogic76 _ _ _ fact242 Shared01.fact400 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact244 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact417 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact245 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact409 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact246 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic68 _ _ _ Shared01.fact381 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact247 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact407 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact248 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact382 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact249 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact384 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact250 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic15 _ _ _ Shared03.fact624 Shared03.fact555 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact251 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic76 _ _ _ fact250 Shared01.fact396 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition252 : Nonempty TopologyByExample.Telophase := by
  have h485 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition253 : Nonempty (WithDiscreteTopology ℝ) := by
  have h488 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h488
  have h489 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h488
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h489
  have h487 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h488
    let h_infinite := h489
    exact (inferInstance))
  exact h487
private theorem fact254 : ¬(CompactSpace (sp63)) :=
  have _h486 : Nonempty TopologyByExample.Telophase := condition252
  have _h490 : Nonempty (WithDiscreteTopology ℝ) := condition253
  propLogic46 _ _ _ Shared03.fact551 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact255 : ¬(CompactSpace (sp35)) :=
  propLogic67 _ _ _ fact254 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact256 : LocallyCompactSpace (sp63) :=
  propLogic15 _ _ _ Shared03.fact623 Shared03.fact540 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact257 : LocallyCompactSpace (sp35) :=
  propLogic76 _ _ _ fact256 Shared01.fact406 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact258 : ¬(PrespectralSpace (sp63)) :=
  have _h499 : Nonempty TopologyByExample.Telophase := condition252
  have _h500 : Nonempty (WithDiscreteTopology ℝ) := condition253
  propLogic48 _ _ _ Shared03.fact608 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact259 : ¬(PrespectralSpace (sp35)) :=
  propLogic67 _ _ _ fact258 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact260 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h505 : Nonempty TopologyByExample.Telophase := condition252
  have _h506 : Nonempty (WithDiscreteTopology ℝ) := condition253
  propLogic56 _ _ _ _ _ Shared03.fact618 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact261 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic67 _ _ _ fact260 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact262 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h511 : Nonempty TopologyByExample.Telophase := condition252
  have _h512 : Nonempty (WithDiscreteTopology ℝ) := condition253
  propLogic46 _ _ _ Shared03.fact567 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact263 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic67 _ _ _ fact262 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact264 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact418 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact265 : ¬(Finite (sp35)) :=
  propLogic68 _ _ _ Shared01.fact401 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact266 : ¬(Countable (sp63)) :=
  have _h521 : Nonempty TopologyByExample.Telophase := condition252
  have _h522 : Nonempty (WithDiscreteTopology ℝ) := condition253
  propLogic46 _ _ _ Shared03.fact557 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact267 : ¬(Countable (sp35)) :=
  propLogic67 _ _ _ fact266 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact268 : FirstCountableTopology (sp63) :=
  propLogic15 _ _ _ Shared03.fact629 Shared03.fact563 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact269 : FirstCountableTopology (sp35) :=
  propLogic76 _ _ _ fact268 Shared01.fact404 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact270 : ¬(SecondCountableTopology (sp63)) :=
  have _h531 : Nonempty TopologyByExample.Telophase := condition252
  propLogic40 _ _ Shared03.fact571 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact271 : ¬(SecondCountableTopology (sp35)) :=
  propLogic67 _ _ _ fact270 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact272 : ¬(BaireSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact383 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact273 : T0Space (sp63) :=
  propLogic15 _ _ _ Shared03.fact641 Shared03.fact575 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact274 : T0Space (sp35) :=
  propLogic76 _ _ _ fact273 Shared01.fact413 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact275 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic95 _ _ _ Shared02.fact798 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact276 : ¬(T1Space (sp49)) :=
  propLogic94 _ _ _ Shared03.fact579 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact277 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic94 _ _ _ Shared03.fact565 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact278 : ¬(T2Space (sp49)) :=
  propLogic94 _ _ _ Shared03.fact580 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact279 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic95 _ _ _ Shared02.fact790 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact280 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic95 _ _ _ Shared02.fact793 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact281 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic95 _ _ _ Shared02.fact797 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact282 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic95 _ _ _ Shared02.fact781 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact283 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic93 _ _ _ Shared02.fact796 Shared03.fact569 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact284 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic95 _ _ _ Shared02.fact783 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact285 : TopologyByExample.CSpace (sp49) :=
  propLogic93 _ _ _ Shared02.fact785 Shared03.fact548 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact286 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic93 _ _ _ Shared02.fact789 Shared03.fact556 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact287 : ¬(CompactSpace (sp49)) :=
  propLogic94 _ _ _ Shared03.fact552 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact288 : LocallyCompactSpace (sp49) :=
  propLogic93 _ _ _ Shared02.fact788 Shared03.fact566 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact289 : ¬(PrespectralSpace (sp49)) :=
  propLogic95 _ _ _ Shared02.fact782 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact290 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic94 _ _ _ Shared03.fact549 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact291 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic94 _ _ _ Shared03.fact568 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact292 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic94 _ _ _ Shared03.fact582 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact293 : ¬(Finite (sp49)) :=
  propLogic94 _ _ _ Shared03.fact562 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact294 : ¬(Countable (sp49)) :=
  propLogic94 _ _ _ Shared03.fact558 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact295 : FirstCountableTopology (sp49) :=
  propLogic93 _ _ _ Shared02.fact792 Shared03.fact564 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact296 : ¬(SecondCountableTopology (sp49)) :=
  propLogic94 _ _ _ Shared03.fact572 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact297 : ¬(BaireSpace (sp49)) :=
  propLogic95 _ _ _ Shared02.fact784 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact298 : T0Space (sp49) :=
  propLogic93 _ _ _ Shared02.fact778 Shared03.fact578 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp61)))
private theorem fact299 : TopologyByExample.TDSpace (sp28) :=
  propLogic76 _ _ _ Shared00.fact142 Shared01.fact685 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact300 : ¬(T1Space (sp28)) :=
  propLogic67 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact301 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic67 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact302 : ¬(T2Space (sp28)) :=
  propLogic67 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact303 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic68 _ _ _ Shared01.fact672 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact304 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic68 _ _ _ Shared01.fact691 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact305 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic68 _ _ _ Shared01.fact684 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact306 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic68 _ _ _ Shared01.fact652 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact307 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic68 _ _ _ Shared01.fact681 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact308 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic68 _ _ _ Shared01.fact653 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact309 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic68 _ _ _ Shared01.fact658 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact310 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic76 _ _ _ Shared00.fact109 Shared01.fact666 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact311 : CompactSpace (sp28) :=
  propLogic76 _ _ _ Shared00.fact100 Shared01.fact662 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact312 : LocallyCompactSpace (sp28) :=
  propLogic76 _ _ _ Shared00.fact125 Shared01.fact679 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact313 : ¬(PrespectralSpace (sp28)) :=
  propLogic68 _ _ _ Shared01.fact663 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact314 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic68 _ _ _ Shared01.fact660 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact315 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic67 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact316 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic67 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact317 : ¬(Finite (sp28)) :=
  propLogic67 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact318 : ¬(Countable (sp28)) :=
  propLogic67 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact319 : FirstCountableTopology (sp28) :=
  propLogic76 _ _ _ Shared00.fact119 Shared01.fact675 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact320 : ¬(SecondCountableTopology (sp28)) :=
  propLogic67 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact321 : ¬(BaireSpace (sp28)) :=
  propLogic68 _ _ _ Shared01.fact654 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact322 : T0Space (sp28) :=
  propLogic76 _ _ _ Shared00.fact143 Shared01.fact687 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact323 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic43 _ _ fact275 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition324 : Nonempty TopologyByExample.RealScottSpace := by
  have h640 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h640
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition325 : Nonempty (sp49) := by
  have h641 : Nonempty TopologyByExample.RealScottSpace := condition324
  let : Nonempty TopologyByExample.RealScottSpace := h641
  have h639 : Nonempty (sp49) := inferInstance
  exact h639
private theorem fact326 : ¬(T1Space (sp30)) :=
  have _h642 : Nonempty (sp49) := condition325
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact327 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h645 : Nonempty (sp49) := condition325
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact328 : ¬(T2Space (sp30)) :=
  have _h648 : Nonempty (sp49) := condition325
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact329 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic43 _ _ fact279 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact330 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic43 _ _ fact280 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact331 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic43 _ _ fact281 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact332 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic43 _ _ fact282 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact333 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic44 _ _ fact283 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact334 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic43 _ _ fact284 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact335 : TopologyByExample.CSpace (sp30) :=
  propLogic44 _ _ fact285 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact336 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic44 _ _ fact286 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact337 : CompactSpace (sp30) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact338 : LocallyCompactSpace (sp30) :=
  propLogic44 _ _ fact288 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact339 : ¬(PrespectralSpace (sp30)) :=
  propLogic43 _ _ fact289 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact340 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic43 _ _ fact290 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact341 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic43 _ _ fact291 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact342 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h677 : Nonempty (sp49) := condition325
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact343 : ¬(Finite (sp30)) :=
  propLogic43 _ _ fact293 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact344 : ¬(Countable (sp30)) :=
  propLogic43 _ _ fact294 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact345 : FirstCountableTopology (sp30) :=
  propLogic44 _ _ fact295 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact346 : ¬(SecondCountableTopology (sp30)) :=
  propLogic43 _ _ fact296 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact347 : ¬(BaireSpace (sp30)) :=
  propLogic43 _ _ fact297 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact348 : T0Space (sp30) :=
  propLogic44 _ _ fact298 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact349 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic67 _ _ _ Shared03.fact370 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact350 : ¬(T1Space (sp22)) :=
  propLogic67 _ _ _ Shared03.fact643 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact351 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic67 _ _ _ Shared03.fact632 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact352 : ¬(T2Space (sp22)) :=
  propLogic67 _ _ _ Shared03.fact645 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact353 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic67 _ _ _ Shared03.fact682 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact354 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic68 _ _ _ fact353 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact355 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic67 _ _ _ Shared03.fact696 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact356 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic68 _ _ _ fact355 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact357 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic67 _ _ _ Shared03.fact697 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact358 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic68 _ _ _ fact357 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact359 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic67 _ _ _ Shared03.fact427 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact360 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic76 _ _ _ Shared03.fact768 Shared03.fact569 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact361 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic76 _ _ _ Shared00.fact253 fact360 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact362 : TopologyByExample.BSpace (sp50) :=
  propLogic76 _ _ _ Shared03.fact905 Shared03.fact536 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact363 : TopologyByExample.BSpace (sp22) :=
  propLogic76 _ _ _ Shared03.fact344 fact362 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact364 : TopologyByExample.CSpace (sp50) :=
  propLogic76 _ _ _ Shared03.fact910 Shared03.fact548 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact365 : TopologyByExample.CSpace (sp22) :=
  propLogic76 _ _ _ Shared03.fact345 fact364 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact366 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic76 _ _ _ Shared03.fact675 Shared03.fact556 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact367 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic76 _ _ _ Shared03.fact360 fact366 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact368 : ¬(CompactSpace (sp50)) :=
  propLogic68 _ _ _ Shared03.fact552 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact369 : ¬(CompactSpace (sp22)) :=
  propLogic68 _ _ _ fact368 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact370 : LocallyCompactSpace (sp50) :=
  propLogic76 _ _ _ Shared03.fact674 Shared03.fact566 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact371 : LocallyCompactSpace (sp22) :=
  propLogic76 _ _ _ Shared03.fact346 fact370 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact372 : PrespectralSpace (sp50) :=
  propLogic76 _ _ _ Shared03.fact669 Shared03.fact554 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact373 : PrespectralSpace (sp22) :=
  propLogic76 _ _ _ Shared03.fact357 fact372 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact374 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic68 _ _ _ Shared03.fact549 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact375 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic68 _ _ _ fact374 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact376 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic68 _ _ _ Shared03.fact568 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact377 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic68 _ _ _ fact376 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact378 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic67 _ _ _ Shared03.fact849 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact379 : ¬(Finite (sp22)) :=
  propLogic67 _ _ _ Shared03.fact631 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact380 : ¬(Countable (sp50)) :=
  propLogic68 _ _ _ Shared03.fact558 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact381 : ¬(Countable (sp22)) :=
  propLogic68 _ _ _ fact380 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact382 : FirstCountableTopology (sp50) :=
  propLogic76 _ _ _ Shared03.fact685 Shared03.fact564 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact383 : FirstCountableTopology (sp22) :=
  propLogic76 _ _ _ Shared03.fact365 fact382 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact384 : ¬(SecondCountableTopology (sp50)) :=
  propLogic68 _ _ _ Shared03.fact572 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact385 : ¬(SecondCountableTopology (sp22)) :=
  propLogic68 _ _ _ fact384 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact386 : ¬(BaireSpace (sp50)) :=
  propLogic67 _ _ _ Shared03.fact659 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact387 : ¬(BaireSpace (sp22)) :=
  propLogic68 _ _ _ fact386 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact388 : T0Space (sp50) :=
  propLogic76 _ _ _ Shared03.fact695 Shared03.fact578 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact389 : T0Space (sp22) :=
  propLogic76 _ _ _ Shared03.fact372 fact388 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact390 : TopologyByExample.TDSpace (sp50) :=
  propLogic76 _ _ _ Shared03.fact699 Shared03.fact577 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact391 : ¬(T1Space (sp50)) :=
  propLogic67 _ _ _ Shared03.fact703 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact392 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic67 _ _ _ Shared03.fact688 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact393 : ¬(T2Space (sp50)) :=
  propLogic67 _ _ _ Shared03.fact705 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact394 : AlexandrovDiscrete (sp50) :=
  propLogic76 _ _ _ Shared03.fact673 Shared03.fact534 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact395 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic67 _ _ _ Shared03.fact709 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact396 : ¬(Finite (sp50)) :=
  propLogic67 _ _ _ Shared03.fact687 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp61)))
private theorem fact397 : TopologyByExample.TDSpace (sp19) :=
  propLogic93 _ _ _ Shared00.fact142 Shared00.fact543 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact398 : ¬(T1Space (sp19)) :=
  propLogic95 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact399 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic95 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact400 : ¬(T2Space (sp19)) :=
  propLogic95 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact401 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic94 _ _ _ Shared00.fact520 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact402 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic94 _ _ _ Shared00.fact550 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact403 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic94 _ _ _ Shared00.fact540 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact404 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic94 _ _ _ Shared00.fact495 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact405 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic94 _ _ _ Shared00.fact533 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact406 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic94 _ _ _ Shared00.fact498 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic94 _ _ _ Shared00.fact501 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact408 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic93 _ _ _ Shared00.fact109 Shared00.fact516 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact409 : CompactSpace (sp19) :=
  propLogic93 _ _ _ Shared00.fact100 Shared00.fact507 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact410 : LocallyCompactSpace (sp19) :=
  propLogic93 _ _ _ Shared00.fact125 Shared00.fact529 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact411 : PrespectralSpace (sp19) :=
  propLogic93 _ _ _ Shared00.fact104 Shared00.fact510 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact412 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic94 _ _ _ Shared00.fact503 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact413 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic95 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic95 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(Finite (sp19)) :=
  propLogic95 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact416 : ¬(Countable (sp19)) :=
  propLogic95 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact417 : FirstCountableTopology (sp19) :=
  propLogic93 _ _ _ Shared00.fact119 Shared00.fact526 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact418 : ¬(SecondCountableTopology (sp19)) :=
  propLogic95 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact419 : ¬(BaireSpace (sp19)) :=
  propLogic94 _ _ _ Shared00.fact500 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact420 : T0Space (sp19) :=
  propLogic93 _ _ _ Shared00.fact143 Shared00.fact545 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact421 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic68 _ _ _ Shared01.fact411 («conditional_rule.sum-t-d» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact422 : ¬(T1Space (sp4)) :=
  propLogic68 _ _ _ Shared01.fact415 («conditional_rule.sum-t1» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact423 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic68 _ _ _ Shared01.fact405 («conditional_rule.sum-kc-space» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact424 : ¬(T2Space (sp4)) :=
  propLogic68 _ _ _ Shared01.fact416 («conditional_rule.sum-t2» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact425 : TopologyByExample.DSpace (sp41) :=
  propLogic16 _ _ _ Shared00.fact112 Shared03.fact243 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact426 : TopologyByExample.DSpace (sp4) :=
  propLogic76 _ _ _ fact425 Shared01.fact400 («conditional_rule.sum-d-space» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact427 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic68 _ _ _ Shared01.fact417 («conditional_rule.sum-well-filtered» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact428 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic68 _ _ _ Shared01.fact409 («conditional_rule.sum-sober» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact429 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic68 _ _ _ Shared01.fact381 («conditional_rule.sum-alexandrov» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact430 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic68 _ _ _ Shared01.fact407 («conditional_rule.sum-scott» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact431 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic68 _ _ _ Shared01.fact382 («conditional_rule.sum-b-space» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact432 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic68 _ _ _ Shared01.fact384 («conditional_rule.sum-c-space» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact433 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic16 _ _ _ Shared00.fact109 Shared03.fact359 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact434 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic76 _ _ _ fact433 Shared01.fact396 («conditional_rule.sum-core-compact» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact435 : CompactSpace (sp41) :=
  propLogic16 _ _ _ Shared00.fact100 Shared03.fact353 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact436 : CompactSpace (sp4) :=
  propLogic76 _ _ _ fact435 Shared01.fact389 («conditional_rule.sum-compact» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact437 : LocallyCompactSpace (sp41) :=
  propLogic16 _ _ _ Shared00.fact125 Shared03.fact340 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact438 : LocallyCompactSpace (sp4) :=
  propLogic76 _ _ _ fact437 Shared01.fact406 («conditional_rule.sum-locally-compact» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact439 : PrespectralSpace (sp41) :=
  propLogic16 _ _ _ Shared00.fact104 Shared03.fact339 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact440 : PrespectralSpace (sp4) :=
  propLogic76 _ _ _ fact439 Shared01.fact392 («conditional_rule.sum-compact-open-basis» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition441 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h878 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h878
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition442 : Nonempty (sp59) := by
  have h879 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition441
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h879
  have h877 : Nonempty (sp59) := inferInstance
  exact h877
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition443 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h881 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h881
private theorem fact444 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  have _h880 : Nonempty (sp59) := condition442
  have _h882 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic66 _ _ _ _ _ Shared03.fact236 («conditional_rule.product-coherent-transfers» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact445 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic67 _ _ _ fact444 («conditional_rule.sum-coherent» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact446 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  have _h887 : Nonempty (sp59) := condition442
  have _h888 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact257 («conditional_rule.product-noetherian» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact447 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic67 _ _ _ fact446 («conditional_rule.sum-noetherian» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact448 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic68 _ _ _ Shared01.fact418 («conditional_rule.sum-zero-dimensional» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact449 : ¬(Finite (sp4)) :=
  propLogic68 _ _ _ Shared01.fact401 («conditional_rule.sum-finite» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact450 : ¬(Countable (sp41)) :=
  have _h897 : Nonempty (sp59) := condition442
  have _h898 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact239 («conditional_rule.product-countable» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact451 : ¬(Countable (sp4)) :=
  propLogic67 _ _ _ fact450 («conditional_rule.sum-countable» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact452 : FirstCountableTopology (sp41) :=
  propLogic16 _ _ _ Shared00.fact119 Shared03.fact252 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact453 : FirstCountableTopology (sp4) :=
  propLogic76 _ _ _ fact452 Shared01.fact404 («conditional_rule.sum-first-countable» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact454 : ¬(SecondCountableTopology (sp41)) :=
  have _h907 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic40 _ _ Shared00.fact131 («conditional_rule.product-second-countable-first-factor» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact455 : ¬(SecondCountableTopology (sp4)) :=
  propLogic67 _ _ _ fact454 («conditional_rule.sum-second-countable» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact456 : ¬(BaireSpace (sp4)) :=
  propLogic68 _ _ _ Shared01.fact383 («conditional_rule.sum-baire» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact457 : T0Space (sp41) :=
  propLogic16 _ _ _ Shared00.fact143 Shared03.fact274 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact458 : T0Space (sp4) :=
  propLogic76 _ _ _ fact457 Shared01.fact413 («conditional_rule.sum-t0» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact459 : TopologyByExample.TDSpace (sp29) :=
  propLogic93 _ _ _ Shared00.fact142 Shared03.fact271 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact460 : ¬(T1Space (sp29)) :=
  propLogic95 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact461 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic95 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact462 : ¬(T2Space (sp29)) :=
  propLogic95 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact463 : TopologyByExample.DSpace (sp29) :=
  propLogic93 _ _ _ Shared00.fact112 Shared03.fact244 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact464 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic94 _ _ _ Shared03.fact279 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact465 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic94 _ _ _ Shared03.fact267 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact466 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic94 _ _ _ Shared03.fact221 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact467 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic94 _ _ _ Shared03.fact261 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact468 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic94 _ _ _ Shared03.fact225 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact469 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic94 _ _ _ Shared03.fact234 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact470 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic93 _ _ _ Shared00.fact109 Shared03.fact483 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact471 : CompactSpace (sp29) :=
  propLogic93 _ _ _ Shared00.fact100 Shared03.fact477 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact472 : LocallyCompactSpace (sp29) :=
  propLogic93 _ _ _ Shared00.fact125 Shared03.fact486 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact473 : PrespectralSpace (sp29) :=
  propLogic93 _ _ _ Shared00.fact104 Shared03.fact480 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact474 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic94 _ _ _ Shared03.fact237 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact475 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic95 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact476 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic95 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact477 : ¬(Finite (sp29)) :=
  propLogic95 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact478 : ¬(Countable (sp29)) :=
  propLogic95 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact479 : FirstCountableTopology (sp29) :=
  propLogic93 _ _ _ Shared00.fact119 Shared03.fact253 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact480 : ¬(SecondCountableTopology (sp29)) :=
  propLogic95 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact481 : ¬(BaireSpace (sp29)) :=
  propLogic94 _ _ _ Shared03.fact232 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact482 : T0Space (sp29) :=
  propLogic93 _ _ _ Shared00.fact143 Shared03.fact275 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact483 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
private theorem fact484 : T2Space TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact483 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact485 : T1Space TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact484 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
private theorem fact486 : TopologyByExample.TDSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact485 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.DoubleArrow)))
private theorem fact487 : TopologyByExample.TDSpace (sp48) :=
  propLogic93 _ _ _ fact486 Shared03.fact271 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact488 : T1Space (sp48) :=
  propLogic93 _ _ _ fact485 Shared03.fact487 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact489 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic94 _ _ _ Shared03.fact485 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact490 : ¬(T2Space (sp48)) :=
  propLogic94 _ _ _ Shared03.fact489 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact491 : TopologyByExample.DSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact485 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact492 : TopologyByExample.DSpace (sp48) :=
  propLogic93 _ _ _ fact491 Shared03.fact244 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact493 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic94 _ _ _ Shared03.fact279 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact494 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic94 _ _ _ Shared03.fact267 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact495 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
private theorem fact496 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
private theorem fact497 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic13 _ _ _ fact495 fact496 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact498 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic0 _ _ fact497 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact499 : ¬(AlexandrovDiscrete TopologyByExample.DoubleArrow) :=
  propLogic13 _ _ _ fact485 fact498 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
private theorem fact500 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic95 _ _ _ fact499 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact501 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow) :=
  propLogic10 _ _ _ fact486 fact499 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact502 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic95 _ _ _ fact501 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact503 : ¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow) :=
  propLogic10 _ _ _ fact486 fact499 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact504 : ¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow) :=
  propLogic0 _ _ fact503 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact505 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic95 _ _ _ fact504 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact506 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic95 _ _ _ fact503 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact507 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact508 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1012 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h1011 : CompactSpace TopologyByExample.DoubleArrow := propLogic3 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact507 h1012
    exact h1011
private theorem fact509 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact508 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact510 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic15 _ _ _ fact484 fact509 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem fact511 : LocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic15 _ _ _ fact510 fact509 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact512 : TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact511 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact513 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic93 _ _ _ fact512 Shared03.fact483 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact514 : CompactSpace (sp48) :=
  propLogic93 _ _ _ fact508 Shared03.fact477 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact515 : LocallyCompactSpace (sp48) :=
  propLogic93 _ _ _ fact511 Shared03.fact486 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact516 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact483 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact517 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic29 _ _ _ _ fact484 fact516 fact509 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
private theorem fact518 : PrespectralSpace TopologyByExample.DoubleArrow :=
  propLogic16 _ _ _ fact517 fact511 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.DoubleArrow)))
private theorem fact519 : PrespectralSpace (sp48) :=
  propLogic93 _ _ _ fact518 Shared03.fact480 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact520 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic94 _ _ _ Shared03.fact237 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact521 : TopologyByExample.SoberSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact484 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.DoubleArrow)))
private theorem fact522 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
private theorem fact523 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
private theorem fact524 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow) :=
  propLogic88 _ _ _ _ fact521 fact522 fact523 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact525 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic95 _ _ _ fact524 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact526 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic94 _ _ _ Shared03.fact490 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact527 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic0 _ _ fact496 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact528 : ¬(Finite (sp48)) :=
  propLogic95 _ _ _ fact527 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact529 : ¬(Countable (sp48)) :=
  propLogic95 _ _ _ fact523 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact530 : FirstCountableTopology (sp48) :=
  propLogic93 _ _ _ fact522 Shared03.fact253 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact531 : ¬(SecondCountableTopology (sp48)) :=
  propLogic95 _ _ _ fact496 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact532 : ¬(BaireSpace (sp48)) :=
  propLogic94 _ _ _ Shared03.fact232 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact533 : T0Space TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact485 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
private theorem fact534 : T0Space (sp48) :=
  propLogic93 _ _ _ fact533 Shared03.fact275 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact535 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic95 _ _ _ Shared03.fact945 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact536 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic68 _ _ _ fact535 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact537 : ¬(T1Space (sp1)) :=
  propLogic67 _ _ _ Shared03.fact703 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact538 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact688 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact539 : ¬(T2Space (sp1)) :=
  propLogic67 _ _ _ Shared03.fact705 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact540 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact682 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact541 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact696 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact542 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact697 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact543 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic95 _ _ _ Shared03.fact946 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact544 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic68 _ _ _ fact543 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact545 : TopologyByExample.CSpace (sp39) :=
  propLogic16 _ _ _ Shared00.fact96 Shared03.fact379 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact546 : TopologyByExample.DSpace (sp39) :=
  propLogic16 _ _ _ Shared00.fact112 Shared03.fact380 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact547 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic20 _ _ _ fact545 fact546 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp39)))
private theorem fact548 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic93 _ _ _ Shared03.fact972 fact547 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact549 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic76 _ _ _ Shared03.fact768 fact548 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact550 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic95 _ _ _ Shared03.fact949 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact551 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic68 _ _ _ fact550 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact552 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic95 _ _ _ Shared03.fact948 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact553 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic68 _ _ _ fact552 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact554 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic16 _ _ _ Shared00.fact109 Shared03.fact864 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact555 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic93 _ _ _ Shared03.fact963 fact554 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact556 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic76 _ _ _ Shared03.fact675 fact555 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact557 : CompactSpace (sp39) :=
  propLogic16 _ _ _ Shared00.fact100 Shared03.fact389 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact558 : CompactSpace (sp9) :=
  propLogic93 _ _ _ Shared03.fact957 fact557 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact559 : CompactSpace (sp1) :=
  propLogic76 _ _ _ Shared03.fact666 fact558 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact560 : LocallyCompactSpace (sp39) :=
  propLogic16 _ _ _ Shared00.fact125 Shared03.fact377 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact561 : LocallyCompactSpace (sp9) :=
  propLogic93 _ _ _ Shared03.fact962 fact560 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact562 : LocallyCompactSpace (sp1) :=
  propLogic76 _ _ _ Shared03.fact674 fact561 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact563 : PrespectralSpace (sp39) :=
  propLogic16 _ _ _ Shared00.fact104 Shared03.fact859 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact564 : PrespectralSpace (sp9) :=
  propLogic93 _ _ _ Shared03.fact960 fact563 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact565 : PrespectralSpace (sp1) :=
  propLogic76 _ _ _ Shared03.fact669 fact564 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition566 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1122 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1122
private theorem fact567 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  have _h1121 : Nonempty (sp59) := condition442
  have _h1123 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic66 _ _ _ _ _ Shared03.fact386 («conditional_rule.product-coherent-transfers» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact568 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic94 _ _ _ fact567 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact569 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic68 _ _ _ fact568 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact570 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have _h1130 : Nonempty (sp59) := condition442
  have _h1131 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic67 _ _ _ Shared00.fact113 («conditional_rule.product-noetherian» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact571 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic94 _ _ _ fact570 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact572 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic68 _ _ _ fact571 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact573 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact709 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact574 : ¬(Finite (sp1)) :=
  propLogic67 _ _ _ Shared03.fact687 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact575 : ¬(Countable (sp39)) :=
  have _h1142 : Nonempty (sp59) := condition442
  have _h1143 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic67 _ _ _ Shared00.fact111 («conditional_rule.product-countable» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact576 : ¬(Countable (sp9)) :=
  propLogic94 _ _ _ fact575 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact577 : ¬(Countable (sp1)) :=
  propLogic68 _ _ _ fact576 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact578 : FirstCountableTopology (sp39) :=
  propLogic16 _ _ _ Shared00.fact119 Shared03.fact400 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact579 : FirstCountableTopology (sp9) :=
  propLogic93 _ _ _ Shared03.fact968 fact578 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact580 : FirstCountableTopology (sp1) :=
  propLogic76 _ _ _ Shared03.fact685 fact579 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact581 : ¬(SecondCountableTopology (sp39)) :=
  have _h1156 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic40 _ _ Shared00.fact131 («conditional_rule.product-second-countable-first-factor» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact582 : ¬(SecondCountableTopology (sp9)) :=
  propLogic94 _ _ _ fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact583 : ¬(SecondCountableTopology (sp1)) :=
  propLogic68 _ _ _ fact582 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact584 : ¬(BaireSpace (sp1)) :=
  propLogic67 _ _ _ Shared03.fact659 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact585 : T0Space (sp39) :=
  propLogic16 _ _ _ Shared00.fact143 Shared03.fact410 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact586 : T0Space (sp9) :=
  propLogic93 _ _ _ Shared03.fact944 fact585 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact587 : T0Space (sp1) :=
  propLogic76 _ _ _ Shared03.fact695 fact586 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact588 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic94 _ _ _ Shared02.fact987 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact589 : ¬(T1Space (sp3)) :=
  propLogic95 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact590 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic95 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact591 : ¬(T2Space (sp3)) :=
  propLogic95 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact592 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic94 _ _ _ Shared02.fact968 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact593 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic94 _ _ _ Shared02.fact994 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact594 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic94 _ _ _ Shared02.fact985 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact595 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic94 _ _ _ Shared02.fact943 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact596 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic93 _ _ _ Shared00.fact129 Shared02.fact981 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact597 : TopologyByExample.BSpace (sp3) :=
  propLogic93 _ _ _ Shared00.fact86 Shared02.fact947 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact598 : TopologyByExample.CSpace (sp3) :=
  propLogic93 _ _ _ Shared00.fact96 Shared02.fact951 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact599 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic93 _ _ _ Shared00.fact109 Shared02.fact964 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact600 : CompactSpace (sp3) :=
  propLogic93 _ _ _ Shared00.fact100 Shared02.fact957 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact601 : LocallyCompactSpace (sp3) :=
  propLogic93 _ _ _ Shared00.fact125 Shared02.fact976 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact602 : PrespectralSpace (sp3) :=
  propLogic93 _ _ _ Shared00.fact104 Shared02.fact960 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact603 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic94 _ _ _ Shared02.fact954 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact604 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic95 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact605 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic95 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact606 : ¬(Finite (sp3)) :=
  propLogic95 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact607 : ¬(Countable (sp3)) :=
  propLogic95 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact608 : FirstCountableTopology (sp3) :=
  propLogic93 _ _ _ Shared00.fact119 Shared02.fact973 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact609 : ¬(SecondCountableTopology (sp3)) :=
  propLogic95 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact610 : ¬(BaireSpace (sp3)) :=
  propLogic94 _ _ _ Shared02.fact948 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact611 : T0Space (sp3) :=
  propLogic93 _ _ _ Shared00.fact143 Shared02.fact991 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact612 : TopologyByExample.TDSpace (sp39) :=
  propLogic16 _ _ _ Shared00.fact142 Shared03.fact411 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact613 : TopologyByExample.TDSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact699 fact612 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact614 : ¬(T1Space (sp15)) :=
  propLogic67 _ _ _ Shared03.fact703 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact615 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic67 _ _ _ Shared03.fact688 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact616 : ¬(T2Space (sp15)) :=
  propLogic67 _ _ _ Shared03.fact705 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact617 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic67 _ _ _ Shared03.fact682 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact618 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic67 _ _ _ Shared03.fact696 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact619 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic67 _ _ _ Shared03.fact697 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact620 : AlexandrovDiscrete (sp59) :=
  propLogic17 _ _ _ Shared00.fact81 Shared02.fact120 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact621 : AlexandrovDiscrete (sp39) :=
  propLogic16 _ _ _ fact620 Shared03.fact376 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact622 : AlexandrovDiscrete (sp15) :=
  propLogic76 _ _ _ Shared03.fact673 fact621 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact623 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact768 fact547 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact624 : TopologyByExample.BSpace (sp39) :=
  propLogic16 _ _ _ Shared00.fact86 Shared03.fact378 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact625 : TopologyByExample.BSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact905 fact624 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact626 : TopologyByExample.CSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact910 fact545 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact627 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact675 fact554 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact628 : CompactSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact666 fact557 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact629 : LocallyCompactSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact674 fact560 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact630 : PrespectralSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact669 fact563 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact631 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic68 _ _ _ fact567 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact632 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic68 _ _ _ fact570 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact633 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic67 _ _ _ Shared03.fact709 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact634 : ¬(Finite (sp15)) :=
  propLogic67 _ _ _ Shared03.fact687 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact635 : ¬(Countable (sp15)) :=
  propLogic68 _ _ _ fact575 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact636 : FirstCountableTopology (sp15) :=
  propLogic76 _ _ _ Shared03.fact685 fact578 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact637 : ¬(SecondCountableTopology (sp15)) :=
  propLogic68 _ _ _ fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact638 : ¬(BaireSpace (sp15)) :=
  propLogic67 _ _ _ Shared03.fact659 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact639 : T0Space (sp15) :=
  propLogic76 _ _ _ Shared03.fact695 fact585 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact640 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic68 _ _ _ Shared01.fact1129 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact641 : ¬(T1Space (sp17)) :=
  propLogic67 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact642 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic67 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact643 : ¬(T2Space (sp17)) :=
  propLogic67 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact644 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic68 _ _ _ Shared01.fact1116 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact645 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic68 _ _ _ Shared01.fact1132 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact646 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic68 _ _ _ Shared01.fact1127 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact647 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic68 _ _ _ Shared01.fact1093 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact648 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic76 _ _ _ Shared00.fact129 Shared01.fact1124 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact649 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic68 _ _ _ Shared01.fact1096 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact650 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic68 _ _ _ Shared01.fact1100 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact651 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic76 _ _ _ Shared00.fact109 Shared01.fact1114 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact652 : ¬(CompactSpace (sp17)) :=
  propLogic68 _ _ _ Shared01.fact1106 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact653 : LocallyCompactSpace (sp17) :=
  propLogic76 _ _ _ Shared00.fact125 Shared01.fact1121 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact654 : ¬(PrespectralSpace (sp17)) :=
  propLogic68 _ _ _ Shared01.fact1107 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact655 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic76 _ _ _ Shared00.fact97 Shared01.fact1104 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact656 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic67 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact657 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic67 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact658 : ¬(Finite (sp17)) :=
  propLogic67 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact659 : ¬(Countable (sp17)) :=
  propLogic67 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact660 : FirstCountableTopology (sp17) :=
  propLogic76 _ _ _ Shared00.fact119 Shared01.fact1120 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact661 : ¬(SecondCountableTopology (sp17)) :=
  propLogic67 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact662 : ¬(BaireSpace (sp17)) :=
  propLogic68 _ _ _ Shared01.fact1098 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact663 : T0Space (sp17) :=
  propLogic76 _ _ _ Shared00.fact143 Shared01.fact1131 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact664 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact798 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact665 : ¬(T1Space (sp44)) :=
  propLogic48 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact666 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic48 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact667 : ¬(T2Space (sp44)) :=
  propLogic48 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact668 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact790 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact669 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact793 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact670 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact797 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact671 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic46 _ _ _ Shared02.fact781 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact672 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic47 _ _ _ Shared00.fact129 Shared02.fact796 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact673 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact783 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact674 : TopologyByExample.CSpace (sp44) :=
  propLogic47 _ _ _ Shared00.fact96 Shared02.fact785 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact675 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic47 _ _ _ Shared00.fact109 Shared02.fact789 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact676 : ¬(CompactSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact787 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact677 : LocallyCompactSpace (sp44) :=
  propLogic47 _ _ _ Shared00.fact125 Shared02.fact788 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact678 : ¬(PrespectralSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact782 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact679 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic47 _ _ _ Shared00.fact97 Shared02.fact786 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact680 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic48 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact681 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic48 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact682 : ¬(Finite (sp44)) :=
  propLogic48 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact683 : ¬(Countable (sp44)) :=
  propLogic48 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact684 : FirstCountableTopology (sp44) :=
  propLogic47 _ _ _ Shared00.fact119 Shared02.fact792 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact685 : ¬(SecondCountableTopology (sp44)) :=
  propLogic48 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact686 : ¬(BaireSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact784 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact687 : T0Space (sp44) :=
  propLogic47 _ _ _ Shared00.fact143 Shared02.fact778 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact688 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic43 _ _ fact640 («conditional_rule.open-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition689 : Nonempty (sp17) := by
  have h1372 : Nonempty (sp59) := condition442
  let : Nonempty (sp59) := h1372
  have h1371 : Nonempty (sp17) := inferInstance
  exact h1371
private theorem fact690 : ¬(T1Space (sp2)) :=
  have _h1373 : Nonempty (sp17) := condition689
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp17)))
private theorem fact691 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h1376 : Nonempty (sp17) := condition689
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp17)))
private theorem fact692 : ¬(T2Space (sp2)) :=
  have _h1379 : Nonempty (sp17) := condition689
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp17)))
private theorem fact693 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic43 _ _ fact644 («conditional_rule.open-extension-d-space» (X := (sp17)))
private theorem fact694 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic43 _ _ fact645 («conditional_rule.open-extension-well-filtered» (X := (sp17)))
private theorem fact695 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic43 _ _ fact646 («conditional_rule.open-extension-sober» (X := (sp17)))
private theorem fact696 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic43 _ _ fact647 («conditional_rule.open-extension-alexandrov» (X := (sp17)))
private theorem fact697 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic44 _ _ fact648 («conditional_rule.open-extension-scott» (X := (sp17)))
private theorem fact698 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic43 _ _ fact649 («conditional_rule.open-extension-b-space» (X := (sp17)))
private theorem fact699 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic43 _ _ fact650 («conditional_rule.open-extension-c-space» (X := (sp17)))
private theorem fact700 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic44 _ _ fact651 («conditional_rule.open-extension-core-compact» (X := (sp17)))
private theorem fact701 : CompactSpace (sp2) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp17)))
private theorem fact702 : LocallyCompactSpace (sp2) :=
  propLogic44 _ _ fact653 («conditional_rule.open-extension-locally-compact» (X := (sp17)))
private theorem fact703 : ¬(PrespectralSpace (sp2)) :=
  propLogic43 _ _ fact654 («conditional_rule.open-extension-compact-open-basis» (X := (sp17)))
private theorem fact704 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic44 _ _ fact655 («conditional_rule.open-extension-coherent» (X := (sp17)))
private theorem fact705 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic43 _ _ fact656 («conditional_rule.open-extension-noetherian» (X := (sp17)))
private theorem fact706 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h1408 : Nonempty (sp17) := condition689
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact707 : ¬(Finite (sp2)) :=
  propLogic43 _ _ fact658 («conditional_rule.open-extension-finite» (X := (sp17)))
private theorem fact708 : ¬(Countable (sp2)) :=
  propLogic43 _ _ fact659 («conditional_rule.open-extension-countable» (X := (sp17)))
private theorem fact709 : FirstCountableTopology (sp2) :=
  propLogic44 _ _ fact660 («conditional_rule.open-extension-first-countable» (X := (sp17)))
private theorem fact710 : ¬(SecondCountableTopology (sp2)) :=
  propLogic43 _ _ fact661 («conditional_rule.open-extension-second-countable» (X := (sp17)))
private theorem fact711 : ¬(BaireSpace (sp2)) :=
  propLogic43 _ _ fact662 («conditional_rule.open-extension-baire» (X := (sp17)))
private theorem fact712 : T0Space (sp2) :=
  propLogic44 _ _ fact663 («conditional_rule.open-extension-t0» (X := (sp17)))
private theorem fact713 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic43 _ _ fact664 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition714 : Nonempty (sp44) := by
  have h1426 : Nonempty (sp59) := condition442
  let : Nonempty (sp59) := h1426
  have h1425 : Nonempty (sp44) := inferInstance
  exact h1425
private theorem fact715 : ¬(T1Space (sp26)) :=
  have _h1427 : Nonempty (sp44) := condition714
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact716 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h1430 : Nonempty (sp44) := condition714
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact717 : ¬(T2Space (sp26)) :=
  have _h1433 : Nonempty (sp44) := condition714
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact718 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic43 _ _ fact668 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact719 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic43 _ _ fact669 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact720 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic43 _ _ fact670 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact721 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic43 _ _ fact671 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact722 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic44 _ _ fact672 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact723 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic43 _ _ fact673 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact724 : TopologyByExample.CSpace (sp26) :=
  propLogic44 _ _ fact674 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact725 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic44 _ _ fact675 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact726 : CompactSpace (sp26) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact727 : LocallyCompactSpace (sp26) :=
  propLogic44 _ _ fact677 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact728 : ¬(PrespectralSpace (sp26)) :=
  propLogic43 _ _ fact678 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact729 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic44 _ _ fact679 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact730 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic43 _ _ fact680 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact731 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h1462 : Nonempty (sp44) := condition714
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact732 : ¬(Finite (sp26)) :=
  propLogic43 _ _ fact682 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact733 : ¬(Countable (sp26)) :=
  propLogic43 _ _ fact683 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact734 : FirstCountableTopology (sp26) :=
  propLogic44 _ _ fact684 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact735 : ¬(SecondCountableTopology (sp26)) :=
  propLogic43 _ _ fact685 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact736 : ¬(BaireSpace (sp26)) :=
  propLogic43 _ _ fact686 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact737 : T0Space (sp26) :=
  propLogic44 _ _ fact687 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact738 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic94 _ _ _ Shared01.fact411 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact739 : ¬(T1Space (sp32)) :=
  propLogic95 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact740 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic95 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact741 : ¬(T2Space (sp32)) :=
  propLogic95 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact742 : TopologyByExample.DSpace (sp32) :=
  propLogic93 _ _ _ Shared00.fact112 Shared01.fact400 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact743 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic94 _ _ _ Shared01.fact417 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact744 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic94 _ _ _ Shared01.fact409 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact745 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic94 _ _ _ Shared01.fact381 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact746 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic94 _ _ _ Shared01.fact407 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact747 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic94 _ _ _ Shared01.fact382 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact748 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic94 _ _ _ Shared01.fact384 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact749 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic93 _ _ _ Shared00.fact109 Shared01.fact396 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact750 : CompactSpace (sp32) :=
  propLogic93 _ _ _ Shared00.fact100 Shared01.fact389 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact751 : LocallyCompactSpace (sp32) :=
  propLogic93 _ _ _ Shared00.fact125 Shared01.fact406 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact752 : PrespectralSpace (sp32) :=
  propLogic93 _ _ _ Shared00.fact104 Shared01.fact392 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact753 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic93 _ _ _ Shared00.fact97 Shared01.fact387 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact754 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic95 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact755 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic95 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact756 : ¬(Finite (sp32)) :=
  propLogic95 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact757 : ¬(Countable (sp32)) :=
  propLogic95 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact758 : FirstCountableTopology (sp32) :=
  propLogic93 _ _ _ Shared00.fact119 Shared01.fact404 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact759 : ¬(SecondCountableTopology (sp32)) :=
  propLogic95 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact760 : ¬(BaireSpace (sp32)) :=
  propLogic94 _ _ _ Shared01.fact383 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact761 : T0Space (sp32) :=
  propLogic93 _ _ _ Shared00.fact143 Shared01.fact413 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact762 : TopologyByExample.TDSpace (sp53) :=
  propLogic76 _ _ _ Shared00.fact142 Shared03.fact269 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact763 : ¬(T1Space (sp53)) :=
  propLogic67 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact764 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic68 _ _ _ Shared02.fact667 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact765 : ¬(T2Space (sp53)) :=
  propLogic68 _ _ _ Shared02.fact678 («conditional_rule.sum-t2» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact766 : TopologyByExample.DSpace (sp53) :=
  propLogic76 _ _ _ Shared00.fact112 Shared03.fact242 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact767 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic68 _ _ _ Shared03.fact265 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact768 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic68 _ _ _ Shared03.fact266 («conditional_rule.sum-sober» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact769 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic68 _ _ _ Shared02.fact607 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact770 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic68 _ _ _ Shared02.fact641 («conditional_rule.sum-scott» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact771 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic68 _ _ _ Shared02.fact616 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact772 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic68 _ _ _ Shared02.fact615 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact773 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic76 _ _ _ Shared00.fact109 Shared03.fact482 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact774 : CompactSpace (sp53) :=
  propLogic76 _ _ _ Shared00.fact100 Shared03.fact476 («conditional_rule.sum-compact» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact775 : LocallyCompactSpace (sp53) :=
  propLogic76 _ _ _ Shared00.fact125 Shared03.fact481 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact776 : PrespectralSpace (sp53) :=
  propLogic76 _ _ _ Shared00.fact104 Shared03.fact479 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact777 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic76 _ _ _ Shared00.fact97 Shared01.fact109 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact778 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic67 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact779 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic68 _ _ _ Shared02.fact682 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact780 : ¬(Finite (sp53)) :=
  propLogic68 _ _ _ Shared02.fact664 («conditional_rule.sum-finite» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact781 : ¬(Countable (sp53)) :=
  propLogic67 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact782 : FirstCountableTopology (sp53) :=
  propLogic76 _ _ _ Shared00.fact119 Shared03.fact250 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact783 : ¬(SecondCountableTopology (sp53)) :=
  propLogic67 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact784 : ¬(BaireSpace (sp53)) :=
  propLogic68 _ _ _ Shared03.fact231 («conditional_rule.sum-baire» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact785 : T0Space (sp53) :=
  propLogic76 _ _ _ Shared00.fact143 Shared03.fact273 («conditional_rule.sum-t0» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact786 : TopologyByExample.TDSpace (sp64) :=
  propLogic76 _ _ _ fact486 Shared03.fact269 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact787 : T1Space (sp64) :=
  propLogic76 _ _ _ fact485 Shared03.fact228 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact788 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic68 _ _ _ Shared02.fact667 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact789 : ¬(T2Space (sp64)) :=
  propLogic68 _ _ _ Shared02.fact678 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact790 : TopologyByExample.DSpace (sp64) :=
  propLogic76 _ _ _ fact491 Shared03.fact242 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact791 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic68 _ _ _ Shared03.fact265 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact792 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic68 _ _ _ Shared03.fact266 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact793 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic68 _ _ _ Shared02.fact607 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact794 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic68 _ _ _ Shared02.fact641 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact795 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic68 _ _ _ Shared02.fact616 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact796 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic68 _ _ _ Shared02.fact615 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact797 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic76 _ _ _ fact512 Shared03.fact482 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact798 : CompactSpace (sp64) :=
  propLogic76 _ _ _ fact508 Shared03.fact476 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact799 : LocallyCompactSpace (sp64) :=
  propLogic76 _ _ _ fact511 Shared03.fact481 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact800 : PrespectralSpace (sp64) :=
  propLogic76 _ _ _ fact518 Shared03.fact479 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact801 : TopologyByExample.KCSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact484 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleArrow)))
private theorem fact802 : TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact801 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleArrow)))
private theorem fact803 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic76 _ _ _ fact802 Shared01.fact109 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact804 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic67 _ _ _ fact524 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact805 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic68 _ _ _ Shared02.fact682 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact806 : ¬(Finite (sp64)) :=
  propLogic68 _ _ _ Shared02.fact664 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact807 : ¬(Countable (sp64)) :=
  propLogic67 _ _ _ fact523 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact808 : FirstCountableTopology (sp64) :=
  propLogic76 _ _ _ fact522 Shared03.fact250 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact809 : ¬(SecondCountableTopology (sp64)) :=
  propLogic67 _ _ _ fact496 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact810 : ¬(BaireSpace (sp64)) :=
  propLogic68 _ _ _ Shared03.fact231 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact811 : T0Space (sp64) :=
  propLogic76 _ _ _ fact533 Shared03.fact273 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact812 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic94 _ _ _ Shared00.fact1191 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact813 : ¬(T1Space (sp18)) :=
  propLogic95 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact814 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic95 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact815 : ¬(T2Space (sp18)) :=
  propLogic95 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact816 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic94 _ _ _ Shared00.fact1185 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact817 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic94 _ _ _ Shared00.fact1193 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact818 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic94 _ _ _ Shared00.fact1190 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact819 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic94 _ _ _ Shared00.fact1176 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact820 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic93 _ _ _ Shared00.fact129 Shared00.fact1188 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact821 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic94 _ _ _ Shared00.fact1177 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact822 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic94 _ _ _ Shared00.fact1179 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact823 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic93 _ _ _ Shared00.fact109 Shared00.fact1184 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact824 : CompactSpace (sp18) :=
  propLogic93 _ _ _ Shared00.fact100 Shared00.fact1182 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact825 : LocallyCompactSpace (sp18) :=
  propLogic93 _ _ _ Shared00.fact125 Shared00.fact1187 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact826 : PrespectralSpace (sp18) :=
  propLogic93 _ _ _ Shared00.fact104 Shared00.fact1183 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact827 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic93 _ _ _ Shared00.fact97 Shared00.fact1181 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact828 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic95 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact829 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic95 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact830 : ¬(Finite (sp18)) :=
  propLogic95 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact831 : ¬(Countable (sp18)) :=
  propLogic95 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact832 : FirstCountableTopology (sp18) :=
  propLogic93 _ _ _ Shared00.fact119 Shared00.fact1186 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact833 : ¬(SecondCountableTopology (sp18)) :=
  propLogic95 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact834 : ¬(BaireSpace (sp18)) :=
  propLogic94 _ _ _ Shared00.fact1178 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact835 : T0Space (sp18) :=
  propLogic93 _ _ _ Shared00.fact143 Shared00.fact1192 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact836 : TopologyByExample.TDSpace (sp12) :=
  propLogic93 _ _ _ Shared00.fact142 Shared01.fact366 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact837 : ¬(T1Space (sp12)) :=
  propLogic95 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact838 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic95 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact839 : ¬(T2Space (sp12)) :=
  propLogic95 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact840 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic94 _ _ _ Shared01.fact346 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact841 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic94 _ _ _ Shared01.fact372 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact842 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic94 _ _ _ Shared01.fact362 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact843 : AlexandrovDiscrete (sp12) :=
  propLogic93 _ _ _ fact620 Shared01.fact316 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact844 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic94 _ _ _ Shared01.fact358 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact845 : TopologyByExample.BSpace (sp12) :=
  propLogic93 _ _ _ Shared00.fact86 Shared01.fact319 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact846 : TopologyByExample.CSpace (sp12) :=
  propLogic93 _ _ _ Shared00.fact96 Shared01.fact326 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact847 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic93 _ _ _ Shared00.fact109 Shared01.fact341 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact848 : CompactSpace (sp12) :=
  propLogic93 _ _ _ Shared00.fact100 Shared01.fact333 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact849 : LocallyCompactSpace (sp12) :=
  propLogic93 _ _ _ Shared00.fact125 Shared01.fact357 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact850 : PrespectralSpace (sp12) :=
  propLogic93 _ _ _ Shared00.fact104 Shared01.fact336 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact851 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic93 _ _ _ Shared00.fact97 Shared01.fact330 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact852 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic95 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact853 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic95 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact854 : ¬(Finite (sp12)) :=
  propLogic95 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact855 : ¬(Countable (sp12)) :=
  propLogic95 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact856 : FirstCountableTopology (sp12) :=
  propLogic93 _ _ _ Shared00.fact119 Shared01.fact352 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact857 : ¬(SecondCountableTopology (sp12)) :=
  propLogic95 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact858 : ¬(BaireSpace (sp12)) :=
  propLogic94 _ _ _ Shared01.fact323 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact859 : T0Space (sp12) :=
  propLogic93 _ _ _ Shared00.fact143 Shared01.fact367 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact860 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic94 _ _ _ Shared00.fact1132 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact861 : ¬(T1Space (sp20)) :=
  propLogic95 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact862 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic95 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact863 : ¬(T2Space (sp20)) :=
  propLogic95 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact864 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic94 _ _ _ Shared00.fact1124 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact865 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic94 _ _ _ Shared00.fact1136 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact866 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic94 _ _ _ Shared00.fact1131 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact867 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic94 _ _ _ Shared00.fact1112 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact868 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic93 _ _ _ Shared00.fact129 Shared00.fact1129 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact869 : TopologyByExample.BSpace (sp20) :=
  propLogic93 _ _ _ Shared00.fact86 Shared00.fact1114 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact870 : TopologyByExample.CSpace (sp20) :=
  propLogic93 _ _ _ Shared00.fact96 Shared00.fact1117 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact871 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic93 _ _ _ Shared00.fact109 Shared00.fact1122 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact872 : CompactSpace (sp20) :=
  propLogic93 _ _ _ Shared00.fact100 Shared00.fact1120 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact873 : LocallyCompactSpace (sp20) :=
  propLogic93 _ _ _ Shared00.fact125 Shared00.fact1127 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact874 : PrespectralSpace (sp20) :=
  propLogic93 _ _ _ Shared00.fact104 Shared00.fact1121 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact875 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic93 _ _ _ Shared00.fact97 Shared00.fact1119 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact876 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic95 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact877 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic95 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact878 : ¬(Finite (sp20)) :=
  propLogic95 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact879 : ¬(Countable (sp20)) :=
  propLogic95 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact880 : FirstCountableTopology (sp20) :=
  propLogic93 _ _ _ Shared00.fact119 Shared00.fact1125 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact881 : ¬(SecondCountableTopology (sp20)) :=
  propLogic95 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact882 : ¬(BaireSpace (sp20)) :=
  propLogic94 _ _ _ Shared00.fact1115 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact883 : T0Space (sp20) :=
  propLogic93 _ _ _ Shared00.fact143 Shared00.fact1133 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact884 : TopologyByExample.TDSpace (sp46) :=
  propLogic76 _ _ _ Shared00.fact142 Shared03.fact699 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact885 : ¬(T1Space (sp46)) :=
  propLogic67 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact886 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic67 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact887 : ¬(T2Space (sp46)) :=
  propLogic67 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact888 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic68 _ _ _ Shared03.fact682 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact889 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic68 _ _ _ Shared03.fact696 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact890 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic68 _ _ _ Shared03.fact697 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact891 : AlexandrovDiscrete (sp46) :=
  propLogic76 _ _ _ fact620 Shared03.fact673 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact892 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic76 _ _ _ Shared00.fact129 Shared03.fact768 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact893 : TopologyByExample.BSpace (sp46) :=
  propLogic76 _ _ _ Shared00.fact86 Shared03.fact905 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact894 : TopologyByExample.CSpace (sp46) :=
  propLogic76 _ _ _ Shared00.fact96 Shared03.fact910 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact895 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic76 _ _ _ Shared00.fact109 Shared03.fact675 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact896 : CompactSpace (sp46) :=
  propLogic76 _ _ _ Shared00.fact100 Shared03.fact666 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact897 : LocallyCompactSpace (sp46) :=
  propLogic76 _ _ _ Shared00.fact125 Shared03.fact674 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact898 : PrespectralSpace (sp46) :=
  propLogic76 _ _ _ Shared00.fact104 Shared03.fact669 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact899 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic76 _ _ _ Shared00.fact97 Shared02.fact284 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact900 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic67 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact901 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic67 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact902 : ¬(Finite (sp46)) :=
  propLogic67 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact903 : ¬(Countable (sp46)) :=
  propLogic67 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact904 : FirstCountableTopology (sp46) :=
  propLogic76 _ _ _ Shared00.fact119 Shared03.fact685 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact905 : ¬(SecondCountableTopology (sp46)) :=
  propLogic67 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact906 : ¬(BaireSpace (sp46)) :=
  propLogic68 _ _ _ Shared03.fact659 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact907 : T0Space (sp46) :=
  propLogic76 _ _ _ Shared00.fact143 Shared03.fact695 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact908 : TopologyByExample.TDSpace (sp56) :=
  propLogic15 _ _ _ Shared01.fact187 Shared03.fact411 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition909 : Nonempty TopologyByExample.ErdosSpace := by
  have h1819 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1819
private theorem fact910 : ¬(T1Space (sp56)) :=
  have _h1820 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1821 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic46 _ _ _ Shared02.fact322 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact911 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h1824 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1825 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic81 _ _ _ Shared02.fact316 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact912 : ¬(T2Space (sp56)) :=
  have _h1828 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1829 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic46 _ _ _ Shared02.fact323 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact913 : TopologyByExample.DSpace (sp56) :=
  propLogic15 _ _ _ Shared01.fact183 Shared03.fact380 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact914 : TopologyByExample.SoberSpace (sp56) :=
  propLogic15 _ _ _ Shared01.fact180 Shared03.fact381 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact915 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic4 _ _ fact914 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp56)))
private theorem fact916 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h1838 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1839 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic48 _ _ _ Shared01.fact165 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact917 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h1842 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1843 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic58 _ _ _ _ _ Shared01.fact188 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact918 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h1846 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1847 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic48 _ _ _ Shared01.fact168 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact919 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h1850 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1851 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic48 _ _ _ Shared01.fact177 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact920 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  have _h1854 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1855 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic48 _ _ _ Shared01.fact181 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact921 : ¬(CompactSpace (sp56)) :=
  have _h1858 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1859 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic48 _ _ _ Shared01.fact179 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact922 : ¬(LocallyCompactSpace (sp56)) :=
  have _h1862 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1863 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic57 _ _ _ Shared01.fact176 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact923 : ¬(PrespectralSpace (sp56)) :=
  have _h1866 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1867 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic48 _ _ _ Shared01.fact167 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact924 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  have _h1870 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1871 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic61 _ _ _ _ _ Shared03.fact386 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact925 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  have _h1874 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1875 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic48 _ _ _ Shared01.fact186 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact926 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h1878 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1879 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic48 _ _ _ Shared01.fact163 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact927 : ¬(Finite (sp56)) :=
  have _h1882 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1883 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic48 _ _ _ Shared01.fact184 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact928 : ¬(Countable (sp56)) :=
  have _h1886 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1887 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic48 _ _ _ Shared01.fact182 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact929 : FirstCountableTopology (sp56) :=
  propLogic15 _ _ _ Shared01.fact185 Shared03.fact400 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact930 : SecondCountableTopology (sp56) :=
  propLogic15 _ _ _ Shared01.fact172 Shared03.fact405 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact931 : ¬(BaireSpace (sp56)) :=
  have _h1894 : Nonempty TopologyByExample.ErdosSpace := condition909
  have _h1895 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic63 _ _ _ _ _ _ _ Shared01.fact171 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact932 : T0Space (sp56) :=
  propLogic15 _ _ _ Shared01.fact189 Shared03.fact410 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact933 : TopologyByExample.TDSpace (sp60) :=
  propLogic44 _ _ Shared01.fact187 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ErdosSpace)))
private theorem fact934 : ¬(T1Space (sp60)) :=
  have _h1902 : Nonempty TopologyByExample.ErdosSpace := condition909
  propLogic45 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact935 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1905 : Nonempty TopologyByExample.ErdosSpace := condition909
  propLogic45 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact936 : ¬(T2Space (sp60)) :=
  have _h1908 : Nonempty TopologyByExample.ErdosSpace := condition909
  propLogic45 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact937 : TopologyByExample.DSpace (sp60) :=
  propLogic44 _ _ Shared01.fact183 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact938 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic44 _ _ Shared01.fact190 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ErdosSpace)))
private theorem fact939 : TopologyByExample.SoberSpace (sp60) :=
  propLogic44 _ _ Shared01.fact180 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ErdosSpace)))
private theorem fact940 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic43 _ _ Shared01.fact165 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ErdosSpace)))
private theorem fact941 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic43 _ _ Shared01.fact188 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ErdosSpace)))
private theorem fact942 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic43 _ _ Shared01.fact168 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact943 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic43 _ _ Shared01.fact177 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact944 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic43 _ _ Shared01.fact181 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact945 : CompactSpace (sp60) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact946 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic43 _ _ Shared01.fact176 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact947 : ¬(PrespectralSpace (sp60)) :=
  propLogic43 _ _ Shared01.fact167 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
private theorem fact948 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic44 _ _ Shared01.fact178 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ErdosSpace)))
private theorem fact949 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic43 _ _ Shared01.fact186 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ErdosSpace)))
private theorem fact950 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1937 : Nonempty TopologyByExample.ErdosSpace := condition909
  propLogic45 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact951 : ¬(Finite (sp60)) :=
  propLogic43 _ _ Shared01.fact184 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact952 : ¬(Countable (sp60)) :=
  propLogic43 _ _ Shared01.fact182 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact953 : FirstCountableTopology (sp60) :=
  propLogic44 _ _ Shared01.fact185 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact954 : SecondCountableTopology (sp60) :=
  propLogic44 _ _ Shared01.fact172 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact955 : ¬(BaireSpace (sp60)) :=
  propLogic43 _ _ Shared01.fact171 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ErdosSpace)))
private theorem fact956 : T0Space (sp60) :=
  propLogic44 _ _ Shared01.fact189 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact957 : TopologyByExample.TDSpace (sp27) :=
  propLogic93 _ _ _ fact4 Shared02.fact547 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact958 : ¬(T1Space (sp27)) :=
  propLogic94 _ _ _ Shared02.fact550 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact959 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic94 _ _ _ Shared02.fact533 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact960 : ¬(T2Space (sp27)) :=
  propLogic94 _ _ _ Shared02.fact552 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact961 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic94 _ _ _ Shared02.fact525 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact962 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic94 _ _ _ Shared02.fact553 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact963 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic94 _ _ _ Shared02.fact545 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact964 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic95 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact965 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic95 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact966 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic95 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact967 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic95 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact968 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic93 _ _ _ fact28 Shared02.fact521 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact969 : CompactSpace (sp27) :=
  propLogic93 _ _ _ fact12 Shared02.fact514 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact970 : LocallyCompactSpace (sp27) :=
  propLogic93 _ _ _ fact27 Shared02.fact534 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact971 : PrespectralSpace (sp27) :=
  propLogic93 _ _ _ fact36 Shared02.fact517 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact972 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic94 _ _ _ Shared02.fact511 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact973 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic95 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact974 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic94 _ _ _ Shared02.fact554 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact975 : ¬(Finite (sp27)) :=
  propLogic95 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact976 : ¬(Countable (sp27)) :=
  propLogic95 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact977 : ¬(FirstCountableTopology (sp27)) :=
  propLogic95 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact978 : ¬(SecondCountableTopology (sp27)) :=
  propLogic95 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact979 : BaireSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact980 : BaireSpace (sp27) :=
  propLogic93 _ _ _ fact979 Shared02.fact509 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact981 : T0Space (sp27) :=
  propLogic93 _ _ _ fact54 Shared02.fact548 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact982 : TopologyByExample.TDSpace (sp55) :=
  propLogic16 _ _ _ fact4 Shared03.fact270 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact983 : T1Space (sp55) :=
  propLogic16 _ _ _ fact3 Shared03.fact215 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition984 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h2006 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h2006
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2007 : Nonempty TopologyByExample.FortTwoToC.Space := condition984
  have _h2008 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic71 _ _ _ Shared03.fact484 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact986 : ¬(T2Space (sp55)) :=
  have _h2011 : Nonempty TopologyByExample.FortTwoToC.Space := condition984
  have _h2012 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact488 («conditional_rule.product-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact987 : TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact988 : TopologyByExample.DSpace (sp55) :=
  propLogic16 _ _ _ fact987 Shared03.fact243 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact989 : TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact990 : TopologyByExample.SoberSpace (sp55) :=
  propLogic16 _ _ _ fact989 Shared03.fact341 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact991 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic4 _ _ fact990 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp55)))
private theorem fact992 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h2025 : Nonempty TopologyByExample.FortTwoToC.Space := condition984
  have _h2026 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact218 («conditional_rule.product-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact993 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h2029 : Nonempty TopologyByExample.FortTwoToC.Space := condition984
  have _h2030 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic73 _ _ _ _ _ Shared03.fact260 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact994 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h2033 : Nonempty TopologyByExample.FortTwoToC.Space := condition984
  have _h2034 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact224 («conditional_rule.product-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact995 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h2037 : Nonempty TopologyByExample.FortTwoToC.Space := condition984
  have _h2038 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact223 («conditional_rule.product-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact996 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic16 _ _ _ fact28 Shared03.fact359 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact997 : CompactSpace (sp55) :=
  propLogic16 _ _ _ fact12 Shared03.fact353 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact998 : LocallyCompactSpace (sp55) :=
  propLogic16 _ _ _ fact27 Shared03.fact340 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact999 : PrespectralSpace (sp55) :=
  propLogic16 _ _ _ fact36 Shared03.fact339 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1000 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h2049 : Nonempty TopologyByExample.FortTwoToC.Space := condition984
  have _h2050 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic66 _ _ _ _ _ Shared03.fact236 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1001 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h2053 : Nonempty TopologyByExample.FortTwoToC.Space := condition984
  have _h2054 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact257 («conditional_rule.product-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1002 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2057 : Nonempty TopologyByExample.FortTwoToC.Space := condition984
  have _h2058 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact216 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1003 : ¬(Finite (sp55)) :=
  have _h2061 : Nonempty TopologyByExample.FortTwoToC.Space := condition984
  have _h2062 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact246 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1004 : ¬(Countable (sp55)) :=
  have _h2065 : Nonempty TopologyByExample.FortTwoToC.Space := condition984
  have _h2066 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact239 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1005 : ¬(FirstCountableTopology (sp55)) :=
  have _h2069 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic40 _ _ fact50 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1006 : ¬(SecondCountableTopology (sp55)) :=
  have _h2072 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic40 _ _ fact14 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1007 : BaireSpace (sp55) :=
  have _h2075 : Nonempty TopologyByExample.FortTwoToC.Space := condition984
  have _h2076 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic79 _ _ _ _ _ _ _ fact979 Shared03.fact340 Shared03.fact342 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1008 : T0Space (sp55) :=
  propLogic16 _ _ _ fact54 Shared03.fact274 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1009 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic94 _ _ _ Shared02.fact590 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1010 : ¬(T1Space (sp13)) :=
  propLogic95 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1011 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic95 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1012 : ¬(T2Space (sp13)) :=
  propLogic95 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1013 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic94 _ _ _ Shared02.fact578 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1014 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic94 _ _ _ Shared02.fact596 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1015 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic94 _ _ _ Shared02.fact588 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1016 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic94 _ _ _ Shared02.fact558 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1017 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic94 _ _ _ Shared02.fact586 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1018 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic94 _ _ _ Shared02.fact561 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1019 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic94 _ _ _ Shared02.fact568 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1020 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic93 _ _ _ Shared00.fact109 Shared02.fact575 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1021 : CompactSpace (sp13) :=
  propLogic93 _ _ _ Shared00.fact100 Shared02.fact572 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1022 : LocallyCompactSpace (sp13) :=
  propLogic93 _ _ _ Shared00.fact125 Shared02.fact585 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1023 : PrespectralSpace (sp13) :=
  propLogic93 _ _ _ Shared00.fact104 Shared02.fact573 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1024 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic93 _ _ _ Shared00.fact97 Shared02.fact570 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1025 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic95 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1026 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic95 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1027 : ¬(Finite (sp13)) :=
  propLogic95 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1028 : ¬(Countable (sp13)) :=
  propLogic95 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1029 : ¬(FirstCountableTopology (sp13)) :=
  propLogic94 _ _ _ Shared02.fact582 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1030 : ¬(SecondCountableTopology (sp13)) :=
  propLogic95 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1031 : BaireSpace (sp13) :=
  propLogic93 _ _ _ Shared00.fact93 Shared02.fact567 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1032 : T0Space (sp13) :=
  propLogic93 _ _ _ Shared00.fact143 Shared02.fact592 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1033 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact589 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1034 : ¬(T1Space (sp47)) :=
  propLogic48 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1035 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic48 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1036 : ¬(T2Space (sp47)) :=
  propLogic48 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1037 : TopologyByExample.DSpace (sp47) :=
  propLogic47 _ _ _ Shared00.fact112 Shared02.fact660 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1038 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic47 _ _ _ Shared00.fact150 Shared02.fact566 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1039 : TopologyByExample.SoberSpace (sp47) :=
  propLogic47 _ _ _ Shared00.fact136 Shared02.fact565 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1040 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic46 _ _ _ Shared02.fact556 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1041 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact699 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1042 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact560 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1043 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic46 _ _ _ Shared02.fact559 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1044 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic47 _ _ _ Shared00.fact109 Shared02.fact574 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1045 : CompactSpace (sp47) :=
  propLogic47 _ _ _ Shared00.fact100 Shared02.fact571 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1046 : LocallyCompactSpace (sp47) :=
  propLogic47 _ _ _ Shared00.fact125 Shared02.fact564 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1047 : PrespectralSpace (sp47) :=
  propLogic47 _ _ _ Shared00.fact104 Shared02.fact563 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1048 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic47 _ _ _ Shared00.fact97 Shared01.fact818 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1049 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic48 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1050 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic48 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1051 : ¬(Finite (sp47)) :=
  propLogic48 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1052 : ¬(Countable (sp47)) :=
  propLogic48 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1053 : ¬(FirstCountableTopology (sp47)) :=
  propLogic46 _ _ _ Shared02.fact555 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1054 : ¬(SecondCountableTopology (sp47)) :=
  propLogic48 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1055 : BaireSpace (sp47) :=
  propLogic47 _ _ _ Shared00.fact93 Shared01.fact817 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1056 : T0Space (sp47) :=
  propLogic47 _ _ _ Shared00.fact143 Shared02.fact591 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1057 : TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1058 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1059 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact819 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1060 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2184 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1061 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)) := by
  have h2185 : Nonempty TopologyByExample.NatTopScottSpace := condition1060
  let : Nonempty TopologyByExample.NatTopScottSpace := h2185
  have h2183 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)) := inferInstance
  exact h2183
private theorem fact1062 : ¬(T1Space (sp25)) :=
  have _h2186 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)) := condition1061
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1063 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h2189 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)) := condition1061
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1064 : ¬(T2Space (sp25)) :=
  have _h2192 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)) := condition1061
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1065 : TopologyByExample.DSpace (sp25) :=
  propLogic44 _ _ Shared03.fact802 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1066 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic44 _ _ Shared03.fact822 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1067 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact818 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1068 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic96 _ _ Shared03.fact781 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1069 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic97 _ _ _ Shared03.fact814 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1070 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact785 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1071 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact786 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1072 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact798 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1073 : ¬(CompactSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact793 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1074 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact809 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1075 : ¬(PrespectralSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact795 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1076 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic44 _ _ Shared03.fact791 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1077 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact811 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1078 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h2221 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)) := condition1061
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1079 : ¬(Finite (sp25)) :=
  propLogic43 _ _ Shared03.fact804 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1080 : Countable (sp25) :=
  propLogic44 _ _ Shared03.fact800 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1081 : ¬(FirstCountableTopology (sp25)) :=
  propLogic43 _ _ Shared03.fact808 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1082 : ¬(SecondCountableTopology (sp25)) :=
  propLogic43 _ _ Shared03.fact816 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1083 : BaireSpace (sp25) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1084 : T0Space (sp25) :=
  propLogic44 _ _ Shared03.fact821 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1085 : TopologyByExample.TDSpace (sp51) :=
  propLogic37 _ _ Shared03.fact812 («conditional_rule.closed-extension-t-d» (X := (sp62)))
private theorem fact1086 : TopologyByExample.PathPreconnectedSpace (sp51) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp62)))
private theorem fact1087 : PreconnectedSpace (sp51) :=
  propLogic3 _ _ fact1086 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp51)))
private theorem fact1088 : TopologyByExample.HasIsolatedPoint (sp51) :=
  propLogic33 _ («conditional_rule.closed-extension-isolated-point» (X := (sp62)))
private theorem fact1089 : ¬(Finite (sp51)) :=
  propLogic38 _ _ Shared03.fact803 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact1090 : ¬(Subsingleton (sp51)) :=
  propLogic1 _ _ fact1089 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp51)))
private theorem fact1091 : ¬(T1Space (sp51)) :=
  propLogic72 _ _ _ _ fact1087 fact1088 fact1090 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp51)))
private theorem fact1092 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp51)) :=
  propLogic1 _ _ fact1091 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp51)))
private theorem fact1093 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic0 _ _ fact1092 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp51)))
private theorem fact1094 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic38 _ _ Shared03.fact817 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact1095 : ¬(T2Space (sp51)) :=
  propLogic1 _ _ fact1094 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp51)))
private theorem fact1096 : TopologyByExample.DSpace (sp51) :=
  propLogic37 _ _ Shared03.fact801 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact1097 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic37 _ _ Shared03.fact796 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact1098 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic40 _ _ Shared03.fact780 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact1099 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic98 _ _ _ Shared03.fact813 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact1100 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic38 _ _ Shared03.fact784 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact1101 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic38 _ _ Shared03.fact783 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact1102 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic38 _ _ Shared03.fact797 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact1103 : ¬(CompactSpace (sp51)) :=
  propLogic38 _ _ Shared03.fact792 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact1104 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic38 _ _ Shared03.fact782 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact1105 : ¬(PrespectralSpace (sp51)) :=
  propLogic38 _ _ Shared03.fact794 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact1106 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic37 _ _ Shared03.fact790 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact1107 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic38 _ _ Shared03.fact810 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact1108 : ¬(SecondCountableTopology (sp51)) :=
  propLogic38 _ _ Shared03.fact815 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact1109 : ¬(IndiscreteTopology (sp51)) :=
  propLogic0 _ _ fact1108 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp51)))
private theorem fact1110 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic11 _ _ _ fact1087 fact1109 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp51)))
private theorem fact1111 : Countable (sp51) :=
  propLogic37 _ _ Shared03.fact799 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact1112 : ¬(FirstCountableTopology (sp51)) :=
  propLogic38 _ _ Shared03.fact807 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact1113 : BaireSpace (sp51) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact1114 : T0Space (sp51) :=
  propLogic37 _ _ Shared03.fact820 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact1115 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic38 _ _ Shared00.fact407 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1116 : ¬(T1Space (sp5)) :=
  propLogic1 _ _ fact1115 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp5)))
private theorem fact1117 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic1 _ _ fact1116 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp5)))
private theorem fact1118 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic0 _ _ fact1117 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp5)))
private theorem fact1119 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1120 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))) :=
  have _h2308 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)) := condition1061
  propLogic45 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1121 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic40 _ _ fact1120 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1122 : ¬(T2Space (sp5)) :=
  propLogic21 _ _ _ fact1119 fact1121 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1123 : TopologyByExample.DSpace (sp5) :=
  propLogic37 _ _ Shared00.fact391 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1124 : TopologyByExample.WellFilteredSpace (sp5) :=
  propLogic37 _ _ Shared00.fact411 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1125 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic38 _ _ Shared00.fact405 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1126 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic40 _ _ Shared00.fact376 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1127 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic98 _ _ _ Shared00.fact401 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1128 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic38 _ _ Shared00.fact378 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1129 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic38 _ _ Shared00.fact380 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1130 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic38 _ _ Shared00.fact387 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1131 : CompactSpace (sp5) :=
  propLogic37 _ _ Shared00.fact383 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1132 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic38 _ _ Shared00.fact397 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1133 : ¬(PrespectralSpace (sp5)) :=
  propLogic38 _ _ Shared00.fact385 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1134 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic37 _ _ Shared00.fact382 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1135 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic38 _ _ Shared00.fact399 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1136 : LocallyPathConnectedSpace (sp5) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1137 : LocallyConnectedSpace (sp5) :=
  propLogic3 _ _ fact1136 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp5)))
private theorem fact1138 : CountablyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp62))))
private theorem fact1139 : CountablyCompactSpace (sp5) :=
  propLogic37 _ _ fact1138 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1140 : ¬(FirstCountableTopology (sp5)) :=
  propLogic38 _ _ Shared00.fact395 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1141 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic11 _ _ _ fact1139 fact1140 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp5)))
private theorem fact1142 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic11 _ _ _ fact1137 fact1141 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp5)))
private theorem fact1143 : ¬(Finite (sp5)) :=
  propLogic38 _ _ Shared00.fact393 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1144 : Countable (sp5) :=
  propLogic37 _ _ Shared00.fact389 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1145 : ¬(SecondCountableTopology (sp5)) :=
  propLogic38 _ _ Shared00.fact403 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1146 : BaireSpace (sp5) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1147 : T0Space (sp5) :=
  propLogic37 _ _ Shared00.fact409 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp62)))))
private theorem fact1148 : TopologyByExample.TDSpace (sp31) :=
  propLogic37 _ _ Shared01.fact308 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1149 : Countable (sp31) :=
  propLogic37 _ _ Shared01.fact274 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1150 : TopologyByExample.UltraconnectedSpace (sp52) :=
  propLogic33 _ («conditional_rule.open-extension-ultraconnected» (X := (sp62)))
private theorem fact1151 : TopologyByExample.UltraconnectedSpace (sp31) :=
  propLogic37 _ _ fact1150 («conditional_rule.closed-extension-ultraconnected» (X := (sp52)))
private theorem fact1152 : NormalSpace (sp31) :=
  propLogic3 _ _ fact1151 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp31)))
private theorem fact1153 : CountablyCompactSpace (sp52) :=
  propLogic33 _ («conditional_rule.open-extension-countably-compact» (X := (sp62)))
private theorem fact1154 : CountablyCompactSpace (sp31) :=
  propLogic37 _ _ fact1153 («conditional_rule.closed-extension-countably-compact» (X := (sp52)))
private theorem fact1155 : ¬(FirstCountableTopology (sp31)) :=
  propLogic38 _ _ Shared01.fact282 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1156 : ¬(PerfectlyNormalSpace (sp31)) :=
  propLogic11 _ _ _ fact1154 fact1155 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp31)))
private theorem fact1157 : ¬(T1Space (sp31)) :=
  propLogic72 _ _ _ _ fact1149 fact1152 fact1156 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp31)))
private theorem fact1158 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp31)) :=
  propLogic1 _ _ fact1157 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp31)))
private theorem fact1159 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic0 _ _ fact1158 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp31)))
private theorem fact1160 : TopologyByExample.PathPreconnectedSpace (sp31) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp52)))
private theorem fact1161 : TopologyByExample.PathPreconnectedSpace (sp52) :=
  propLogic33 _ («conditional_rule.open-extension-path-connected» (X := (sp62)))
private theorem fact1162 : ¬(Subsingleton (sp52)) :=
  propLogic1 _ _ Shared01.fact278 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp52)))
private theorem fact1163 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp52)) :=
  propLogic6 _ _ _ fact1161 fact1162 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp52)))
private theorem fact1164 : ¬(TopologyByExample.ArcConnectedSpace (sp31)) :=
  propLogic40 _ _ fact1163 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp52)))
private theorem fact1165 : ¬(T2Space (sp31)) :=
  propLogic21 _ _ _ fact1160 fact1164 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp31)))
private theorem fact1166 : TopologyByExample.DSpace (sp31) :=
  propLogic37 _ _ Shared01.fact276 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1167 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic37 _ _ Shared01.fact312 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1168 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic38 _ _ Shared01.fact307 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1169 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic40 _ _ Shared01.fact242 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1170 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic98 _ _ _ Shared01.fact303 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1171 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic38 _ _ Shared01.fact246 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1172 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic38 _ _ Shared01.fact258 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1173 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic38 _ _ Shared01.fact273 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1174 : CompactSpace (sp31) :=
  propLogic37 _ _ Shared01.fact263 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1175 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic38 _ _ Shared01.fact288 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1176 : ¬(PrespectralSpace (sp31)) :=
  propLogic38 _ _ Shared01.fact265 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1177 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic37 _ _ Shared01.fact262 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1178 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic38 _ _ Shared01.fact295 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1179 : LocallyPathConnectedSpace (sp31) :=
  propLogic33 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp52)))
private theorem fact1180 : LocallyConnectedSpace (sp31) :=
  propLogic3 _ _ fact1179 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp31)))
private theorem fact1181 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic11 _ _ _ fact1180 fact1156 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp31)))
private theorem fact1182 : ¬(Finite (sp31)) :=
  propLogic38 _ _ Shared01.fact278 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1183 : ¬(SecondCountableTopology (sp31)) :=
  propLogic38 _ _ Shared01.fact305 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1184 : BaireSpace (sp31) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1185 : T0Space (sp31) :=
  propLogic37 _ _ Shared01.fact310 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1186 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic43 _ _ fact238 («conditional_rule.closed-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1187 : Nonempty (sp63) := by
  have h2443 : Nonempty TopologyByExample.Telophase := condition252
  let : Nonempty TopologyByExample.Telophase := h2443
  have h2444 : Nonempty (WithDiscreteTopology ℝ) := condition253
  let : Nonempty (WithDiscreteTopology ℝ) := h2444
  have h2442 : Nonempty (sp63) := inferInstance
  exact h2442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1188 : Nonempty (sp35) := by
  have h2445 : Nonempty (sp63) := condition1187
  let : Nonempty (sp63) := h2445
  have h2441 : Nonempty (sp35) := inferInstance
  exact h2441
private theorem fact1189 : ¬(T1Space (sp11)) :=
  have _h2446 : Nonempty (sp35) := condition1188
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1190 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2449 : Nonempty (sp35) := condition1188
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1191 : ¬(T2Space (sp11)) :=
  have _h2452 : Nonempty (sp35) := condition1188
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1192 : TopologyByExample.DSpace (sp11) :=
  propLogic44 _ _ fact243 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1193 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic43 _ _ fact244 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1194 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic43 _ _ fact245 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1195 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic96 _ _ fact246 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1196 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic97 _ _ _ fact247 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1197 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic43 _ _ fact248 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1198 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic43 _ _ fact249 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1199 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic44 _ _ fact251 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1200 : ¬(CompactSpace (sp11)) :=
  propLogic43 _ _ fact255 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1201 : LocallyCompactSpace (sp11) :=
  propLogic44 _ _ fact257 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1202 : ¬(PrespectralSpace (sp11)) :=
  propLogic43 _ _ fact259 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1203 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic43 _ _ fact261 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1204 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic43 _ _ fact263 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1205 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2481 : Nonempty (sp35) := condition1188
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1206 : ¬(Finite (sp11)) :=
  propLogic43 _ _ fact265 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1207 : ¬(Countable (sp11)) :=
  propLogic43 _ _ fact267 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1208 : FirstCountableTopology (sp11) :=
  propLogic44 _ _ fact269 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1209 : ¬(SecondCountableTopology (sp11)) :=
  propLogic43 _ _ fact271 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1210 : BaireSpace (sp11) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1211 : T0Space (sp11) :=
  propLogic44 _ _ fact274 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1212 : TopologyByExample.TDSpace (sp63) :=
  propLogic15 _ _ _ Shared03.fact614 Shared03.fact576 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1213 : T1Space (sp63) :=
  propLogic15 _ _ _ Shared03.fact613 Shared03.fact559 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1214 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2500 : Nonempty TopologyByExample.Telophase := condition252
  have _h2501 : Nonempty (WithDiscreteTopology ℝ) := condition253
  propLogic57 _ _ _ Shared02.fact1078 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1215 : ¬(T2Space (sp63)) :=
  have _h2504 : Nonempty TopologyByExample.Telophase := condition252
  have _h2505 : Nonempty (WithDiscreteTopology ℝ) := condition253
  propLogic48 _ _ _ Shared02.fact1081 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1216 : TopologyByExample.SoberSpace (sp63) :=
  propLogic15 _ _ _ Shared03.fact638 Shared03.fact573 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1217 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic4 _ _ fact1216 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp63)))
private theorem fact1218 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h2512 : Nonempty TopologyByExample.Telophase := condition252
  have _h2513 : Nonempty (WithDiscreteTopology ℝ) := condition253
  propLogic48 _ _ _ Shared03.fact615 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1219 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h2516 : Nonempty TopologyByExample.Telophase := condition252
  have _h2517 : Nonempty (WithDiscreteTopology ℝ) := condition253
  propLogic58 _ _ _ _ _ Shared03.fact635 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1220 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h2520 : Nonempty TopologyByExample.Telophase := condition252
  have _h2521 : Nonempty (WithDiscreteTopology ℝ) := condition253
  propLogic48 _ _ _ Shared03.fact609 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1221 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h2524 : Nonempty TopologyByExample.Telophase := condition252
  have _h2525 : Nonempty (WithDiscreteTopology ℝ) := condition253
  propLogic48 _ _ _ Shared03.fact616 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1222 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2528 : Nonempty TopologyByExample.Telophase := condition252
  have _h2529 : Nonempty (WithDiscreteTopology ℝ) := condition253
  propLogic48 _ _ _ Shared02.fact1083 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1223 : ¬(Finite (sp63)) :=
  have _h2532 : Nonempty TopologyByExample.Telophase := condition252
  have _h2533 : Nonempty (WithDiscreteTopology ℝ) := condition253
  propLogic46 _ _ _ Shared03.fact550 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1224 : BaireSpace (sp63) :=
  have _h2536 : Nonempty TopologyByExample.Telophase := condition252
  have _h2537 : Nonempty (WithDiscreteTopology ℝ) := condition253
  propLogic60 _ _ _ _ _ _ _ Shared03.fact611 Shared03.fact540 Shared03.fact543 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1225 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic68 _ _ _ Shared03.fact640 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1226 : ¬(T1Space (sp24)) :=
  propLogic67 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1227 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic67 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1228 : ¬(T2Space (sp24)) :=
  propLogic67 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1229 : TopologyByExample.DSpace (sp24) :=
  propLogic76 _ _ _ Shared00.fact112 Shared03.fact627 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1230 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic76 _ _ _ Shared00.fact150 Shared03.fact647 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1231 : TopologyByExample.SoberSpace (sp24) :=
  propLogic76 _ _ _ Shared00.fact136 Shared03.fact639 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1232 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic68 _ _ _ Shared03.fact607 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1233 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic68 _ _ _ Shared03.fact636 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1234 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic68 _ _ _ Shared03.fact610 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1235 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic68 _ _ _ Shared03.fact617 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1236 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic76 _ _ _ Shared00.fact109 Shared03.fact625 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1237 : CompactSpace (sp24) :=
  propLogic76 _ _ _ Shared00.fact100 Shared03.fact621 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1238 : LocallyCompactSpace (sp24) :=
  propLogic76 _ _ _ Shared00.fact125 Shared03.fact634 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1239 : ¬(PrespectralSpace (sp24)) :=
  propLogic68 _ _ _ Shared03.fact622 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1240 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic68 _ _ _ Shared03.fact619 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1241 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic67 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1242 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic67 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1243 : ¬(Finite (sp24)) :=
  propLogic67 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1244 : ¬(Countable (sp24)) :=
  propLogic67 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1245 : FirstCountableTopology (sp24) :=
  propLogic76 _ _ _ Shared00.fact119 Shared03.fact630 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1246 : ¬(SecondCountableTopology (sp24)) :=
  propLogic67 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1247 : BaireSpace (sp24) :=
  propLogic76 _ _ _ Shared00.fact93 Shared03.fact612 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1248 : T0Space (sp24) :=
  propLogic76 _ _ _ Shared00.fact143 Shared03.fact642 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1249 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic67 _ _ _ Shared03.fact370 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1250 : ¬(T1Space (sp45)) :=
  propLogic67 _ _ _ Shared03.fact643 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1251 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic67 _ _ _ Shared03.fact632 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1252 : ¬(T2Space (sp45)) :=
  propLogic67 _ _ _ Shared03.fact645 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1253 : TopologyByExample.DSpace (sp45) :=
  propLogic76 _ _ _ Shared03.fact347 Shared03.fact561 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1254 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic76 _ _ _ Shared03.fact349 Shared03.fact581 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1255 : TopologyByExample.SoberSpace (sp45) :=
  propLogic76 _ _ _ Shared03.fact348 Shared03.fact574 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1256 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic67 _ _ _ Shared03.fact427 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1257 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic76 _ _ _ Shared00.fact253 Shared03.fact569 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1258 : TopologyByExample.BSpace (sp45) :=
  propLogic76 _ _ _ Shared03.fact344 Shared03.fact536 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1259 : TopologyByExample.CSpace (sp45) :=
  propLogic76 _ _ _ Shared03.fact345 Shared03.fact548 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1260 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic76 _ _ _ Shared03.fact360 Shared03.fact556 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1261 : ¬(CompactSpace (sp45)) :=
  propLogic68 _ _ _ Shared03.fact552 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1262 : LocallyCompactSpace (sp45) :=
  propLogic76 _ _ _ Shared03.fact346 Shared03.fact566 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1263 : PrespectralSpace (sp45) :=
  propLogic76 _ _ _ Shared03.fact357 Shared03.fact554 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1264 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic68 _ _ _ Shared03.fact549 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1265 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic68 _ _ _ Shared03.fact568 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1266 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic67 _ _ _ Shared03.fact849 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1267 : ¬(Finite (sp45)) :=
  propLogic67 _ _ _ Shared03.fact631 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1268 : ¬(Countable (sp45)) :=
  propLogic68 _ _ _ Shared03.fact558 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1269 : FirstCountableTopology (sp45) :=
  propLogic76 _ _ _ Shared03.fact365 Shared03.fact564 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1270 : ¬(SecondCountableTopology (sp45)) :=
  propLogic68 _ _ _ Shared03.fact572 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1271 : BaireSpace (sp45) :=
  propLogic76 _ _ _ Shared03.fact823 Shared03.fact546 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1272 : T0Space (sp45) :=
  propLogic76 _ _ _ Shared03.fact372 Shared03.fact578 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1273 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic43 _ _ fact421 («conditional_rule.closed-extension-t-d» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1274 : Nonempty (sp41) := by
  have h2640 : Nonempty (sp59) := condition442
  let : Nonempty (sp59) := h2640
  have h2641 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2641
  have h2639 : Nonempty (sp41) := inferInstance
  exact h2639
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1275 : Nonempty (sp4) := by
  have h2642 : Nonempty (sp41) := condition1274
  let : Nonempty (sp41) := h2642
  have h2638 : Nonempty (sp4) := inferInstance
  exact h2638
private theorem fact1276 : ¬(T1Space (sp0)) :=
  have _h2643 : Nonempty (sp4) := condition1275
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp4)))
private theorem fact1277 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2646 : Nonempty (sp4) := condition1275
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp4)))
private theorem fact1278 : ¬(T2Space (sp0)) :=
  have _h2649 : Nonempty (sp4) := condition1275
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp4)))
private theorem fact1279 : TopologyByExample.DSpace (sp0) :=
  propLogic44 _ _ fact426 («conditional_rule.closed-extension-d-space» (X := (sp4)))
private theorem fact1280 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic43 _ _ fact427 («conditional_rule.closed-extension-well-filtered» (X := (sp4)))
private theorem fact1281 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic43 _ _ fact428 («conditional_rule.closed-extension-sober» (X := (sp4)))
private theorem fact1282 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic96 _ _ fact429 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp4)))
private theorem fact1283 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic97 _ _ _ fact430 («conditional_rule.closed-extension-scott» (X := (sp4)))
private theorem fact1284 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic43 _ _ fact431 («conditional_rule.closed-extension-b-space» (X := (sp4)))
private theorem fact1285 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic43 _ _ fact432 («conditional_rule.closed-extension-c-space» (X := (sp4)))
private theorem fact1286 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic44 _ _ fact434 («conditional_rule.closed-extension-core-compact» (X := (sp4)))
private theorem fact1287 : CompactSpace (sp0) :=
  propLogic44 _ _ fact436 («conditional_rule.closed-extension-compact» (X := (sp4)))
private theorem fact1288 : LocallyCompactSpace (sp0) :=
  propLogic44 _ _ fact438 («conditional_rule.closed-extension-locally-compact» (X := (sp4)))
private theorem fact1289 : PrespectralSpace (sp0) :=
  propLogic44 _ _ fact440 («conditional_rule.closed-extension-compact-open-basis» (X := (sp4)))
private theorem fact1290 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic43 _ _ fact445 («conditional_rule.closed-extension-coherent» (X := (sp4)))
private theorem fact1291 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic43 _ _ fact447 («conditional_rule.closed-extension-noetherian» (X := (sp4)))
private theorem fact1292 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2678 : Nonempty (sp4) := condition1275
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp4)))
private theorem fact1293 : ¬(Finite (sp0)) :=
  propLogic43 _ _ fact449 («conditional_rule.closed-extension-finite» (X := (sp4)))
private theorem fact1294 : ¬(Countable (sp0)) :=
  propLogic43 _ _ fact451 («conditional_rule.closed-extension-countable» (X := (sp4)))
private theorem fact1295 : FirstCountableTopology (sp0) :=
  propLogic44 _ _ fact453 («conditional_rule.closed-extension-first-countable» (X := (sp4)))
private theorem fact1296 : ¬(SecondCountableTopology (sp0)) :=
  propLogic43 _ _ fact455 («conditional_rule.closed-extension-second-countable» (X := (sp4)))
private theorem fact1297 : BaireSpace (sp0) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp4)))
private theorem fact1298 : T0Space (sp0) :=
  propLogic44 _ _ fact458 («conditional_rule.closed-extension-t0» (X := (sp4)))
private theorem fact1299 : TopologyByExample.TDSpace (sp6) :=
  propLogic44 _ _ fact459 («conditional_rule.closed-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1300 : Nonempty (sp29) := by
  have h2696 : Nonempty (sp59) := condition442
  let : Nonempty (sp59) := h2696
  have h2695 : Nonempty (sp29) := inferInstance
  exact h2695
private theorem fact1301 : ¬(T1Space (sp6)) :=
  have _h2697 : Nonempty (sp29) := condition1300
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1302 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2700 : Nonempty (sp29) := condition1300
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1303 : ¬(T2Space (sp6)) :=
  have _h2703 : Nonempty (sp29) := condition1300
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1304 : TopologyByExample.DSpace (sp6) :=
  propLogic44 _ _ fact463 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1305 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic43 _ _ fact464 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1306 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic43 _ _ fact465 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1307 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic96 _ _ fact466 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1308 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic97 _ _ _ fact467 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1309 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic43 _ _ fact468 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1310 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic43 _ _ fact469 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1311 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic44 _ _ fact470 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1312 : CompactSpace (sp6) :=
  propLogic44 _ _ fact471 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1313 : LocallyCompactSpace (sp6) :=
  propLogic44 _ _ fact472 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1314 : PrespectralSpace (sp6) :=
  propLogic44 _ _ fact473 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1315 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic43 _ _ fact474 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1316 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic43 _ _ fact475 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1317 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2732 : Nonempty (sp29) := condition1300
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1318 : ¬(Finite (sp6)) :=
  propLogic43 _ _ fact477 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1319 : ¬(Countable (sp6)) :=
  propLogic43 _ _ fact478 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1320 : FirstCountableTopology (sp6) :=
  propLogic44 _ _ fact479 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1321 : ¬(SecondCountableTopology (sp6)) :=
  propLogic43 _ _ fact480 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1322 : BaireSpace (sp6) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1323 : T0Space (sp6) :=
  propLogic44 _ _ fact482 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1324 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic94 _ _ _ Shared03.fact371 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1325 : ¬(T1Space (sp16)) :=
  propLogic95 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1326 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic95 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1327 : ¬(T2Space (sp16)) :=
  propLogic95 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1328 : TopologyByExample.DSpace (sp16) :=
  propLogic93 _ _ _ Shared00.fact112 Shared03.fact362 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1329 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic93 _ _ _ Shared00.fact150 Shared03.fact374 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1330 : TopologyByExample.SoberSpace (sp16) :=
  propLogic93 _ _ _ Shared00.fact136 Shared03.fact369 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1331 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic94 _ _ _ Shared03.fact337 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1332 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic94 _ _ _ Shared03.fact368 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1333 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic94 _ _ _ Shared03.fact338 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1334 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic94 _ _ _ Shared03.fact351 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1335 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic93 _ _ _ Shared00.fact109 Shared03.fact361 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1336 : CompactSpace (sp16) :=
  propLogic93 _ _ _ Shared00.fact100 Shared03.fact356 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1337 : LocallyCompactSpace (sp16) :=
  propLogic93 _ _ _ Shared00.fact125 Shared03.fact367 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1338 : PrespectralSpace (sp16) :=
  propLogic93 _ _ _ Shared00.fact104 Shared03.fact358 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1339 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic94 _ _ _ Shared03.fact352 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1340 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic95 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1341 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic95 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1342 : ¬(Finite (sp16)) :=
  propLogic95 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1343 : ¬(Countable (sp16)) :=
  propLogic95 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1344 : FirstCountableTopology (sp16) :=
  propLogic93 _ _ _ Shared00.fact119 Shared03.fact366 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1345 : ¬(SecondCountableTopology (sp16)) :=
  propLogic95 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1346 : BaireSpace (sp16) :=
  propLogic93 _ _ _ Shared00.fact93 Shared03.fact350 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1347 : T0Space (sp16) :=
  propLogic93 _ _ _ Shared00.fact143 Shared03.fact373 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1348 : TopologyByExample.TDSpace (sp41) :=
  propLogic16 _ _ _ Shared00.fact142 Shared03.fact270 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1349 : ¬(T1Space (sp41)) :=
  have _h2797 : Nonempty (sp59) := condition442
  have _h2798 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic67 _ _ _ Shared00.fact144 («conditional_rule.product-t1» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1350 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h2801 : Nonempty (sp59) := condition442
  have _h2802 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic71 _ _ _ Shared03.fact484 («conditional_rule.product-kc-space-factors» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1351 : ¬(T2Space (sp41)) :=
  have _h2805 : Nonempty (sp59) := condition442
  have _h2806 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact488 («conditional_rule.product-t2» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1352 : TopologyByExample.SoberSpace (sp41) :=
  propLogic16 _ _ _ Shared00.fact136 Shared03.fact341 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1353 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic4 _ _ fact1352 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp41)))
private theorem fact1354 : ¬(AlexandrovDiscrete (sp41)) :=
  have _h2813 : Nonempty (sp59) := condition442
  have _h2814 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact218 («conditional_rule.product-alexandrov» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1355 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  have _h2817 : Nonempty (sp59) := condition442
  have _h2818 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic73 _ _ _ _ _ Shared03.fact260 («conditional_rule.product-scott-transfers» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1356 : ¬(TopologyByExample.BSpace (sp41)) :=
  have _h2821 : Nonempty (sp59) := condition442
  have _h2822 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact224 («conditional_rule.product-b-space» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1357 : ¬(TopologyByExample.CSpace (sp41)) :=
  have _h2825 : Nonempty (sp59) := condition442
  have _h2826 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact223 («conditional_rule.product-c-space» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1358 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h2829 : Nonempty (sp59) := condition442
  have _h2830 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact216 («conditional_rule.product-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1359 : ¬(Finite (sp41)) :=
  have _h2833 : Nonempty (sp59) := condition442
  have _h2834 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic68 _ _ _ Shared03.fact246 («conditional_rule.product-finite» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1360 : BaireSpace (sp41) :=
  have _h2837 : Nonempty (sp59) := condition442
  have _h2838 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition443
  propLogic79 _ _ _ _ _ _ _ Shared00.fact93 Shared03.fact340 Shared03.fact342 («conditional_rule.product-baire-transfers» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1361 : TopologyByExample.TDSpace (sp57) :=
  propLogic76 _ _ _ fact486 Shared03.fact270 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1362 : T1Space (sp57) :=
  propLogic76 _ _ _ fact485 Shared03.fact215 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1363 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic68 _ _ _ Shared03.fact484 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1364 : ¬(T2Space (sp57)) :=
  propLogic68 _ _ _ Shared03.fact488 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1365 : TopologyByExample.DSpace (sp57) :=
  propLogic76 _ _ _ fact491 Shared03.fact243 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1366 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact801 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1367 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic76 _ _ _ fact1366 Shared03.fact342 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1368 : TopologyByExample.SoberSpace (sp57) :=
  propLogic76 _ _ _ fact521 Shared03.fact341 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1369 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic68 _ _ _ Shared03.fact218 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1370 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic68 _ _ _ Shared03.fact260 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1371 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic68 _ _ _ Shared03.fact224 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1372 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic68 _ _ _ Shared03.fact223 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1373 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic76 _ _ _ fact512 Shared03.fact359 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1374 : CompactSpace (sp57) :=
  propLogic76 _ _ _ fact508 Shared03.fact353 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1375 : LocallyCompactSpace (sp57) :=
  propLogic76 _ _ _ fact511 Shared03.fact340 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1376 : PrespectralSpace (sp57) :=
  propLogic76 _ _ _ fact518 Shared03.fact339 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1377 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic68 _ _ _ Shared03.fact236 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1378 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic68 _ _ _ Shared03.fact257 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1379 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic68 _ _ _ Shared03.fact216 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1380 : ¬(Finite (sp57)) :=
  propLogic68 _ _ _ Shared03.fact246 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1381 : ¬(Countable (sp57)) :=
  propLogic68 _ _ _ Shared03.fact239 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1382 : FirstCountableTopology (sp57) :=
  propLogic76 _ _ _ fact522 Shared03.fact252 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1383 : ¬(SecondCountableTopology (sp57)) :=
  propLogic67 _ _ _ fact496 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1384 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact508 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1385 : BaireSpace TopologyByExample.DoubleArrow :=
  propLogic15 _ _ _ fact1384 fact510 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1386 : BaireSpace (sp57) :=
  propLogic76 _ _ _ fact1385 Shared03.fact343 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1387 : T0Space (sp57) :=
  propLogic76 _ _ _ fact533 Shared03.fact274 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1388 : ¬(T1Space (sp39)) :=
  have _h2896 : Nonempty (sp59) := condition442
  have _h2897 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic67 _ _ _ Shared00.fact144 («conditional_rule.product-t1» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1389 : ¬(T1Space (sp9)) :=
  propLogic94 _ _ _ fact1388 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1390 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h2902 : Nonempty (sp59) := condition442
  have _h2903 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic100 _ _ _ Shared00.fact124 («conditional_rule.product-kc-space-factors» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1391 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic94 _ _ _ fact1390 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1392 : ¬(T2Space (sp39)) :=
  have _h2908 : Nonempty (sp59) := condition442
  have _h2909 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic67 _ _ _ Shared00.fact146 («conditional_rule.product-t2» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1393 : ¬(T2Space (sp9)) :=
  propLogic94 _ _ _ fact1392 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1394 : TopologyByExample.DSpace (sp9) :=
  propLogic93 _ _ _ Shared03.fact1043 fact546 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1395 : TopologyByExample.SoberSpace (sp39) :=
  propLogic16 _ _ _ Shared00.fact136 Shared03.fact381 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1396 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic4 _ _ fact1395 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp39)))
private theorem fact1397 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic93 _ _ _ Shared03.fact1050 fact1396 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1398 : TopologyByExample.SoberSpace (sp9) :=
  propLogic93 _ _ _ Shared03.fact1046 fact1395 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1399 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h2924 : Nonempty (sp59) := condition442
  have _h2925 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic67 _ _ _ Shared00.fact157 («conditional_rule.product-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1400 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic94 _ _ _ fact1399 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1401 : ¬(Finite (sp39)) :=
  have _h2930 : Nonempty (sp59) := condition442
  have _h2931 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic67 _ _ _ Shared00.fact114 («conditional_rule.product-finite» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1402 : ¬(Finite (sp9)) :=
  propLogic94 _ _ _ fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1403 : BaireSpace (sp39) :=
  have _h2936 : Nonempty (sp59) := condition442
  have _h2937 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition566
  propLogic79 _ _ _ _ _ _ _ Shared00.fact93 Shared03.fact377 Shared03.fact382 («conditional_rule.product-baire-transfers» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1404 : BaireSpace (sp9) :=
  propLogic93 _ _ _ Shared03.fact951 fact1403 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1405 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic68 _ _ _ Shared02.fact986 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1406 : ¬(T1Space (sp21)) :=
  propLogic67 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1407 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic67 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1408 : ¬(T2Space (sp21)) :=
  propLogic67 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1409 : TopologyByExample.DSpace (sp21) :=
  propLogic76 _ _ _ Shared00.fact112 Shared02.fact979 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1410 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic76 _ _ _ Shared00.fact150 Shared01.fact613 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1411 : TopologyByExample.SoberSpace (sp21) :=
  propLogic76 _ _ _ Shared00.fact136 Shared01.fact606 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1412 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic68 _ _ _ Shared02.fact942 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1413 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic76 _ _ _ Shared00.fact129 Shared02.fact980 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1414 : TopologyByExample.BSpace (sp21) :=
  propLogic76 _ _ _ Shared00.fact86 Shared02.fact946 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1415 : TopologyByExample.CSpace (sp21) :=
  propLogic76 _ _ _ Shared00.fact96 Shared02.fact950 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1416 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic76 _ _ _ Shared00.fact109 Shared02.fact963 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1417 : CompactSpace (sp21) :=
  propLogic76 _ _ _ Shared00.fact100 Shared02.fact956 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1418 : LocallyCompactSpace (sp21) :=
  propLogic76 _ _ _ Shared00.fact125 Shared02.fact975 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1419 : PrespectralSpace (sp21) :=
  propLogic76 _ _ _ Shared00.fact104 Shared02.fact959 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1420 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic68 _ _ _ Shared02.fact953 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1421 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic67 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1422 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic67 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1423 : ¬(Finite (sp21)) :=
  propLogic67 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1424 : ¬(Countable (sp21)) :=
  propLogic67 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1425 : FirstCountableTopology (sp21) :=
  propLogic76 _ _ _ Shared00.fact119 Shared02.fact972 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1426 : ¬(SecondCountableTopology (sp21)) :=
  propLogic67 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1427 : BaireSpace (sp21) :=
  propLogic76 _ _ _ Shared00.fact93 Shared01.fact577 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1428 : T0Space (sp21) :=
  propLogic76 _ _ _ Shared00.fact143 Shared02.fact990 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1429 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic94 _ _ _ Shared00.fact651 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1430 : ¬(T1Space (sp7)) :=
  propLogic95 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1431 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic95 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1432 : ¬(T2Space (sp7)) :=
  propLogic95 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1433 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic94 _ _ _ Shared00.fact644 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1434 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic94 _ _ _ Shared00.fact653 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1435 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic94 _ _ _ Shared00.fact650 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1436 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic94 _ _ _ Shared00.fact626 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1437 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic94 _ _ _ Shared00.fact649 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1438 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic94 _ _ _ Shared00.fact629 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1439 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic94 _ _ _ Shared00.fact636 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1440 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic93 _ _ _ Shared00.fact109 Shared00.fact643 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1441 : CompactSpace (sp7) :=
  propLogic93 _ _ _ Shared00.fact100 Shared00.fact640 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1442 : LocallyCompactSpace (sp7) :=
  propLogic93 _ _ _ Shared00.fact125 Shared00.fact648 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1443 : PrespectralSpace (sp7) :=
  propLogic93 _ _ _ Shared00.fact104 Shared00.fact641 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1444 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic93 _ _ _ Shared00.fact97 Shared00.fact638 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1445 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic95 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1446 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic95 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1447 : ¬(Finite (sp7)) :=
  propLogic95 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1448 : ¬(Countable (sp7)) :=
  propLogic95 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1449 : FirstCountableTopology (sp7) :=
  propLogic93 _ _ _ Shared00.fact119 Shared00.fact647 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1450 : ¬(SecondCountableTopology (sp7)) :=
  propLogic95 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1451 : BaireSpace (sp7) :=
  propLogic93 _ _ _ Shared00.fact93 Shared00.fact635 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1452 : T0Space (sp7) :=
  propLogic93 _ _ _ Shared00.fact143 Shared00.fact652 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1453 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic43 _ _ fact738 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1454 : Nonempty (sp32) := by
  have h3040 : Nonempty (sp59) := condition442
  let : Nonempty (sp59) := h3040
  have h3039 : Nonempty (sp32) := inferInstance
  exact h3039
private theorem fact1455 : ¬(T1Space (sp8)) :=
  have _h3041 : Nonempty (sp32) := condition1454
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1456 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h3044 : Nonempty (sp32) := condition1454
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1457 : ¬(T2Space (sp8)) :=
  have _h3047 : Nonempty (sp32) := condition1454
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1458 : TopologyByExample.DSpace (sp8) :=
  propLogic44 _ _ fact742 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1459 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic43 _ _ fact743 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1460 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic43 _ _ fact744 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1461 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic96 _ _ fact745 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1462 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic97 _ _ _ fact746 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1463 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic43 _ _ fact747 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1464 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic43 _ _ fact748 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1465 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic44 _ _ fact749 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1466 : CompactSpace (sp8) :=
  propLogic44 _ _ fact750 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1467 : LocallyCompactSpace (sp8) :=
  propLogic44 _ _ fact751 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1468 : PrespectralSpace (sp8) :=
  propLogic44 _ _ fact752 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1469 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic44 _ _ fact753 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1470 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic43 _ _ fact754 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1471 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h3076 : Nonempty (sp32) := condition1454
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1472 : ¬(Finite (sp8)) :=
  propLogic43 _ _ fact756 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1473 : ¬(Countable (sp8)) :=
  propLogic43 _ _ fact757 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1474 : FirstCountableTopology (sp8) :=
  propLogic44 _ _ fact758 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1475 : ¬(SecondCountableTopology (sp8)) :=
  propLogic43 _ _ fact759 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1476 : BaireSpace (sp8) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1477 : T0Space (sp8) :=
  propLogic44 _ _ fact761 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1478 : TopologyByExample.TDSpace (sp34) :=
  propLogic44 _ _ fact762 («conditional_rule.closed-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1479 : Nonempty (sp53) := by
  have h3094 : Nonempty (sp59) := condition442
  let : Nonempty (sp59) := h3094
  have h3093 : Nonempty (sp53) := inferInstance
  exact h3093
private theorem fact1480 : ¬(T1Space (sp34)) :=
  have _h3095 : Nonempty (sp53) := condition1479
  propLogic45 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1481 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h3098 : Nonempty (sp53) := condition1479
  propLogic45 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1482 : ¬(T2Space (sp34)) :=
  have _h3101 : Nonempty (sp53) := condition1479
  propLogic45 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1483 : TopologyByExample.DSpace (sp34) :=
  propLogic44 _ _ fact766 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1484 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic43 _ _ fact767 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1485 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic43 _ _ fact768 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1486 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic96 _ _ fact769 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1487 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic97 _ _ _ fact770 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1488 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic43 _ _ fact771 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1489 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic43 _ _ fact772 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1490 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic44 _ _ fact773 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1491 : CompactSpace (sp34) :=
  propLogic44 _ _ fact774 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1492 : LocallyCompactSpace (sp34) :=
  propLogic44 _ _ fact775 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1493 : PrespectralSpace (sp34) :=
  propLogic44 _ _ fact776 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1494 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic44 _ _ fact777 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1495 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic43 _ _ fact778 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1496 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h3130 : Nonempty (sp53) := condition1479
  propLogic45 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1497 : ¬(Finite (sp34)) :=
  propLogic43 _ _ fact780 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1498 : ¬(Countable (sp34)) :=
  propLogic43 _ _ fact781 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1499 : FirstCountableTopology (sp34) :=
  propLogic44 _ _ fact782 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1500 : ¬(SecondCountableTopology (sp34)) :=
  propLogic43 _ _ fact783 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1501 : BaireSpace (sp34) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1502 : T0Space (sp34) :=
  propLogic44 _ _ fact785 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1503 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic68 _ _ _ Shared03.fact976 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1504 : ¬(T1Space (sp14)) :=
  propLogic67 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1505 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic67 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1506 : ¬(T2Space (sp14)) :=
  propLogic67 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1507 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic68 _ _ _ Shared03.fact965 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1508 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic68 _ _ _ Shared03.fact980 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1509 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic68 _ _ _ Shared03.fact975 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1510 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic68 _ _ _ Shared03.fact947 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1511 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic76 _ _ _ Shared00.fact129 Shared03.fact973 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1512 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic68 _ _ _ Shared03.fact950 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1513 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic68 _ _ _ Shared03.fact953 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1514 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic76 _ _ _ Shared00.fact109 Shared03.fact964 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1515 : CompactSpace (sp14) :=
  propLogic76 _ _ _ Shared00.fact100 Shared03.fact959 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1516 : LocallyCompactSpace (sp14) :=
  propLogic76 _ _ _ Shared00.fact125 Shared03.fact971 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1517 : PrespectralSpace (sp14) :=
  propLogic76 _ _ _ Shared00.fact104 Shared03.fact961 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1518 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic76 _ _ _ Shared00.fact97 Shared03.fact956 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1519 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic67 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1520 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic67 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1521 : ¬(Finite (sp14)) :=
  propLogic67 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1522 : ¬(Countable (sp14)) :=
  propLogic67 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1523 : FirstCountableTopology (sp14) :=
  propLogic76 _ _ _ Shared00.fact119 Shared03.fact969 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1524 : ¬(SecondCountableTopology (sp14)) :=
  propLogic67 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1525 : BaireSpace (sp14) :=
  propLogic76 _ _ _ Shared00.fact93 Shared03.fact952 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1526 : T0Space (sp14) :=
  propLogic76 _ _ _ Shared00.fact143 Shared03.fact977 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1527 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic46 _ _ _ Shared03.fact945 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1528 : ¬(T1Space (sp40)) :=
  propLogic48 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1529 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic48 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1530 : ¬(T2Space (sp40)) :=
  propLogic48 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1531 : TopologyByExample.DSpace (sp40) :=
  propLogic47 _ _ _ Shared00.fact112 Shared03.fact1043 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1532 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic47 _ _ _ Shared00.fact150 Shared03.fact1050 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1533 : TopologyByExample.SoberSpace (sp40) :=
  propLogic47 _ _ _ Shared00.fact136 Shared03.fact1046 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1534 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic46 _ _ _ Shared03.fact946 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1535 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic47 _ _ _ Shared00.fact129 Shared03.fact972 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1536 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic46 _ _ _ Shared03.fact949 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1537 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic46 _ _ _ Shared03.fact948 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1538 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic47 _ _ _ Shared00.fact109 Shared03.fact963 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1539 : CompactSpace (sp40) :=
  propLogic47 _ _ _ Shared00.fact100 Shared03.fact957 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1540 : LocallyCompactSpace (sp40) :=
  propLogic47 _ _ _ Shared00.fact125 Shared03.fact962 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1541 : PrespectralSpace (sp40) :=
  propLogic47 _ _ _ Shared00.fact104 Shared03.fact960 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1542 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic47 _ _ _ Shared00.fact97 Shared03.fact955 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1543 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic48 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1544 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic48 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1545 : ¬(Finite (sp40)) :=
  propLogic48 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1546 : ¬(Countable (sp40)) :=
  propLogic48 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1547 : FirstCountableTopology (sp40) :=
  propLogic47 _ _ _ Shared00.fact119 Shared03.fact968 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1548 : ¬(SecondCountableTopology (sp40)) :=
  propLogic48 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1549 : BaireSpace (sp40) :=
  propLogic47 _ _ _ Shared00.fact93 Shared03.fact951 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1550 : T0Space (sp40) :=
  propLogic47 _ _ _ Shared00.fact143 Shared03.fact944 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1551 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic94 _ _ _ Shared03.fact447 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1552 : ¬(T1Space (sp10)) :=
  propLogic95 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1553 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic95 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1554 : ¬(T2Space (sp10)) :=
  propLogic95 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1555 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic94 _ _ _ Shared03.fact439 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1556 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic94 _ _ _ Shared03.fact451 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1557 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic94 _ _ _ Shared03.fact446 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1558 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic94 _ _ _ Shared03.fact429 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1559 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic94 _ _ _ Shared03.fact444 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1560 : TopologyByExample.BSpace (sp10) :=
  propLogic93 _ _ _ Shared00.fact86 Shared03.fact430 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1561 : TopologyByExample.CSpace (sp10) :=
  propLogic93 _ _ _ Shared00.fact96 Shared03.fact432 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1562 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic93 _ _ _ Shared00.fact109 Shared03.fact437 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1563 : CompactSpace (sp10) :=
  propLogic93 _ _ _ Shared00.fact100 Shared03.fact435 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1564 : LocallyCompactSpace (sp10) :=
  propLogic93 _ _ _ Shared00.fact125 Shared03.fact443 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1565 : PrespectralSpace (sp10) :=
  propLogic93 _ _ _ Shared00.fact104 Shared03.fact436 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1566 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic93 _ _ _ Shared00.fact97 Shared03.fact434 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1567 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic95 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1568 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic95 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1569 : ¬(Finite (sp10)) :=
  propLogic95 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1570 : ¬(Countable (sp10)) :=
  propLogic95 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1571 : FirstCountableTopology (sp10) :=
  propLogic93 _ _ _ Shared00.fact119 Shared03.fact441 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1572 : ¬(SecondCountableTopology (sp10)) :=
  propLogic95 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1573 : BaireSpace (sp10) :=
  propLogic93 _ _ _ Shared00.fact93 Shared03.fact431 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1574 : T0Space (sp10) :=
  propLogic93 _ _ _ Shared00.fact143 Shared03.fact448 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1575 : TopologyByExample.TDSpace (sp37) :=
  propLogic76 _ _ _ Shared00.fact142 Shared03.fact26 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1576 : ¬(T1Space (sp37)) :=
  propLogic68 _ _ _ Shared03.fact27 («conditional_rule.sum-t1» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1577 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic68 _ _ _ Shared03.fact24 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1578 : ¬(T2Space (sp37)) :=
  propLogic68 _ _ _ Shared03.fact28 («conditional_rule.sum-t2» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1579 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic68 _ _ _ Shared03.fact18 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1580 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic68 _ _ _ Shared03.fact23 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1581 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic68 _ _ _ Shared03.fact25 («conditional_rule.sum-sober» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1582 : AlexandrovDiscrete (sp37) :=
  propLogic76 _ _ _ fact620 Shared03.fact0 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1583 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic68 _ _ _ Shared03.fact19 («conditional_rule.sum-scott» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1584 : TopologyByExample.BSpace (sp37) :=
  propLogic76 _ _ _ Shared00.fact86 Shared03.fact1 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1585 : TopologyByExample.CSpace (sp37) :=
  propLogic76 _ _ _ Shared00.fact96 Shared03.fact3 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1586 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic76 _ _ _ Shared00.fact109 Shared03.fact16 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1587 : CompactSpace (sp37) :=
  propLogic76 _ _ _ Shared00.fact100 Shared03.fact6 («conditional_rule.sum-compact» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1588 : LocallyCompactSpace (sp37) :=
  propLogic76 _ _ _ Shared00.fact125 Shared03.fact15 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1589 : PrespectralSpace (sp37) :=
  propLogic76 _ _ _ Shared00.fact104 Shared03.fact7 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1590 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic76 _ _ _ Shared00.fact97 Shared03.fact5 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1591 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic67 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1592 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic68 _ _ _ Shared03.fact29 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1593 : ¬(Finite (sp37)) :=
  propLogic68 _ _ _ Shared03.fact20 («conditional_rule.sum-finite» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1594 : ¬(Countable (sp37)) :=
  propLogic68 _ _ _ Shared03.fact17 («conditional_rule.sum-countable» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1595 : FirstCountableTopology (sp37) :=
  propLogic76 _ _ _ Shared00.fact119 Shared03.fact21 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1596 : ¬(SecondCountableTopology (sp37)) :=
  propLogic68 _ _ _ Shared03.fact12 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1597 : BaireSpace (sp37) :=
  propLogic76 _ _ _ Shared00.fact93 Shared03.fact2 («conditional_rule.sum-baire» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1598 : T0Space (sp37) :=
  propLogic76 _ _ _ Shared00.fact143 Shared03.fact22 («conditional_rule.sum-t0» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1599 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic68 _ _ _ Shared03.fact370 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1600 : ¬(T1Space (sp43)) :=
  propLogic67 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1601 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic67 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1602 : ¬(T2Space (sp43)) :=
  propLogic67 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1603 : TopologyByExample.DSpace (sp43) :=
  propLogic76 _ _ _ Shared00.fact112 Shared03.fact347 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1604 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic76 _ _ _ Shared00.fact150 Shared03.fact349 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1605 : TopologyByExample.SoberSpace (sp43) :=
  propLogic76 _ _ _ Shared00.fact136 Shared03.fact348 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1606 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic68 _ _ _ Shared03.fact427 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1607 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic76 _ _ _ Shared00.fact129 Shared00.fact253 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1608 : TopologyByExample.BSpace (sp43) :=
  propLogic76 _ _ _ Shared00.fact86 Shared03.fact344 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1609 : TopologyByExample.CSpace (sp43) :=
  propLogic76 _ _ _ Shared00.fact96 Shared03.fact345 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1610 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic76 _ _ _ Shared00.fact109 Shared03.fact360 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1611 : CompactSpace (sp43) :=
  propLogic76 _ _ _ Shared00.fact100 Shared03.fact355 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1612 : LocallyCompactSpace (sp43) :=
  propLogic76 _ _ _ Shared00.fact125 Shared03.fact346 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1613 : PrespectralSpace (sp43) :=
  propLogic76 _ _ _ Shared00.fact104 Shared03.fact357 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1614 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic76 _ _ _ Shared00.fact97 Shared03.fact787 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1615 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic67 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1616 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic67 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1617 : ¬(Finite (sp43)) :=
  propLogic67 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1618 : ¬(Countable (sp43)) :=
  propLogic67 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1619 : FirstCountableTopology (sp43) :=
  propLogic76 _ _ _ Shared00.fact119 Shared03.fact365 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1620 : ¬(SecondCountableTopology (sp43)) :=
  propLogic67 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1621 : BaireSpace (sp43) :=
  propLogic76 _ _ _ Shared00.fact93 Shared03.fact823 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1622 : T0Space (sp43) :=
  propLogic76 _ _ _ Shared00.fact143 Shared03.fact372 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1623 : TopologyByExample.TDSpace (sp42) :=
  propLogic76 _ _ _ Shared00.fact142 Shared01.fact211 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1624 : ¬(T1Space (sp42)) :=
  propLogic67 _ _ _ Shared00.fact144 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1625 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic67 _ _ _ Shared00.fact124 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1626 : ¬(T2Space (sp42)) :=
  propLogic67 _ _ _ Shared00.fact146 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1627 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic68 _ _ _ Shared03.fact831 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1628 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic68 _ _ _ Shared03.fact840 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1629 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic68 _ _ _ Shared03.fact841 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1630 : AlexandrovDiscrete (sp42) :=
  propLogic76 _ _ _ fact620 Shared03.fact833 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1631 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic76 _ _ _ Shared00.fact129 Shared03.fact880 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1632 : TopologyByExample.BSpace (sp42) :=
  propLogic76 _ _ _ Shared00.fact86 Shared02.fact1007 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1633 : TopologyByExample.CSpace (sp42) :=
  propLogic76 _ _ _ Shared00.fact96 Shared02.fact1008 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1634 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic76 _ _ _ Shared00.fact109 Shared03.fact863 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1635 : CompactSpace (sp42) :=
  propLogic76 _ _ _ Shared00.fact100 Shared03.fact958 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1636 : LocallyCompactSpace (sp42) :=
  propLogic76 _ _ _ Shared00.fact125 Shared03.fact862 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1637 : PrespectralSpace (sp42) :=
  propLogic76 _ _ _ Shared00.fact104 Shared03.fact858 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1638 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic76 _ _ _ Shared00.fact97 Shared03.fact827 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1639 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic67 _ _ _ Shared00.fact113 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1640 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic67 _ _ _ Shared00.fact157 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1641 : ¬(Finite (sp42)) :=
  propLogic67 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1642 : ¬(Countable (sp42)) :=
  propLogic67 _ _ _ Shared00.fact111 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1643 : FirstCountableTopology (sp42) :=
  propLogic76 _ _ _ Shared00.fact119 Shared03.fact834 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1644 : ¬(SecondCountableTopology (sp42)) :=
  propLogic67 _ _ _ Shared00.fact131 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1645 : BaireSpace (sp42) :=
  propLogic76 _ _ _ Shared00.fact93 Shared03.fact824 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1646 : T0Space (sp42) :=
  propLogic76 _ _ _ Shared00.fact143 Shared03.fact839 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1647 : TopologyByExample.DSpace Bool :=
  propLogic3 _ _ Shared02.fact22 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Bool)))
private theorem fact1648 : TopologyByExample.CoherentSpace Bool :=
  propLogic3 _ _ Shared02.fact124 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Bool)))
private theorem fact1649 : Countable Bool :=
  propLogic3 _ _ Shared02.fact33 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
-- 10000000000111100000000: sum(fort-two-to-c, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact18, fact20, fact23, fact24, fact29, fact30, fact31, fact37, fact38, fact41, fact42, fact43, fact49, fact51, fact52, fact53⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (30721 : Nat).testBit i.val) :=
  Core.mk_realises 30721 (dec_true fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact18) (dec_false fact20) (dec_false fact23) (dec_false fact24) (dec_true fact29) (dec_true fact30) (dec_true fact31) (dec_true fact37) (dec_false fact38) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact49) (dec_false fact51) (dec_false fact52) (dec_false fact53)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30721 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact55, realises52⟩
-- 11001110000000010000000: sum(erdos-space, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (32883 : Nat).testBit i.val) :=
  Core.mk_realises 32883 (dec_true fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_true fact61) (dec_true fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32883 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact79, realises70⟩
-- 11001110000010010000000: sum(opc-arens-fort, one-point-compactification(erdos-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) := ⟨fact82, fact83, fact84, fact86, fact88, fact90, fact92, fact99, fact101, fact105, fact106, fact108, fact110, fact111, fact113, fact115, fact117, fact119, fact121, fact123, fact127, fact129, fact131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) = (fun i ↦ (36979 : Nat).testBit i.val) :=
  Core.mk_realises 36979 (dec_true fact82) (dec_true fact83) (dec_false fact84) (dec_false fact86) (dec_true fact88) (dec_true fact90) (dec_true fact92) (dec_false fact99) (dec_false fact101) (dec_false fact105) (dec_false fact106) (dec_false fact108) (dec_true fact110) (dec_false fact111) (dec_false fact113) (dec_true fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_false fact123) (dec_false fact127) (dec_false fact129) (dec_false fact131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36979 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))), inferInstance, fact133, realises85⟩
-- 11101110000010010000000: one-point-compactification(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (TopologyByExample.TDSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (T1Space (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.KCSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(T2Space (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(FirstCountableTopology (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(SecondCountableTopology (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(BaireSpace (OnePoint (TopologyByExample.ErdosSpace)))) := ⟨fact81, fact80, fact124, fact85, fact87, fact89, fact91, fact98, fact100, fact104, fact103, fact107, fact109, fact102, fact112, fact114, fact116, fact118, fact120, fact122, fact126, fact128, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow (OnePoint (TopologyByExample.ErdosSpace)) = (fun i ↦ (36983 : Nat).testBit i.val) :=
  Core.mk_realises 36983 (dec_true fact81) (dec_true fact80) (dec_true fact124) (dec_false fact85) (dec_true fact87) (dec_true fact89) (dec_true fact91) (dec_false fact98) (dec_false fact100) (dec_false fact104) (dec_false fact103) (dec_false fact107) (dec_true fact109) (dec_false fact102) (dec_false fact112) (dec_true fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122) (dec_false fact126) (dec_false fact128) (dec_false fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36983 : Nat).testBit i.val) :=
  ⟨(OnePoint (TopologyByExample.ErdosSpace)), inferInstance, fact132, realises86⟩
-- 00000000000111110000000: sum(either-or, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (63488 : Nat).testBit i.val) :=
  Core.mk_realises 63488 (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_true fact145) (dec_true fact146) (dec_true fact147) (dec_true fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63488 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact157, realises114⟩
-- 00001000000111110000000: sum(either-or, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (63504 : Nat).testBit i.val) :=
  Core.mk_realises 63504 (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_true fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact169) (dec_true fact170) (dec_true fact171) (dec_true fact172) (dec_true fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact181, realises116⟩
-- 10001000000111110000000: sum(either-or, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (63505 : Nat).testBit i.val) :=
  Core.mk_realises 63505 (dec_true fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_true fact193) (dec_true fact194) (dec_true fact195) (dec_true fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63505 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact205, realises117⟩
-- 11111110000000010100000: finite-support-ordinal-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T1Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T2Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) := ⟨fact208, fact207, fact209, fact206, fact210, fact211, fact212, fact215, fact216, fact218, fact217, fact223, fact224, fact222, fact225, fact226, fact227, fact228, fact229, fact232, fact235, fact236, fact221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow (TopologyByExample.FiniteSupportOrdinalPower.Space) = (fun i ↦ (163967 : Nat).testBit i.val) :=
  Core.mk_realises 163967 (dec_true fact208) (dec_true fact207) (dec_true fact209) (dec_true fact206) (dec_true fact210) (dec_true fact211) (dec_true fact212) (dec_false fact215) (dec_false fact216) (dec_false fact218) (dec_false fact217) (dec_false fact223) (dec_false fact224) (dec_false fact222) (dec_false fact225) (dec_true fact226) (dec_false fact227) (dec_true fact228) (dec_false fact229) (dec_false fact232) (dec_false fact235) (dec_false fact236) (dec_false fact221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (163967 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FiniteSupportOrdinalPower.Space), inferInstance, fact237, realises130⟩
-- 11101100000000010001000: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨Shared03.fact812, Shared03.fact777, Shared03.fact789, Shared00.fact203, Shared03.fact801, Shared03.fact796, Shared03.fact817, Shared03.fact780, Shared03.fact813, Shared03.fact784, Shared03.fact783, Shared03.fact797, Shared03.fact792, Shared03.fact782, Shared03.fact794, Shared03.fact790, Shared03.fact810, Shared00.fact205, Shared03.fact803, Shared03.fact799, Shared03.fact807, Shared03.fact815, Shared01.fact256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (557111 : Nat).testBit i.val) :=
  Core.mk_realises 557111 (dec_true Shared03.fact812) (dec_true Shared03.fact777) (dec_true Shared03.fact789) (dec_false Shared00.fact203) (dec_true Shared03.fact801) (dec_true Shared03.fact796) (dec_false Shared03.fact817) (dec_false Shared03.fact780) (dec_false Shared03.fact813) (dec_false Shared03.fact784) (dec_false Shared03.fact783) (dec_false Shared03.fact797) (dec_false Shared03.fact792) (dec_false Shared03.fact782) (dec_false Shared03.fact794) (dec_true Shared03.fact790) (dec_false Shared03.fact810) (dec_false Shared00.fact205) (dec_false Shared03.fact803) (dec_true Shared03.fact799) (dec_false Shared03.fact807) (dec_false Shared03.fact815) (dec_false Shared01.fact256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, Shared03.fact820, realises174⟩
-- 10001100000010010001000: open-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared01.fact308, Shared01.fact285, Shared01.fact287, Shared01.fact311, Shared01.fact276, Shared01.fact312, Shared01.fact307, Shared01.fact242, Shared01.fact303, Shared01.fact246, Shared01.fact258, Shared01.fact273, Shared01.fact263, Shared01.fact288, Shared01.fact265, Shared01.fact262, Shared01.fact295, Shared01.fact313, Shared01.fact278, Shared01.fact274, Shared01.fact282, Shared01.fact305, Shared01.fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (561201 : Nat).testBit i.val) :=
  Core.mk_realises 561201 (dec_true Shared01.fact308) (dec_false Shared01.fact285) (dec_false Shared01.fact287) (dec_false Shared01.fact311) (dec_true Shared01.fact276) (dec_true Shared01.fact312) (dec_false Shared01.fact307) (dec_false Shared01.fact242) (dec_false Shared01.fact303) (dec_false Shared01.fact246) (dec_false Shared01.fact258) (dec_false Shared01.fact273) (dec_true Shared01.fact263) (dec_false Shared01.fact288) (dec_false Shared01.fact265) (dec_true Shared01.fact262) (dec_false Shared01.fact295) (dec_false Shared01.fact313) (dec_false Shared01.fact278) (dec_true Shared01.fact274) (dec_false Shared01.fact282) (dec_false Shared01.fact305) (dec_false Shared01.fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared01.fact310, realises188⟩
-- 00001000000101000000100: sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness229 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact238, fact239, fact240, fact241, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact251, fact255, fact257, fact259, fact261, fact263, fact264, fact265, fact267, fact269, fact271, fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises229 : Core.studyRow (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  Core.mk_realises 1058832 (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_true fact251) (dec_false fact255) (dec_true fact257) (dec_false fact259) (dec_false fact261) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact267) (dec_true fact269) (dec_false fact271) (dec_false fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact274, realises229⟩
-- 00000000101101000000100: sum(real-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness234 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises234 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  Core.mk_realises 1060096 (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_false fact284) (dec_true fact285) (dec_true fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_false fact296) (dec_false fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow234 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact298, realises234⟩
-- 10000000000111000000100: sum(either-or, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  Core.mk_realises 1062913 (dec_true fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_true fact311) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_true fact319) (dec_false fact320) (dec_false fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact322, realises236⟩
-- 00000000101111000000100: open-extension(sum(real-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness242 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact323, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises242 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1064192 : Nat).testBit i.val) :=
  Core.mk_realises 1064192 (dec_false fact323) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_true fact335) (dec_true fact336) (dec_true fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow242 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064192 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact348, realises242⟩
-- 00000000111101100000100: sum(nat-top-scott, sum(nat-upper-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness251 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact349, fact350, fact351, fact352, fact354, fact356, fact358, fact359, fact361, fact363, fact365, fact367, fact369, fact371, fact373, fact375, fact377, fact378, fact379, fact381, fact383, fact385, fact387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises251 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1076992 : Nat).testBit i.val) :=
  Core.mk_realises 1076992 (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact354) (dec_false fact356) (dec_false fact358) (dec_false fact359) (dec_true fact361) (dec_true fact363) (dec_true fact365) (dec_true fact367) (dec_false fact369) (dec_true fact371) (dec_true fact373) (dec_false fact375) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact381) (dec_true fact383) (dec_false fact385) (dec_false fact387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow251 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact389, realises251⟩
-- 10000001111101100000100: sum(nat-upper-alexandrov, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness252 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact390, fact391, fact392, fact393, fact353, fact355, fact357, fact394, fact360, fact362, fact364, fact366, fact368, fact370, fact372, fact374, fact376, fact395, fact396, fact380, fact382, fact384, fact386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises252 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (1077121 : Nat).testBit i.val) :=
  Core.mk_realises 1077121 (dec_true fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact353) (dec_false fact355) (dec_false fact357) (dec_true fact394) (dec_true fact360) (dec_true fact362) (dec_true fact364) (dec_true fact366) (dec_false fact368) (dec_true fact370) (dec_true fact372) (dec_false fact374) (dec_false fact376) (dec_false fact395) (dec_false fact396) (dec_false fact380) (dec_true fact382) (dec_false fact384) (dec_false fact386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow252 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1077121 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact388, realises252⟩
-- 10000000000111100000100: sum(either-or, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness254 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises254 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  Core.mk_realises 1079297 (dec_true fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_true fact408) (dec_true fact409) (dec_true fact410) (dec_true fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_false fact418) (dec_false fact419)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow254 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact420, realises254⟩
-- 00001000000111100000100: sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness255 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact421, fact422, fact423, fact424, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact434, fact436, fact438, fact440, fact445, fact447, fact448, fact449, fact451, fact453, fact455, fact456⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises255 : Core.studyRow (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  Core.mk_realises 1079312 (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact434) (dec_true fact436) (dec_true fact438) (dec_true fact440) (dec_false fact445) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact451) (dec_true fact453) (dec_false fact455) (dec_false fact456)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow255 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact458, realises255⟩
-- 10001000000111100000100: sum(either-or, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness256 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises256 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  Core.mk_realises 1079313 (dec_true fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_true fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_true fact470) (dec_true fact471) (dec_true fact472) (dec_true fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_true fact479) (dec_false fact480) (dec_false fact481)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow256 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact482, realises256⟩
-- 11001000000111100000100: sum(double-arrow, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness257 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact487, fact488, fact489, fact490, fact492, fact493, fact494, fact500, fact502, fact505, fact506, fact513, fact514, fact515, fact519, fact520, fact525, fact526, fact528, fact529, fact530, fact531, fact532⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises257 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  Core.mk_realises 1079315 (dec_true fact487) (dec_true fact488) (dec_false fact489) (dec_false fact490) (dec_true fact492) (dec_false fact493) (dec_false fact494) (dec_false fact500) (dec_false fact502) (dec_false fact505) (dec_false fact506) (dec_true fact513) (dec_true fact514) (dec_true fact515) (dec_true fact519) (dec_false fact520) (dec_false fact525) (dec_false fact526) (dec_false fact528) (dec_false fact529) (dec_true fact530) (dec_false fact531) (dec_false fact532)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact534, realises257⟩
-- 00000000100111100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness258 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact544, fact549, fact551, fact553, fact556, fact559, fact562, fact565, fact569, fact572, fact573, fact574, fact577, fact580, fact583, fact584⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises258 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  Core.mk_realises 1079552 (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact544) (dec_true fact549) (dec_false fact551) (dec_false fact553) (dec_true fact556) (dec_true fact559) (dec_true fact562) (dec_true fact565) (dec_false fact569) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact577) (dec_true fact580) (dec_false fact583) (dec_false fact584)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact587, realises258⟩
-- 00000000111111100000100: sum(either-or, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  Core.mk_realises 1081088 (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_true fact597) (dec_true fact598) (dec_true fact599) (dec_true fact600) (dec_true fact601) (dec_true fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_true fact608) (dec_false fact609) (dec_false fact610)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact611, realises261⟩
-- 10000001111111100000100: sum(nat-upper-alexandrov, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness262 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact622, fact623, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises262 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  Core.mk_realises 1081217 (dec_true fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_true fact622) (dec_true fact623) (dec_true fact625) (dec_true fact626) (dec_true fact627) (dec_true fact628) (dec_true fact629) (dec_true fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_true fact636) (dec_false fact637) (dec_false fact638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact639, realises262⟩
-- 00000000100101010000100: sum(either-or, sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness284 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises284 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  Core.mk_realises 1091840 (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_true fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651) (dec_false fact652) (dec_true fact653) (dec_false fact654) (dec_true fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_true fact660) (dec_false fact661) (dec_false fact662)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow284 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact663, realises284⟩
-- 00000000101101010000100: sum(either-or, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness286 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises286 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  Core.mk_realises 1092864 (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_true fact672) (dec_false fact673) (dec_true fact674) (dec_true fact675) (dec_false fact676) (dec_true fact677) (dec_false fact678) (dec_true fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_false fact685) (dec_false fact686)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow286 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact687, realises286⟩
-- 00000000100111010000100: open-extension(sum(either-or, sum(real-scott, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness292 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact688, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises292 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  Core.mk_realises 1095936 (dec_false fact688) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_true fact697) (dec_false fact698) (dec_false fact699) (dec_true fact700) (dec_true fact701) (dec_true fact702) (dec_false fact703) (dec_true fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_true fact709) (dec_false fact710) (dec_false fact711)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow292 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, fact712, realises292⟩
-- 00000000101111010000100: open-extension(sum(either-or, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness294 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact713, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises294 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  Core.mk_realises 1096960 (dec_false fact713) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_true fact722) (dec_false fact723) (dec_true fact724) (dec_true fact725) (dec_true fact726) (dec_true fact727) (dec_false fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_true fact734) (dec_false fact735) (dec_false fact736)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow294 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact737, realises294⟩
-- 00001000000111110000100: sum(either-or, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness307 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises307 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  Core.mk_realises 1112080 (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_true fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_true fact749) (dec_true fact750) (dec_true fact751) (dec_true fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_true fact758) (dec_false fact759) (dec_false fact760)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow307 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact761, realises307⟩
-- 10001000000111110000100: sum(either-or, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness308 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises308 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  Core.mk_realises 1112081 (dec_true fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_true fact773) (dec_true fact774) (dec_true fact775) (dec_true fact776) (dec_true fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_true fact782) (dec_false fact783) (dec_false fact784)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow308 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact785, realises308⟩
-- 11001000000111110000100: sum(double-arrow, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness309 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) := ⟨fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises309 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  Core.mk_realises 1112083 (dec_true fact786) (dec_true fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_true fact797) (dec_true fact798) (dec_true fact799) (dec_true fact800) (dec_true fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_true fact808) (dec_false fact809) (dec_false fact810)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow309 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)), inferInstance, fact811, realises309⟩
-- 00000000100111110000100: sum(either-or, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness310 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises310 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  Core.mk_realises 1112320 (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_true fact824) (dec_true fact825) (dec_true fact826) (dec_true fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_true fact832) (dec_false fact833) (dec_false fact834)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow310 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact835, realises310⟩
-- 10000001011111110000100: sum(either-or, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness312 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises312 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  Core.mk_realises 1113729 (dec_true fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_true fact843) (dec_false fact844) (dec_true fact845) (dec_true fact846) (dec_true fact847) (dec_true fact848) (dec_true fact849) (dec_true fact850) (dec_true fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856) (dec_false fact857) (dec_false fact858)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow312 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact859, realises312⟩
-- 00000000111111110000100: sum(either-or, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness313 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises313 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  Core.mk_realises 1113856 (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_true fact868) (dec_true fact869) (dec_true fact870) (dec_true fact871) (dec_true fact872) (dec_true fact873) (dec_true fact874) (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880) (dec_false fact881) (dec_false fact882)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow313 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact883, realises313⟩
-- 10000001111111110000100: sum(either-or, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness314 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises314 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  Core.mk_realises 1113985 (dec_true fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891) (dec_true fact892) (dec_true fact893) (dec_true fact894) (dec_true fact895) (dec_true fact896) (dec_true fact897) (dec_true fact898) (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_true fact904) (dec_false fact905) (dec_false fact906)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow314 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact907, realises314⟩
-- 10001110000000000000110: product(erdos-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness329 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact908, fact910, fact911, fact912, fact913, fact915, fact914, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises329 : Core.studyRow ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  Core.mk_realises 3145841 (dec_true fact908) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_true fact915) (dec_true fact914) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_true fact929) (dec_true fact930) (dec_false fact931)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow329 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact932, realises329⟩
-- 11111110000000010000110: erdos-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness378 : (TopologyByExample.TDSpace TopologyByExample.ErdosSpace) ∧ (T1Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ErdosSpace) ∧ (T2Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ErdosSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(CompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ErdosSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace)) ∧ (¬(Finite TopologyByExample.ErdosSpace)) ∧ (¬(Countable TopologyByExample.ErdosSpace)) ∧ (FirstCountableTopology TopologyByExample.ErdosSpace) ∧ (SecondCountableTopology TopologyByExample.ErdosSpace) ∧ (¬(BaireSpace TopologyByExample.ErdosSpace)) := ⟨Shared01.fact187, Shared01.fact162, Shared01.fact166, Shared01.fact161, Shared01.fact183, Shared01.fact190, Shared01.fact180, Shared01.fact165, Shared01.fact188, Shared01.fact168, Shared01.fact177, Shared01.fact181, Shared01.fact179, Shared01.fact176, Shared01.fact167, Shared01.fact178, Shared01.fact186, Shared01.fact163, Shared01.fact184, Shared01.fact182, Shared01.fact185, Shared01.fact172, Shared01.fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises378 : Core.studyRow (TopologyByExample.ErdosSpace) = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  Core.mk_realises 3178623 (dec_true Shared01.fact187) (dec_true Shared01.fact162) (dec_true Shared01.fact166) (dec_true Shared01.fact161) (dec_true Shared01.fact183) (dec_true Shared01.fact190) (dec_true Shared01.fact180) (dec_false Shared01.fact165) (dec_false Shared01.fact188) (dec_false Shared01.fact168) (dec_false Shared01.fact177) (dec_false Shared01.fact181) (dec_false Shared01.fact179) (dec_false Shared01.fact176) (dec_false Shared01.fact167) (dec_true Shared01.fact178) (dec_false Shared01.fact186) (dec_false Shared01.fact163) (dec_false Shared01.fact184) (dec_false Shared01.fact182) (dec_true Shared01.fact185) (dec_true Shared01.fact172) (dec_false Shared01.fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow378 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosSpace), inferInstance, Shared01.fact189, realises378⟩
-- 10001110000010010000110: open-extension(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness385 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) := ⟨fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises385 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)) = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  Core.mk_realises 3182705 (dec_true fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_true fact938) (dec_true fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_true fact945) (dec_false fact946) (dec_false fact947) (dec_true fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_true fact953) (dec_true fact954) (dec_false fact955)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow385 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)), inferInstance, fact956, realises385⟩
-- 10000000000111100000001: sum(fort-two-to-c, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness566 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises566 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  Core.mk_realises 4225025 (dec_true fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_true fact968) (dec_true fact969) (dec_true fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_true fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow566 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact981, realises566⟩
-- 11001110000111100000001: product(fort-two-to-c, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness572 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact982, fact983, fact985, fact986, fact988, fact991, fact990, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises572 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  Core.mk_realises 4225139 (dec_true fact982) (dec_true fact983) (dec_false fact985) (dec_false fact986) (dec_true fact988) (dec_true fact991) (dec_true fact990) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_true fact996) (dec_true fact997) (dec_true fact998) (dec_true fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_true fact1007)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow572 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1008, realises572⟩
-- 00000000000111110000001: sum(either-or, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness647 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises647 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  Core.mk_realises 4257792 (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_true fact1020) (dec_true fact1021) (dec_true fact1022) (dec_true fact1023) (dec_true fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_true fact1031)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow647 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1032, realises647⟩
-- 00001110000111110000001: sum(either-or, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness652 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises652 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  Core.mk_realises 4257904 (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037) (dec_true fact1038) (dec_true fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044) (dec_true fact1045) (dec_true fact1046) (dec_true fact1047) (dec_true fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow652 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1056, realises652⟩
-- 11111110000111110100001: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness672 : (TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (LocallyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (PrespectralSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (BaireSpace TopologyByExample.FortTwoToC.Space) := ⟨fact4, fact3, fact39, fact2, fact987, fact1057, fact989, fact17, fact19, fact22, fact21, fact28, fact12, fact27, fact36, fact1058, fact40, fact35, fact15, fact48, fact50, fact14, fact979⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises672 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  Core.mk_realises 4388991 (dec_true fact4) (dec_true fact3) (dec_true fact39) (dec_true fact2) (dec_true fact987) (dec_true fact1057) (dec_true fact989) (dec_false fact17) (dec_false fact19) (dec_false fact22) (dec_false fact21) (dec_true fact28) (dec_true fact12) (dec_true fact27) (dec_true fact36) (dec_true fact1058) (dec_false fact40) (dec_true fact35) (dec_false fact15) (dec_false fact48) (dec_false fact50) (dec_false fact14) (dec_true fact979)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow672 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact54, realises672⟩
-- 00001100000000010001001: closed-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness707 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1059, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises707 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  Core.mk_realises 4751408 (dec_false fact1059) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_true fact1065) (dec_true fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_true fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_false fact1082) (dec_true fact1083)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow707 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1084, realises707⟩
-- 10001100000000010001001: closed-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness708 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact1085, fact1091, fact1093, fact1095, fact1096, fact1097, fact1094, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1110, fact1089, fact1111, fact1112, fact1108, fact1113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises708 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  Core.mk_realises 4751409 (dec_true fact1085) (dec_false fact1091) (dec_false fact1093) (dec_false fact1095) (dec_true fact1096) (dec_true fact1097) (dec_false fact1094) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_false fact1107) (dec_false fact1110) (dec_false fact1089) (dec_true fact1111) (dec_false fact1112) (dec_false fact1108) (dec_true fact1113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow708 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact1114, realises708⟩
-- 00001100000010010001001: closed-extension(open-extension(sum(nat-top-scott, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness720 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1115, fact1116, fact1118, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1142, fact1143, fact1144, fact1140, fact1145, fact1146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises720 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  Core.mk_realises 4755504 (dec_false fact1115) (dec_false fact1116) (dec_false fact1118) (dec_false fact1122) (dec_true fact1123) (dec_true fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134) (dec_false fact1135) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144) (dec_false fact1140) (dec_false fact1145) (dec_true fact1146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow720 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1147, realises720⟩
-- 10001100000010010001001: closed-extension(open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness721 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1148, fact1157, fact1159, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1181, fact1182, fact1149, fact1155, fact1183, fact1184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises721 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  Core.mk_realises 4755505 (dec_true fact1148) (dec_false fact1157) (dec_false fact1159) (dec_false fact1165) (dec_true fact1166) (dec_true fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_false fact1181) (dec_false fact1182) (dec_true fact1149) (dec_false fact1155) (dec_false fact1183) (dec_true fact1184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow721 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1185, realises721⟩
-- 00001000000101000000101: closed-extension(sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness758 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1186, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises758 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  Core.mk_realises 5253136 (dec_false fact1186) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_false fact1209) (dec_true fact1210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow758 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1211, realises758⟩
-- 11001110000101000000101: product(telophase, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness762 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) := ⟨fact1212, fact1213, fact1214, fact1215, fact242, fact1217, fact1216, fact1218, fact1219, fact1220, fact1221, fact250, fact254, fact256, fact258, fact260, fact262, fact1222, fact1223, fact266, fact268, fact270, fact1224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises762 : Core.studyRow ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  Core.mk_realises 5253235 (dec_true fact1212) (dec_true fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact242) (dec_true fact1217) (dec_true fact1216) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_true fact250) (dec_false fact254) (dec_true fact256) (dec_false fact258) (dec_false fact260) (dec_false fact262) (dec_false fact1222) (dec_false fact1223) (dec_false fact266) (dec_true fact268) (dec_false fact270) (dec_true fact1224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow762 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)), inferInstance, fact273, realises762⟩
-- 00001110000111000000101: sum(either-or, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness772 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises772 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  Core.mk_realises 5257328 (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_true fact1229) (dec_true fact1230) (dec_true fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236) (dec_true fact1237) (dec_true fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_true fact1245) (dec_false fact1246) (dec_true fact1247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow772 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1248, realises772⟩
-- 00001110111101100000101: sum(nat-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness792 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises792 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  Core.mk_realises 5271408 (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_true fact1253) (dec_true fact1254) (dec_true fact1255) (dec_false fact1256) (dec_true fact1257) (dec_true fact1258) (dec_true fact1259) (dec_true fact1260) (dec_false fact1261) (dec_true fact1262) (dec_true fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_false fact1270) (dec_true fact1271)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow792 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact1272, realises792⟩
-- 10001111111101100000101: product(poset-two-zeros, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness794 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) := ⟨Shared03.fact577, Shared03.fact579, Shared03.fact565, Shared03.fact580, Shared03.fact561, Shared03.fact581, Shared03.fact574, Shared03.fact534, Shared03.fact569, Shared03.fact536, Shared03.fact548, Shared03.fact556, Shared03.fact552, Shared03.fact566, Shared03.fact554, Shared03.fact549, Shared03.fact568, Shared03.fact582, Shared03.fact562, Shared03.fact558, Shared03.fact564, Shared03.fact572, Shared03.fact546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises794 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  Core.mk_realises 5271537 (dec_true Shared03.fact577) (dec_false Shared03.fact579) (dec_false Shared03.fact565) (dec_false Shared03.fact580) (dec_true Shared03.fact561) (dec_true Shared03.fact581) (dec_true Shared03.fact574) (dec_true Shared03.fact534) (dec_true Shared03.fact569) (dec_true Shared03.fact536) (dec_true Shared03.fact548) (dec_true Shared03.fact556) (dec_false Shared03.fact552) (dec_true Shared03.fact566) (dec_true Shared03.fact554) (dec_false Shared03.fact549) (dec_false Shared03.fact568) (dec_false Shared03.fact582) (dec_false Shared03.fact562) (dec_false Shared03.fact558) (dec_true Shared03.fact564) (dec_false Shared03.fact572) (dec_true Shared03.fact546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow794 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)), inferInstance, Shared03.fact578, realises794⟩
-- 00001000000111100000101: closed-extension(sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness797 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1273, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises797 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  Core.mk_realises 5273616 (dec_false fact1273) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_true fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_true fact1287) (dec_true fact1288) (dec_true fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_true fact1295) (dec_false fact1296) (dec_true fact1297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow797 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1298, realises797⟩
-- 10001000000111100000101: closed-extension(sum(either-or, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness798 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1299, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises798 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  Core.mk_realises 5273617 (dec_true fact1299) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_true fact1311) (dec_true fact1312) (dec_true fact1313) (dec_true fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_true fact1320) (dec_false fact1321) (dec_true fact1322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow798 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1323, realises798⟩
-- 00001110000111100000101: sum(either-or, product(cantor-two-origins, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness799 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises799 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  Core.mk_realises 5273712 (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328) (dec_true fact1329) (dec_true fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_true fact1335) (dec_true fact1336) (dec_true fact1337) (dec_true fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_true fact1344) (dec_false fact1345) (dec_true fact1346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow799 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1347, realises799⟩
-- 10001110000111100000101: product(either-or, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness800 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1348, fact1349, fact1350, fact1351, fact425, fact1353, fact1352, fact1354, fact1355, fact1356, fact1357, fact433, fact435, fact437, fact439, fact444, fact446, fact1358, fact1359, fact450, fact452, fact454, fact1360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises800 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  Core.mk_realises 5273713 (dec_true fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact425) (dec_true fact1353) (dec_true fact1352) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_true fact433) (dec_true fact435) (dec_true fact437) (dec_true fact439) (dec_false fact444) (dec_false fact446) (dec_false fact1358) (dec_false fact1359) (dec_false fact450) (dec_true fact452) (dec_false fact454) (dec_true fact1360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow800 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact457, realises800⟩
-- 11001110000111100000101: sum(double-arrow, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness801 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1361, fact1362, fact1363, fact1364, fact1365, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises801 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  Core.mk_realises 5273715 (dec_true fact1361) (dec_true fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_true fact1367) (dec_true fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_true fact1374) (dec_true fact1375) (dec_true fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_true fact1382) (dec_false fact1383) (dec_true fact1386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow801 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1387, realises801⟩
-- 00001110100111100000101: sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness803 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact535, fact1389, fact1391, fact1393, fact1394, fact1397, fact1398, fact543, fact548, fact550, fact552, fact555, fact558, fact561, fact564, fact568, fact571, fact1400, fact1402, fact576, fact579, fact582, fact1404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises803 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  Core.mk_realises 5273968 (dec_false fact535) (dec_false fact1389) (dec_false fact1391) (dec_false fact1393) (dec_true fact1394) (dec_true fact1397) (dec_true fact1398) (dec_false fact543) (dec_true fact548) (dec_false fact550) (dec_false fact552) (dec_true fact555) (dec_true fact558) (dec_true fact561) (dec_true fact564) (dec_false fact568) (dec_false fact571) (dec_false fact1400) (dec_false fact1402) (dec_false fact576) (dec_true fact579) (dec_false fact582) (dec_true fact1404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow803 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact586, realises803⟩
-- 00001110111111100000101: sum(either-or, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness807 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises807 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  Core.mk_realises 5275504 (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_true fact1409) (dec_true fact1410) (dec_true fact1411) (dec_false fact1412) (dec_true fact1413) (dec_true fact1414) (dec_true fact1415) (dec_true fact1416) (dec_true fact1417) (dec_true fact1418) (dec_true fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_true fact1425) (dec_false fact1426) (dec_true fact1427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow807 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1428, realises807⟩
-- 10001111111111100000101: product(either-or, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness809 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact612, fact1388, fact1390, fact1392, fact546, fact1396, fact1395, fact621, fact547, fact624, fact545, fact554, fact557, fact560, fact563, fact567, fact570, fact1399, fact1401, fact575, fact578, fact581, fact1403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises809 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  Core.mk_realises 5275633 (dec_true fact612) (dec_false fact1388) (dec_false fact1390) (dec_false fact1392) (dec_true fact546) (dec_true fact1396) (dec_true fact1395) (dec_true fact621) (dec_true fact547) (dec_true fact624) (dec_true fact545) (dec_true fact554) (dec_true fact557) (dec_true fact560) (dec_true fact563) (dec_false fact567) (dec_false fact570) (dec_false fact1399) (dec_false fact1401) (dec_false fact575) (dec_true fact578) (dec_false fact581) (dec_true fact1403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow809 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact585, realises809⟩
-- 00000000000111110000101: sum(either-or, product(closed-ray-omega-one, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness863 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises863 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  Core.mk_realises 5306368 (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_true fact1441) (dec_true fact1442) (dec_true fact1443) (dec_true fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_true fact1449) (dec_false fact1450) (dec_true fact1451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow863 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1452, realises863⟩
-- 00001000000111110000101: closed-extension(sum(either-or, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness865 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1453, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises865 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  Core.mk_realises 5306384 (dec_false fact1453) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_true fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_true fact1466) (dec_true fact1467) (dec_true fact1468) (dec_true fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_true fact1474) (dec_false fact1475) (dec_true fact1476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow865 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1477, realises865⟩
-- 10001000000111110000101: closed-extension(sum(either-or, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness866 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1478, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises866 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  Core.mk_realises 5306385 (dec_true fact1478) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_true fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_true fact1490) (dec_true fact1491) (dec_true fact1492) (dec_true fact1493) (dec_true fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_true fact1499) (dec_false fact1500) (dec_true fact1501)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow866 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1502, realises866⟩
-- 00000000100111110000101: sum(either-or, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness869 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises869 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  Core.mk_realises 5306624 (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_false fact1512) (dec_false fact1513) (dec_true fact1514) (dec_true fact1515) (dec_true fact1516) (dec_true fact1517) (dec_true fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_true fact1523) (dec_false fact1524) (dec_true fact1525)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow869 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1526, realises869⟩
-- 00001110100111110000101: sum(either-or, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness870 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises870 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  Core.mk_realises 5306736 (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1533) (dec_false fact1534) (dec_true fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_false fact1548) (dec_true fact1549)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow870 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1550, realises870⟩
-- 00000000011111110000101: sum(either-or, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness871 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises871 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  Core.mk_realises 5307904 (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_true fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_false fact1572) (dec_true fact1573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow871 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1574, realises871⟩
-- 10000001011111110000101: sum(either-or, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness872 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises872 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  Core.mk_realises 5308033 (dec_true fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_true fact1582) (dec_false fact1583) (dec_true fact1584) (dec_true fact1585) (dec_true fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595) (dec_false fact1596) (dec_true fact1597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow872 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1598, realises872⟩
-- 00001110111111110000101: sum(either-or, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness874 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises874 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  Core.mk_realises 5308272 (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_true fact1603) (dec_true fact1604) (dec_true fact1605) (dec_false fact1606) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609) (dec_true fact1610) (dec_true fact1611) (dec_true fact1612) (dec_true fact1613) (dec_true fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_false fact1620) (dec_true fact1621)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow874 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1622, realises874⟩
-- 10000001111111110000101: sum(either-or, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness875 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises875 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  Core.mk_realises 5308289 (dec_true fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_true fact1630) (dec_true fact1631) (dec_true fact1632) (dec_true fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_true fact1643) (dec_false fact1644) (dec_true fact1645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow875 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1646, realises875⟩
-- 10001111111111110000101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness876 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared00.fact142, Shared00.fact144, Shared00.fact124, Shared00.fact146, Shared00.fact112, Shared00.fact150, Shared00.fact136, fact620, Shared00.fact129, Shared00.fact86, Shared00.fact96, Shared00.fact109, Shared00.fact100, Shared00.fact125, Shared00.fact104, Shared00.fact97, Shared00.fact113, Shared00.fact157, Shared00.fact114, Shared00.fact111, Shared00.fact119, Shared00.fact131, Shared00.fact93⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises876 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  Core.mk_realises 5308401 (dec_true Shared00.fact142) (dec_false Shared00.fact144) (dec_false Shared00.fact124) (dec_false Shared00.fact146) (dec_true Shared00.fact112) (dec_true Shared00.fact150) (dec_true Shared00.fact136) (dec_true fact620) (dec_true Shared00.fact129) (dec_true Shared00.fact86) (dec_true Shared00.fact96) (dec_true Shared00.fact109) (dec_true Shared00.fact100) (dec_true Shared00.fact125) (dec_true Shared00.fact104) (dec_true Shared00.fact97) (dec_false Shared00.fact113) (dec_false Shared00.fact157) (dec_false Shared00.fact114) (dec_false Shared00.fact111) (dec_true Shared00.fact119) (dec_false Shared00.fact131) (dec_true Shared00.fact93)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow876 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, Shared00.fact143, realises876⟩
-- 11111110000111110100101: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness887 : (TopologyByExample.TDSpace TopologyByExample.DoubleArrow) ∧ (T1Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleArrow) ∧ (T2Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.DSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.SoberSpace TopologyByExample.DoubleArrow) ∧ (¬(AlexandrovDiscrete TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow) ∧ (CompactSpace TopologyByExample.DoubleArrow) ∧ (LocallyCompactSpace TopologyByExample.DoubleArrow) ∧ (PrespectralSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (¬(SecondCountableTopology TopologyByExample.DoubleArrow)) ∧ (BaireSpace TopologyByExample.DoubleArrow) := ⟨fact486, fact485, fact801, fact484, fact491, fact1366, fact521, fact499, fact501, fact504, fact503, fact512, fact508, fact511, fact518, fact802, fact524, fact517, fact527, fact523, fact522, fact496, fact1385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises887 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  Core.mk_realises 5437567 (dec_true fact486) (dec_true fact485) (dec_true fact801) (dec_true fact484) (dec_true fact491) (dec_true fact1366) (dec_true fact521) (dec_false fact499) (dec_false fact501) (dec_false fact504) (dec_false fact503) (dec_true fact512) (dec_true fact508) (dec_true fact511) (dec_true fact518) (dec_true fact802) (dec_false fact524) (dec_true fact517) (dec_false fact527) (dec_false fact523) (dec_true fact522) (dec_false fact496) (dec_true fact1385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow887 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, fact533, realises887⟩
-- 11111111111111111111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1116 : (TopologyByExample.TDSpace Bool) ∧ (T1Space Bool) ∧ (TopologyByExample.KCSpace Bool) ∧ (T2Space Bool) ∧ (TopologyByExample.DSpace Bool) ∧ (TopologyByExample.WellFilteredSpace Bool) ∧ (TopologyByExample.SoberSpace Bool) ∧ (AlexandrovDiscrete Bool) ∧ (TopologyByExample.ScottTopologySpace Bool) ∧ (TopologyByExample.BSpace Bool) ∧ (TopologyByExample.CSpace Bool) ∧ (TopologyByExample.CoreCompactSpace Bool) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (PrespectralSpace Bool) ∧ (TopologyByExample.CoherentSpace Bool) ∧ (TopologicalSpace.NoetherianSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (Finite Bool) ∧ (Countable Bool) ∧ (FirstCountableTopology Bool) ∧ (SecondCountableTopology Bool) ∧ (BaireSpace Bool) := ⟨Shared02.fact131, Shared02.fact22, Shared02.fact128, Shared02.fact21, fact1647, Shared02.fact132, Shared02.fact130, Shared02.fact120, Shared02.fact129, Shared02.fact121, Shared02.fact123, Shared02.fact127, Shared02.fact34, Shared02.fact126, Shared02.fact125, fact1648, Shared02.fact124, Shared02.fact36, Shared02.fact33, fact1649, Shared02.fact49, Shared02.fact48, Shared02.fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1116 : Core.studyRow (Bool) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared02.fact131) (dec_true Shared02.fact22) (dec_true Shared02.fact128) (dec_true Shared02.fact21) (dec_true fact1647) (dec_true Shared02.fact132) (dec_true Shared02.fact130) (dec_true Shared02.fact120) (dec_true Shared02.fact129) (dec_true Shared02.fact121) (dec_true Shared02.fact123) (dec_true Shared02.fact127) (dec_true Shared02.fact34) (dec_true Shared02.fact126) (dec_true Shared02.fact125) (dec_true fact1648) (dec_true Shared02.fact124) (dec_true Shared02.fact36) (dec_true Shared02.fact33) (dec_true fact1649) (dec_true Shared02.fact49) (dec_true Shared02.fact48) (dec_true Shared02.fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared02.fact52, realises1116⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
