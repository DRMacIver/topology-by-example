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
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp26 := (TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp27 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp31 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp33 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp34 := ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp35 := (TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp36 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp37 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp38 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp39 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp40 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp41 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp42 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp43 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp44 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp45 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp46 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp47 := (TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp48 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp49 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp50 := TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp52 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp53 := (OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))
private noncomputable abbrev sp54 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp55 := (TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp56 := (TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp57 := (TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp58 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp60 := (TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp61 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev sp62 := (TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp63 := (TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp64 := OnePoint (TopologyByExample.ErdosSpace)
private theorem fact0 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
private theorem fact1 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4 : TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5 : TopologyByExample.TDSpace (sp35) :=
  propLogic89 _ _ _ fact4 Shared02.fact488 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(T1Space (sp35)) :=
  propLogic90 _ _ _ Shared02.fact490 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic90 _ _ _ Shared02.fact481 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(T2Space (sp35)) :=
  propLogic90 _ _ _ Shared02.fact492 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic90 _ _ _ Shared02.fact476 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic90 _ _ _ Shared02.fact493 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic90 _ _ _ Shared02.fact487 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact13 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
private theorem fact14 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact15 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact16 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic67 _ _ _ fact12 fact15 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact17 : ¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space) :=
  propLogic17 _ _ _ fact3 fact16 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact18 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic91 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space) :=
  propLogic10 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact20 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic91 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic10 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact22 : ¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact23 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic91 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic91 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact26 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic14 _ _ _ fact2 fact25 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact27 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic14 _ _ _ fact26 fact25 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact28 : TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact29 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic89 _ _ _ fact28 Shared02.fact473 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : CompactSpace (sp35) :=
  propLogic89 _ _ _ fact12 Shared02.fact471 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : LocallyCompactSpace (sp35) :=
  propLogic89 _ _ _ fact27 Shared02.fact482 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact33 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
private theorem fact35 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic107 _ _ _ _ fact33 fact2 fact34 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact36 : PrespectralSpace TopologyByExample.FortTwoToC.Space :=
  propLogic15 _ _ _ fact35 fact27 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact37 : PrespectralSpace (sp35) :=
  propLogic89 _ _ _ fact36 Shared02.fact472 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic90 _ _ _ Shared02.fact470 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic21 _ _ _ fact39 fact15 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic91 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic90 _ _ _ Shared02.fact494 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : ¬(Finite (sp35)) :=
  propLogic91 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact45 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact46 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic108 _ _ _ _ fact12 fact2 fact13 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
private theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic109 _ _ _ _ fact2 fact45 fact46 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact48 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact49 : ¬(Countable (sp35)) :=
  propLogic91 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic110 _ _ _ _ fact12 fact3 fact46 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact51 : ¬(FirstCountableTopology (sp35)) :=
  propLogic91 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(SecondCountableTopology (sp35)) :=
  propLogic91 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : ¬(BaireSpace (sp35)) :=
  propLogic90 _ _ _ Shared02.fact468 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact55 : T0Space (sp35) :=
  propLogic89 _ _ _ fact54 Shared02.fact489 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : TopologyByExample.TDSpace (sp57) :=
  propLogic68 _ _ _ Shared03.fact173 Shared01.fact282 («conditional_rule.sum-t-d» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact57 : T1Space (sp57) :=
  propLogic68 _ _ _ Shared03.fact148 Shared01.fact276 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact58 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic58 _ _ _ Shared01.fact279 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact59 : ¬(T2Space (sp57)) :=
  propLogic58 _ _ _ Shared01.fact284 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact60 : TopologyByExample.DSpace (sp57) :=
  propLogic68 _ _ _ Shared03.fact169 Shared01.fact277 («conditional_rule.sum-d-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact61 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic68 _ _ _ Shared03.fact176 Shared01.fact285 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact62 : TopologyByExample.SoberSpace (sp57) :=
  propLogic68 _ _ _ Shared03.fact166 Shared01.fact281 («conditional_rule.sum-sober» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact63 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic60 _ _ _ Shared03.fact151 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic60 _ _ _ Shared03.fact174 («conditional_rule.sum-scott» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact65 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic60 _ _ _ Shared03.fact154 («conditional_rule.sum-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact66 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic60 _ _ _ Shared03.fact163 («conditional_rule.sum-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact67 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic60 _ _ _ Shared03.fact167 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact68 : ¬(CompactSpace (sp57)) :=
  propLogic60 _ _ _ Shared03.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact69 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic60 _ _ _ Shared03.fact162 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact70 : ¬(PrespectralSpace (sp57)) :=
  propLogic60 _ _ _ Shared03.fact153 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic68 _ _ _ Shared03.fact164 Shared01.fact272 («conditional_rule.sum-coherent» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact72 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic60 _ _ _ Shared03.fact172 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic60 _ _ _ Shared03.fact149 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact74 : ¬(Finite (sp57)) :=
  propLogic60 _ _ _ Shared03.fact170 («conditional_rule.sum-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact75 : ¬(Countable (sp57)) :=
  propLogic60 _ _ _ Shared03.fact168 («conditional_rule.sum-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact76 : ¬(FirstCountableTopology (sp57)) :=
  propLogic58 _ _ _ Shared01.fact278 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact77 : ¬(SecondCountableTopology (sp57)) :=
  propLogic58 _ _ _ Shared01.fact280 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact78 : ¬(BaireSpace (sp57)) :=
  propLogic60 _ _ _ Shared03.fact157 («conditional_rule.sum-baire» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact79 : T0Space (sp57) :=
  propLogic68 _ _ _ Shared03.fact175 Shared01.fact283 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact80 : T1Space (sp64) :=
  propLogic34 _ _ Shared03.fact148 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact81 : TopologyByExample.TDSpace (sp64) :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp64)))
private theorem fact82 : TopologyByExample.TDSpace (sp53) :=
  propLogic68 _ _ _ Shared01.fact282 fact81 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact83 : T1Space (sp53) :=
  propLogic68 _ _ _ Shared01.fact276 fact80 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact84 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic60 _ _ _ Shared01.fact279 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact85 : ¬(T2Space (sp64)) :=
  propLogic38 _ _ _ Shared03.fact161 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact86 : ¬(T2Space (sp53)) :=
  propLogic58 _ _ _ fact85 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact87 : TopologyByExample.DSpace (sp64) :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp64)))
private theorem fact88 : TopologyByExample.DSpace (sp53) :=
  propLogic68 _ _ _ Shared01.fact277 fact87 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact89 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic39 _ _ _ _ _ _ _ _ _ _ Shared03.fact147 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact90 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic68 _ _ _ Shared01.fact285 fact89 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact91 : TopologyByExample.SoberSpace (sp64) :=
  propLogic33 _ _ _ _ _ _ _ _ _ _ Shared03.fact147 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact92 : TopologyByExample.SoberSpace (sp53) :=
  propLogic68 _ _ _ Shared01.fact281 fact91 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact93 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact94 : TotallyDisconnectedSpace TopologyByExample.ErdosSpace :=
  propLogic3 _ _ fact93 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact95 : ¬(LocallyConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic88 _ _ _ fact94 Shared03.fact150 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
private theorem fact96 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact97 : ¬(LocallyPathConnectedSpace (sp64)) :=
  propLogic37 _ _ fact96 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact98 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp64)))
private theorem fact99 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic58 _ _ _ fact98 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact100 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic10 _ _ _ fact81 fact98 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp64)))
private theorem fact101 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic58 _ _ _ fact100 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact102 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic31 _ _ _ _ _ _ _ _ _ _ Shared03.fact162 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact103 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp64)))
private theorem fact104 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp64)))
private theorem fact105 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic58 _ _ _ fact104 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact106 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic58 _ _ _ fact103 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact107 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic9 _ _ _ fact91 fact102 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp64)))
private theorem fact108 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic58 _ _ _ fact107 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact109 : CompactSpace (sp64) :=
  propLogic30 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact110 : CompactSpace (sp53) :=
  propLogic68 _ _ _ Shared01.fact273 fact109 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact111 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic58 _ _ _ fact102 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact112 : ¬(PrespectralSpace (sp64)) :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp64)))
private theorem fact113 : ¬(PrespectralSpace (sp53)) :=
  propLogic58 _ _ _ fact112 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact114 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic29 _ _ _ _ _ _ _ _ _ _ Shared03.fact147 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact115 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic68 _ _ _ Shared01.fact272 fact114 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact116 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic37 _ _ Shared03.fact172 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ErdosSpace)))
private theorem fact117 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic58 _ _ _ fact116 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic37 _ _ Shared03.fact149 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact119 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic58 _ _ _ fact118 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact120 : ¬(Finite (sp64)) :=
  propLogic35 _ _ Shared03.fact170 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact121 : ¬(Finite (sp53)) :=
  propLogic58 _ _ _ fact120 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact122 : ¬(Countable (sp64)) :=
  propLogic35 _ _ Shared03.fact168 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact123 : ¬(Countable (sp53)) :=
  propLogic58 _ _ _ fact122 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact124 : TopologyByExample.KCSpace (sp64) :=
  propLogic36 _ _ _ _ _ _ _ _ _ _ Shared03.fact147 Shared03.fact171 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact125 : TopologyByExample.UniqueSequentialLimitsSpace (sp64) :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp64)))
private theorem fact126 : ¬(FirstCountableTopology (sp64)) :=
  propLogic17 _ _ _ fact125 fact85 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp64)))
private theorem fact127 : ¬(FirstCountableTopology (sp53)) :=
  propLogic58 _ _ _ fact126 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact128 : ¬(SecondCountableTopology (sp64)) :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp64)))
private theorem fact129 : ¬(SecondCountableTopology (sp53)) :=
  propLogic58 _ _ _ fact128 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact130 : ¬(BaireSpace (sp64)) :=
  propLogic28 _ _ _ _ _ _ _ _ _ _ Shared03.fact157 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact131 : ¬(BaireSpace (sp53)) :=
  propLogic58 _ _ _ fact130 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact132 : T0Space (sp64) :=
  propLogic34 _ _ Shared03.fact175 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact133 : T0Space (sp53) :=
  propLogic68 _ _ _ Shared01.fact283 fact132 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact134 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic90 _ _ _ Shared01.fact668 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact135 : ¬(T1Space (sp23)) :=
  propLogic91 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact136 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic91 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact137 : ¬(T2Space (sp23)) :=
  propLogic91 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact138 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic90 _ _ _ Shared01.fact654 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact139 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic90 _ _ _ Shared01.fact674 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact140 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic90 _ _ _ Shared01.fact667 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact141 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic90 _ _ _ Shared01.fact636 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact142 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic90 _ _ _ Shared01.fact662 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact143 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic90 _ _ _ Shared01.fact637 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact144 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic90 _ _ _ Shared01.fact640 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact145 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic89 _ _ _ Shared03.fact99 Shared01.fact651 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact146 : CompactSpace (sp23) :=
  propLogic89 _ _ _ Shared03.fact90 Shared01.fact645 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact147 : LocallyCompactSpace (sp23) :=
  propLogic89 _ _ _ Shared03.fact117 Shared01.fact660 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact148 : PrespectralSpace (sp23) :=
  propLogic89 _ _ _ Shared03.fact94 Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact149 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic89 _ _ _ Shared03.fact87 Shared01.fact643 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact150 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic91 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact151 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic91 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact152 : ¬(Finite (sp23)) :=
  propLogic91 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact153 : ¬(Countable (sp23)) :=
  propLogic91 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact154 : ¬(FirstCountableTopology (sp23)) :=
  propLogic90 _ _ _ Shared01.fact657 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact155 : ¬(SecondCountableTopology (sp23)) :=
  propLogic91 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact156 : ¬(BaireSpace (sp23)) :=
  propLogic90 _ _ _ Shared01.fact639 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact157 : T0Space (sp23) :=
  propLogic89 _ _ _ Shared03.fact135 Shared01.fact669 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact158 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic90 _ _ _ Shared01.fact531 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact159 : ¬(T1Space (sp32)) :=
  propLogic91 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact160 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic91 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact161 : ¬(T2Space (sp32)) :=
  propLogic91 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact162 : TopologyByExample.DSpace (sp32) :=
  propLogic89 _ _ _ Shared03.fact102 Shared01.fact522 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact163 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic90 _ _ _ Shared01.fact536 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact164 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic90 _ _ _ Shared01.fact530 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact165 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic90 _ _ _ Shared01.fact510 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact166 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic90 _ _ _ Shared01.fact527 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact167 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic90 _ _ _ Shared01.fact511 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact168 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic90 _ _ _ Shared01.fact513 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact169 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic89 _ _ _ Shared03.fact99 Shared01.fact518 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact170 : CompactSpace (sp32) :=
  propLogic89 _ _ _ Shared03.fact90 Shared01.fact516 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact171 : LocallyCompactSpace (sp32) :=
  propLogic89 _ _ _ Shared03.fact117 Shared01.fact526 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact172 : PrespectralSpace (sp32) :=
  propLogic89 _ _ _ Shared03.fact94 Shared01.fact517 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact173 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic89 _ _ _ Shared03.fact87 Shared01.fact515 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact174 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic91 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact175 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic91 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact176 : ¬(Finite (sp32)) :=
  propLogic91 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact177 : ¬(Countable (sp32)) :=
  propLogic91 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact178 : ¬(FirstCountableTopology (sp32)) :=
  propLogic90 _ _ _ Shared01.fact524 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact179 : ¬(SecondCountableTopology (sp32)) :=
  propLogic91 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact180 : ¬(BaireSpace (sp32)) :=
  propLogic90 _ _ _ Shared01.fact512 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact181 : T0Space (sp32) :=
  propLogic89 _ _ _ Shared03.fact135 Shared01.fact532 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact182 : TopologyByExample.TDSpace (sp37) :=
  propLogic68 _ _ _ Shared03.fact134 Shared02.fact413 («conditional_rule.sum-t-d» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact183 : ¬(T1Space (sp37)) :=
  propLogic60 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact184 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic58 _ _ _ Shared02.fact408 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact185 : ¬(T2Space (sp37)) :=
  propLogic58 _ _ _ Shared02.fact424 («conditional_rule.sum-t2» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact186 : TopologyByExample.DSpace (sp37) :=
  propLogic68 _ _ _ Shared03.fact102 Shared02.fact401 («conditional_rule.sum-d-space» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact187 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic58 _ _ _ Shared02.fact407 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact188 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic58 _ _ _ Shared02.fact411 («conditional_rule.sum-sober» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact189 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic58 _ _ _ Shared03.fact379 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact190 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic58 _ _ _ Shared01.fact18 («conditional_rule.sum-scott» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact191 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic58 _ _ _ Shared03.fact384 («conditional_rule.sum-b-space» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact192 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic58 _ _ _ Shared03.fact383 («conditional_rule.sum-c-space» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact193 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic68 _ _ _ Shared03.fact99 Shared03.fact401 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact194 : CompactSpace (sp37) :=
  propLogic68 _ _ _ Shared03.fact90 Shared03.fact393 («conditional_rule.sum-compact» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact195 : LocallyCompactSpace (sp37) :=
  propLogic68 _ _ _ Shared03.fact117 Shared03.fact400 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact196 : PrespectralSpace (sp37) :=
  propLogic68 _ _ _ Shared03.fact94 Shared03.fact396 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact197 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic68 _ _ _ Shared03.fact87 Shared01.fact6 («conditional_rule.sum-coherent» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact198 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic60 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact199 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic58 _ _ _ Shared02.fact428 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact200 : ¬(Finite (sp37)) :=
  propLogic58 _ _ _ Shared01.fact14 («conditional_rule.sum-finite» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact201 : ¬(Countable (sp37)) :=
  propLogic60 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact202 : ¬(FirstCountableTopology (sp37)) :=
  propLogic58 _ _ _ Shared03.fact378 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact203 : ¬(SecondCountableTopology (sp37)) :=
  propLogic58 _ _ _ Shared03.fact411 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact204 : ¬(BaireSpace (sp37)) :=
  propLogic58 _ _ _ Shared03.fact386 («conditional_rule.sum-baire» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact205 : T0Space (sp37) :=
  propLogic68 _ _ _ Shared03.fact135 Shared03.fact416 («conditional_rule.sum-t0» (X := (sp58)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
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
private theorem fact213 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
private theorem fact214 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact213 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact215 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact216 : ¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact217 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic10 _ _ _ fact208 fact216 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact218 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition219 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := by
  have h427 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  exact h427
private theorem fact220 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h428 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := condition219
  propLogic0 _ _ fact218 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact221 : ¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic88 _ _ _ fact211 fact220 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact222 : ¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact223 : ¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact224 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic9 _ _ _ fact212 fact221 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact225 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact226 : CompletelyRegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact225 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact227 : RegularSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact226 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact228 : ¬(CountablyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic88 _ _ _ fact227 fact220 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact229 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact230 : ¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact231 : TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact209 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact232 : Cardinal.mk TopologyByExample.FiniteSupportOrdinalPower.Space = Cardinal.aleph 1 := TopologyByExample.FiniteSupportOrdinalPower.cardinality
private theorem fact233 : ¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic73 _ _ fact232 (fun h1 ↦ «conditional_rule.cardinality-aleph-one-implies-uncountable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)) (h1 := h1))
private theorem fact234 : ¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact233 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact235 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic21 _ _ _ fact209 fact234 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact236 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
private theorem fact237 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact236 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact238 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact237 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact239 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact207 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact240 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic58 _ _ _ Shared02.fact540 («conditional_rule.sum-t-d» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact241 : ¬(T1Space (sp34)) :=
  propLogic58 _ _ _ Shared02.fact543 («conditional_rule.sum-t1» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact242 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic58 _ _ _ Shared02.fact535 («conditional_rule.sum-kc-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact243 : ¬(T2Space (sp34)) :=
  propLogic58 _ _ _ Shared02.fact545 («conditional_rule.sum-t2» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact244 : TopologyByExample.DSpace (sp62) :=
  propLogic14 _ _ _ Shared03.fact916 Shared03.fact1026 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact245 : TopologyByExample.DSpace (sp34) :=
  propLogic68 _ _ _ fact244 Shared02.fact531 («conditional_rule.sum-d-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact246 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic58 _ _ _ Shared02.fact546 («conditional_rule.sum-well-filtered» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact247 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic58 _ _ _ Shared02.fact539 («conditional_rule.sum-sober» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact248 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic58 _ _ _ Shared02.fact520 («conditional_rule.sum-alexandrov» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact249 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic58 _ _ _ Shared02.fact537 («conditional_rule.sum-scott» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact250 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic58 _ _ _ Shared02.fact521 («conditional_rule.sum-b-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact251 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic58 _ _ _ Shared02.fact523 («conditional_rule.sum-c-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact252 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic14 _ _ _ Shared03.fact914 Shared03.fact1002 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact253 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic68 _ _ _ fact252 Shared02.fact529 («conditional_rule.sum-core-compact» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition254 : Nonempty TopologyByExample.Telophase := by
  have h489 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition255 : Nonempty (WithDiscreteTopology ℝ) := by
  have h492 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h492
  have h493 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h492
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h493
  have h491 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h492
    let h_infinite := h493
    exact (inferInstance))
  exact h491
private theorem fact256 : ¬(CompactSpace (sp62)) :=
  have _h490 : Nonempty TopologyByExample.Telophase := condition254
  have _h494 : Nonempty (WithDiscreteTopology ℝ) := condition255
  propLogic50 _ _ _ Shared03.fact996 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact257 : ¬(CompactSpace (sp34)) :=
  propLogic60 _ _ _ fact256 («conditional_rule.sum-compact» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact258 : LocallyCompactSpace (sp62) :=
  propLogic14 _ _ _ Shared03.fact913 Shared03.fact1001 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact259 : LocallyCompactSpace (sp34) :=
  propLogic68 _ _ _ fact258 Shared02.fact536 («conditional_rule.sum-locally-compact» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact260 : ¬(PrespectralSpace (sp62)) :=
  have _h503 : Nonempty TopologyByExample.Telophase := condition254
  have _h504 : Nonempty (WithDiscreteTopology ℝ) := condition255
  propLogic46 _ _ _ Shared03.fact895 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact261 : ¬(PrespectralSpace (sp34)) :=
  propLogic60 _ _ _ fact260 («conditional_rule.sum-compact-open-basis» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact262 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h509 : Nonempty TopologyByExample.Telophase := condition254
  have _h510 : Nonempty (WithDiscreteTopology ℝ) := condition255
  propLogic62 _ _ _ _ _ Shared03.fact908 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact263 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic60 _ _ _ fact262 («conditional_rule.sum-coherent» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact264 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h515 : Nonempty TopologyByExample.Telophase := condition254
  have _h516 : Nonempty (WithDiscreteTopology ℝ) := condition255
  propLogic50 _ _ _ Shared03.fact1017 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact265 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic60 _ _ _ fact264 («conditional_rule.sum-noetherian» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact266 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic58 _ _ _ Shared02.fact549 («conditional_rule.sum-zero-dimensional» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact267 : ¬(Finite (sp34)) :=
  propLogic58 _ _ _ Shared02.fact532 («conditional_rule.sum-finite» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact268 : ¬(Countable (sp62)) :=
  have _h525 : Nonempty TopologyByExample.Telophase := condition254
  have _h526 : Nonempty (WithDiscreteTopology ℝ) := condition255
  propLogic50 _ _ _ Shared03.fact1007 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact269 : ¬(Countable (sp34)) :=
  propLogic60 _ _ _ fact268 («conditional_rule.sum-countable» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact270 : FirstCountableTopology (sp62) :=
  propLogic14 _ _ _ Shared03.fact919 Shared02.fact788 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact271 : FirstCountableTopology (sp34) :=
  propLogic68 _ _ _ fact270 Shared02.fact533 («conditional_rule.sum-first-countable» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact272 : ¬(SecondCountableTopology (sp62)) :=
  have _h535 : Nonempty TopologyByExample.Telophase := condition254
  propLogic37 _ _ Shared03.fact1031 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact273 : ¬(SecondCountableTopology (sp34)) :=
  propLogic60 _ _ _ fact272 («conditional_rule.sum-second-countable» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact274 : ¬(BaireSpace (sp34)) :=
  propLogic58 _ _ _ Shared02.fact522 («conditional_rule.sum-baire» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact275 : T0Space (sp62) :=
  propLogic14 _ _ _ Shared03.fact933 Shared03.fact1037 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact276 : T0Space (sp34) :=
  propLogic68 _ _ _ fact275 Shared02.fact541 («conditional_rule.sum-t0» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact277 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic91 _ _ _ Shared03.fact884 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact278 : ¬(T1Space (sp48)) :=
  propLogic90 _ _ _ Shared00.fact604 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact279 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic90 _ _ _ Shared00.fact589 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact280 : ¬(T2Space (sp48)) :=
  propLogic90 _ _ _ Shared00.fact606 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact281 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic91 _ _ _ Shared03.fact869 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact282 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic91 _ _ _ Shared03.fact881 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact283 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic91 _ _ _ Shared03.fact882 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact284 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic91 _ _ _ Shared01.fact727 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact285 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic89 _ _ _ Shared01.fact742 Shared00.fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact286 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic91 _ _ _ Shared01.fact729 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact287 : TopologyByExample.CSpace (sp48) :=
  propLogic89 _ _ _ Shared03.fact864 Shared00.fact570 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact288 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic89 _ _ _ Shared03.fact866 Shared00.fact578 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact289 : ¬(CompactSpace (sp48)) :=
  propLogic90 _ _ _ Shared00.fact574 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact290 : LocallyCompactSpace (sp48) :=
  propLogic89 _ _ _ Shared03.fact865 Shared00.fact590 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact291 : ¬(PrespectralSpace (sp48)) :=
  propLogic91 _ _ _ Shared03.fact862 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact292 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic90 _ _ _ Shared00.fact571 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact293 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic90 _ _ _ Shared00.fact592 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact294 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic90 _ _ _ Shared00.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact295 : ¬(Finite (sp48)) :=
  propLogic90 _ _ _ Shared00.fact584 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact296 : ¬(Countable (sp48)) :=
  propLogic90 _ _ _ Shared00.fact580 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact297 : FirstCountableTopology (sp48) :=
  propLogic89 _ _ _ Shared03.fact873 Shared00.fact587 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact298 : ¬(SecondCountableTopology (sp48)) :=
  propLogic90 _ _ _ Shared00.fact596 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact299 : ¬(BaireSpace (sp48)) :=
  propLogic91 _ _ _ Shared03.fact856 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact300 : T0Space (sp48) :=
  propLogic89 _ _ _ Shared03.fact880 Shared00.fact603 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact301 : TopologyByExample.TDSpace (sp27) :=
  propLogic68 _ _ _ Shared03.fact134 Shared00.fact747 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact302 : ¬(T1Space (sp27)) :=
  propLogic60 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact303 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic60 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact304 : ¬(T2Space (sp27)) :=
  propLogic60 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact305 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic58 _ _ _ Shared00.fact732 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact306 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic58 _ _ _ Shared00.fact753 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact307 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic58 _ _ _ Shared00.fact745 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact308 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic58 _ _ _ Shared00.fact712 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact309 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic58 _ _ _ Shared00.fact741 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact310 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic58 _ _ _ Shared00.fact713 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact311 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic58 _ _ _ Shared00.fact717 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact312 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic68 _ _ _ Shared03.fact99 Shared00.fact729 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact313 : CompactSpace (sp27) :=
  propLogic68 _ _ _ Shared03.fact90 Shared00.fact722 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact314 : LocallyCompactSpace (sp27) :=
  propLogic68 _ _ _ Shared03.fact117 Shared00.fact740 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact315 : ¬(PrespectralSpace (sp27)) :=
  propLogic58 _ _ _ Shared00.fact723 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact316 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic58 _ _ _ Shared00.fact718 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact317 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic60 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact318 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic60 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact319 : ¬(Finite (sp27)) :=
  propLogic60 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact320 : ¬(Countable (sp27)) :=
  propLogic60 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact321 : FirstCountableTopology (sp27) :=
  propLogic68 _ _ _ Shared03.fact109 Shared00.fact736 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact322 : ¬(SecondCountableTopology (sp27)) :=
  propLogic60 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact323 : ¬(BaireSpace (sp27)) :=
  propLogic58 _ _ _ Shared00.fact715 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact324 : T0Space (sp27) :=
  propLogic68 _ _ _ Shared03.fact135 Shared00.fact748 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact325 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic40 _ _ fact277 («conditional_rule.open-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition326 : Nonempty TopologyByExample.RealScottSpace := by
  have h644 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h644
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition327 : Nonempty (sp48) := by
  have h645 : Nonempty TopologyByExample.RealScottSpace := condition326
  let : Nonempty TopologyByExample.RealScottSpace := h645
  have h643 : Nonempty (sp48) := inferInstance
  exact h643
private theorem fact328 : ¬(T1Space (sp29)) :=
  have _h646 : Nonempty (sp48) := condition327
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp48)))
private theorem fact329 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h649 : Nonempty (sp48) := condition327
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp48)))
private theorem fact330 : ¬(T2Space (sp29)) :=
  have _h652 : Nonempty (sp48) := condition327
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp48)))
private theorem fact331 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic40 _ _ fact281 («conditional_rule.open-extension-d-space» (X := (sp48)))
private theorem fact332 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic40 _ _ fact282 («conditional_rule.open-extension-well-filtered» (X := (sp48)))
private theorem fact333 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic40 _ _ fact283 («conditional_rule.open-extension-sober» (X := (sp48)))
private theorem fact334 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic40 _ _ fact284 («conditional_rule.open-extension-alexandrov» (X := (sp48)))
private theorem fact335 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic12 _ _ fact285 («conditional_rule.open-extension-scott» (X := (sp48)))
private theorem fact336 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic40 _ _ fact286 («conditional_rule.open-extension-b-space» (X := (sp48)))
private theorem fact337 : TopologyByExample.CSpace (sp29) :=
  propLogic12 _ _ fact287 («conditional_rule.open-extension-c-space» (X := (sp48)))
private theorem fact338 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic12 _ _ fact288 («conditional_rule.open-extension-core-compact» (X := (sp48)))
private theorem fact339 : CompactSpace (sp29) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp48)))
private theorem fact340 : LocallyCompactSpace (sp29) :=
  propLogic12 _ _ fact290 («conditional_rule.open-extension-locally-compact» (X := (sp48)))
private theorem fact341 : ¬(PrespectralSpace (sp29)) :=
  propLogic40 _ _ fact291 («conditional_rule.open-extension-compact-open-basis» (X := (sp48)))
private theorem fact342 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic40 _ _ fact292 («conditional_rule.open-extension-coherent» (X := (sp48)))
private theorem fact343 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic40 _ _ fact293 («conditional_rule.open-extension-noetherian» (X := (sp48)))
private theorem fact344 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h681 : Nonempty (sp48) := condition327
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact345 : ¬(Finite (sp29)) :=
  propLogic40 _ _ fact295 («conditional_rule.open-extension-finite» (X := (sp48)))
private theorem fact346 : ¬(Countable (sp29)) :=
  propLogic40 _ _ fact296 («conditional_rule.open-extension-countable» (X := (sp48)))
private theorem fact347 : FirstCountableTopology (sp29) :=
  propLogic12 _ _ fact297 («conditional_rule.open-extension-first-countable» (X := (sp48)))
private theorem fact348 : ¬(SecondCountableTopology (sp29)) :=
  propLogic40 _ _ fact298 («conditional_rule.open-extension-second-countable» (X := (sp48)))
private theorem fact349 : ¬(BaireSpace (sp29)) :=
  propLogic40 _ _ fact299 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact350 : T0Space (sp29) :=
  propLogic12 _ _ fact300 («conditional_rule.open-extension-t0» (X := (sp48)))
private theorem fact351 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic60 _ _ _ Shared03.fact413 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact352 : ¬(T1Space (sp22)) :=
  propLogic60 _ _ _ Shared03.fact935 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact353 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic60 _ _ _ Shared03.fact924 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact354 : ¬(T2Space (sp22)) :=
  propLogic60 _ _ _ Shared03.fact937 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact355 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic60 _ _ _ Shared03.fact630 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact356 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic58 _ _ _ fact355 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact357 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic60 _ _ _ Shared03.fact976 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact358 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic58 _ _ _ fact357 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact359 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic60 _ _ _ Shared03.fact977 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact360 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic58 _ _ _ fact359 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact361 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic60 _ _ _ Shared03.fact892 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact362 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic68 _ _ _ Shared03.fact1076 Shared00.fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact363 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic68 _ _ _ Shared01.fact851 fact362 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact364 : TopologyByExample.BSpace (sp49) :=
  propLogic68 _ _ _ Shared03.fact1163 Shared00.fact557 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact365 : TopologyByExample.BSpace (sp22) :=
  propLogic68 _ _ _ Shared03.fact397 fact364 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact366 : TopologyByExample.CSpace (sp49) :=
  propLogic68 _ _ _ Shared03.fact1167 Shared00.fact570 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact367 : TopologyByExample.CSpace (sp22) :=
  propLogic68 _ _ _ Shared03.fact402 fact366 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact368 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic68 _ _ _ Shared03.fact626 Shared00.fact578 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact369 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic68 _ _ _ Shared03.fact404 fact368 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact370 : ¬(CompactSpace (sp49)) :=
  propLogic58 _ _ _ Shared00.fact574 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact371 : ¬(CompactSpace (sp22)) :=
  propLogic58 _ _ _ fact370 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact372 : LocallyCompactSpace (sp49) :=
  propLogic68 _ _ _ Shared03.fact625 Shared00.fact590 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact373 : LocallyCompactSpace (sp22) :=
  propLogic68 _ _ _ Shared03.fact403 fact372 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact374 : PrespectralSpace (sp49) :=
  propLogic68 _ _ _ Shared03.fact620 Shared00.fact576 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact375 : PrespectralSpace (sp22) :=
  propLogic68 _ _ _ Shared03.fact398 fact374 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact376 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic58 _ _ _ Shared00.fact571 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact377 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic58 _ _ _ fact376 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact378 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic58 _ _ _ Shared00.fact592 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact379 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic58 _ _ _ fact378 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic60 _ _ _ Shared02.fact690 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact381 : ¬(Finite (sp22)) :=
  propLogic60 _ _ _ Shared03.fact923 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact382 : ¬(Countable (sp49)) :=
  propLogic58 _ _ _ Shared00.fact580 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact383 : ¬(Countable (sp22)) :=
  propLogic58 _ _ _ fact382 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact384 : FirstCountableTopology (sp49) :=
  propLogic68 _ _ _ Shared03.fact634 Shared00.fact587 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact385 : FirstCountableTopology (sp22) :=
  propLogic68 _ _ _ Shared03.fact921 fact384 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact386 : ¬(SecondCountableTopology (sp49)) :=
  propLogic58 _ _ _ Shared00.fact596 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact387 : ¬(SecondCountableTopology (sp22)) :=
  propLogic58 _ _ _ fact386 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact388 : ¬(BaireSpace (sp49)) :=
  propLogic60 _ _ _ Shared03.fact950 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact389 : ¬(BaireSpace (sp22)) :=
  propLogic58 _ _ _ fact388 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact390 : T0Space (sp49) :=
  propLogic68 _ _ _ Shared03.fact643 Shared00.fact603 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact391 : T0Space (sp22) :=
  propLogic68 _ _ _ Shared03.fact417 fact390 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact392 : TopologyByExample.TDSpace (sp49) :=
  propLogic68 _ _ _ Shared03.fact644 Shared00.fact602 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact393 : ¬(T1Space (sp49)) :=
  propLogic60 _ _ _ Shared03.fact982 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact394 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic60 _ _ _ Shared03.fact970 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact395 : ¬(T2Space (sp49)) :=
  propLogic60 _ _ _ Shared03.fact984 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact396 : AlexandrovDiscrete (sp49) :=
  propLogic68 _ _ _ Shared03.fact624 Shared00.fact555 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact397 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic60 _ _ _ Shared03.fact988 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact398 : ¬(Finite (sp49)) :=
  propLogic60 _ _ _ Shared03.fact969 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp60)))
private theorem fact399 : TopologyByExample.TDSpace (sp19) :=
  propLogic89 _ _ _ Shared03.fact134 Shared02.fact488 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact400 : ¬(T1Space (sp19)) :=
  propLogic91 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact401 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic91 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact402 : ¬(T2Space (sp19)) :=
  propLogic91 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact403 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic90 _ _ _ Shared02.fact476 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact404 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic90 _ _ _ Shared02.fact493 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact405 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic90 _ _ _ Shared02.fact487 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact406 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic90 _ _ _ Shared02.fact466 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic90 _ _ _ Shared02.fact485 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact408 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic90 _ _ _ Shared02.fact467 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact409 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic90 _ _ _ Shared02.fact469 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact410 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic89 _ _ _ Shared03.fact99 Shared02.fact473 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact411 : CompactSpace (sp19) :=
  propLogic89 _ _ _ Shared03.fact90 Shared02.fact471 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact412 : LocallyCompactSpace (sp19) :=
  propLogic89 _ _ _ Shared03.fact117 Shared02.fact482 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact413 : PrespectralSpace (sp19) :=
  propLogic89 _ _ _ Shared03.fact94 Shared02.fact472 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic90 _ _ _ Shared02.fact470 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic91 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact416 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic91 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact417 : ¬(Finite (sp19)) :=
  propLogic91 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact418 : ¬(Countable (sp19)) :=
  propLogic91 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact419 : FirstCountableTopology (sp19) :=
  propLogic89 _ _ _ Shared03.fact109 Shared02.fact479 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact420 : ¬(SecondCountableTopology (sp19)) :=
  propLogic91 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact421 : ¬(BaireSpace (sp19)) :=
  propLogic90 _ _ _ Shared02.fact468 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact422 : T0Space (sp19) :=
  propLogic89 _ _ _ Shared03.fact135 Shared02.fact489 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact423 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic58 _ _ _ Shared02.fact540 («conditional_rule.sum-t-d» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact424 : ¬(T1Space (sp4)) :=
  propLogic58 _ _ _ Shared02.fact543 («conditional_rule.sum-t1» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact425 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic58 _ _ _ Shared02.fact535 («conditional_rule.sum-kc-space» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact426 : ¬(T2Space (sp4)) :=
  propLogic58 _ _ _ Shared02.fact545 («conditional_rule.sum-t2» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact427 : TopologyByExample.DSpace (sp40) :=
  propLogic15 _ _ _ Shared03.fact102 Shared03.fact768 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact428 : TopologyByExample.DSpace (sp4) :=
  propLogic68 _ _ _ fact427 Shared02.fact531 («conditional_rule.sum-d-space» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact429 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic58 _ _ _ Shared02.fact546 («conditional_rule.sum-well-filtered» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact430 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic58 _ _ _ Shared02.fact539 («conditional_rule.sum-sober» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact431 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic58 _ _ _ Shared02.fact520 («conditional_rule.sum-alexandrov» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact432 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic58 _ _ _ Shared02.fact537 («conditional_rule.sum-scott» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact433 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic58 _ _ _ Shared02.fact521 («conditional_rule.sum-b-space» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact434 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic58 _ _ _ Shared02.fact523 («conditional_rule.sum-c-space» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact435 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic15 _ _ _ Shared03.fact99 Shared03.fact447 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact436 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic68 _ _ _ fact435 Shared02.fact529 («conditional_rule.sum-core-compact» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact437 : CompactSpace (sp40) :=
  propLogic15 _ _ _ Shared03.fact90 Shared03.fact439 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact438 : CompactSpace (sp4) :=
  propLogic68 _ _ _ fact437 Shared02.fact527 («conditional_rule.sum-compact» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact439 : LocallyCompactSpace (sp40) :=
  propLogic15 _ _ _ Shared03.fact117 Shared03.fact431 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact440 : LocallyCompactSpace (sp4) :=
  propLogic68 _ _ _ fact439 Shared02.fact536 («conditional_rule.sum-locally-compact» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact441 : PrespectralSpace (sp40) :=
  propLogic15 _ _ _ Shared03.fact94 Shared03.fact430 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact442 : PrespectralSpace (sp4) :=
  propLogic68 _ _ _ fact441 Shared02.fact528 («conditional_rule.sum-compact-open-basis» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition443 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h882 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h882
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition444 : Nonempty (sp58) := by
  have h883 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition443
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h883
  have h881 : Nonempty (sp58) := inferInstance
  exact h881
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition445 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h885 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h885
private theorem fact446 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  have _h884 : Nonempty (sp58) := condition444
  have _h886 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic80 _ _ _ _ _ Shared03.fact436 («conditional_rule.product-coherent-transfers» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact447 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic60 _ _ _ fact446 («conditional_rule.sum-coherent» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact448 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  have _h891 : Nonempty (sp58) := condition444
  have _h892 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact462 («conditional_rule.product-noetherian» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact449 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic60 _ _ _ fact448 («conditional_rule.sum-noetherian» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact450 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic58 _ _ _ Shared02.fact549 («conditional_rule.sum-zero-dimensional» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact451 : ¬(Finite (sp4)) :=
  propLogic58 _ _ _ Shared02.fact532 («conditional_rule.sum-finite» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact452 : ¬(Countable (sp40)) :=
  have _h901 : Nonempty (sp58) := condition444
  have _h902 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact449 («conditional_rule.product-countable» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact453 : ¬(Countable (sp4)) :=
  propLogic60 _ _ _ fact452 («conditional_rule.sum-countable» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact454 : FirstCountableTopology (sp40) :=
  propLogic15 _ _ _ Shared03.fact109 Shared03.fact457 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact455 : FirstCountableTopology (sp4) :=
  propLogic68 _ _ _ fact454 Shared02.fact533 («conditional_rule.sum-first-countable» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact456 : ¬(SecondCountableTopology (sp40)) :=
  have _h911 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic37 _ _ Shared03.fact123 («conditional_rule.product-second-countable-first-factor» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact457 : ¬(SecondCountableTopology (sp4)) :=
  propLogic60 _ _ _ fact456 («conditional_rule.sum-second-countable» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact458 : ¬(BaireSpace (sp4)) :=
  propLogic58 _ _ _ Shared02.fact522 («conditional_rule.sum-baire» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact459 : T0Space (sp40) :=
  propLogic15 _ _ _ Shared03.fact135 Shared03.fact476 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact460 : T0Space (sp4) :=
  propLogic68 _ _ _ fact459 Shared02.fact541 («conditional_rule.sum-t0» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact461 : TopologyByExample.TDSpace (sp28) :=
  propLogic89 _ _ _ Shared03.fact134 Shared01.fact338 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact462 : ¬(T1Space (sp28)) :=
  propLogic91 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact463 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic91 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact464 : ¬(T2Space (sp28)) :=
  propLogic91 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact465 : TopologyByExample.DSpace (sp28) :=
  propLogic89 _ _ _ Shared03.fact102 Shared01.fact322 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact466 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic90 _ _ _ Shared01.fact344 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact467 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic90 _ _ _ Shared01.fact336 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact468 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic90 _ _ _ Shared01.fact310 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact469 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic90 _ _ _ Shared01.fact332 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact470 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic90 _ _ _ Shared01.fact312 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact471 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic90 _ _ _ Shared01.fact316 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact472 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic89 _ _ _ Shared03.fact99 Shared00.fact436 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact473 : CompactSpace (sp28) :=
  propLogic89 _ _ _ Shared03.fact90 Shared00.fact427 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact474 : LocallyCompactSpace (sp28) :=
  propLogic89 _ _ _ Shared03.fact117 Shared00.fact451 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact475 : PrespectralSpace (sp28) :=
  propLogic89 _ _ _ Shared03.fact94 Shared00.fact431 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact476 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic90 _ _ _ Shared01.fact318 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact477 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic91 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact478 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic91 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact479 : ¬(Finite (sp28)) :=
  propLogic91 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact480 : ¬(Countable (sp28)) :=
  propLogic91 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact481 : FirstCountableTopology (sp28) :=
  propLogic89 _ _ _ Shared03.fact109 Shared01.fact326 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact482 : ¬(SecondCountableTopology (sp28)) :=
  propLogic91 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact483 : ¬(BaireSpace (sp28)) :=
  propLogic90 _ _ _ Shared01.fact314 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact484 : T0Space (sp28) :=
  propLogic89 _ _ _ Shared03.fact135 Shared01.fact340 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact485 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
private theorem fact486 : T2Space TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact485 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact487 : T1Space TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact486 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
private theorem fact488 : TopologyByExample.TDSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact487 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.DoubleArrow)))
private theorem fact489 : TopologyByExample.TDSpace (sp47) :=
  propLogic89 _ _ _ fact488 Shared01.fact338 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact490 : T1Space (sp47) :=
  propLogic89 _ _ _ fact487 Shared00.fact466 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact491 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic90 _ _ _ Shared00.fact450 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact492 : ¬(T2Space (sp47)) :=
  propLogic90 _ _ _ Shared00.fact468 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact493 : TopologyByExample.DSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact487 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact494 : TopologyByExample.DSpace (sp47) :=
  propLogic89 _ _ _ fact493 Shared01.fact322 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact495 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic90 _ _ _ Shared01.fact344 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact496 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic90 _ _ _ Shared01.fact336 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact497 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
private theorem fact498 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
private theorem fact499 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic17 _ _ _ fact497 fact498 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact500 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic0 _ _ fact499 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact501 : ¬(AlexandrovDiscrete TopologyByExample.DoubleArrow) :=
  propLogic17 _ _ _ fact487 fact500 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
private theorem fact502 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic91 _ _ _ fact501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact503 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow) :=
  propLogic10 _ _ _ fact488 fact501 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact504 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic91 _ _ _ fact503 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact505 : ¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow) :=
  propLogic10 _ _ _ fact488 fact501 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact506 : ¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow) :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact507 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic91 _ _ _ fact506 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact508 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic91 _ _ _ fact505 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact509 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact510 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1016 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h1015 : CompactSpace TopologyByExample.DoubleArrow := propLogic3 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact509 h1016
    exact h1015
private theorem fact511 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact510 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact512 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic14 _ _ _ fact486 fact511 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem fact513 : LocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic14 _ _ _ fact512 fact511 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact514 : TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact513 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact515 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic89 _ _ _ fact514 Shared00.fact436 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact516 : CompactSpace (sp47) :=
  propLogic89 _ _ _ fact510 Shared00.fact427 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact517 : LocallyCompactSpace (sp47) :=
  propLogic89 _ _ _ fact513 Shared00.fact451 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact518 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact485 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact519 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic72 _ _ _ _ fact486 fact518 fact511 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
private theorem fact520 : PrespectralSpace TopologyByExample.DoubleArrow :=
  propLogic15 _ _ _ fact519 fact513 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.DoubleArrow)))
private theorem fact521 : PrespectralSpace (sp47) :=
  propLogic89 _ _ _ fact520 Shared00.fact431 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact522 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic90 _ _ _ Shared01.fact318 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact523 : TopologyByExample.SoberSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact486 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.DoubleArrow)))
private theorem fact524 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
private theorem fact525 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
private theorem fact526 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow) :=
  propLogic75 _ _ _ _ fact523 fact524 fact525 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact527 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic91 _ _ _ fact526 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact528 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic90 _ _ _ Shared00.fact470 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact529 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic0 _ _ fact498 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact530 : ¬(Finite (sp47)) :=
  propLogic91 _ _ _ fact529 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact531 : ¬(Countable (sp47)) :=
  propLogic91 _ _ _ fact525 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact532 : FirstCountableTopology (sp47) :=
  propLogic89 _ _ _ fact524 Shared01.fact326 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact533 : ¬(SecondCountableTopology (sp47)) :=
  propLogic91 _ _ _ fact498 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact534 : ¬(BaireSpace (sp47)) :=
  propLogic90 _ _ _ Shared01.fact314 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact535 : T0Space TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact487 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
private theorem fact536 : T0Space (sp47) :=
  propLogic89 _ _ _ fact535 Shared01.fact340 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact537 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic91 _ _ _ Shared03.fact561 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact538 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic58 _ _ _ fact537 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact539 : ¬(T1Space (sp1)) :=
  propLogic60 _ _ _ Shared03.fact982 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact540 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic60 _ _ _ Shared03.fact970 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact541 : ¬(T2Space (sp1)) :=
  propLogic60 _ _ _ Shared03.fact984 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact542 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic60 _ _ _ Shared03.fact630 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact543 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic60 _ _ _ Shared03.fact976 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact544 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic60 _ _ _ Shared03.fact977 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact545 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic91 _ _ _ Shared03.fact562 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact546 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic58 _ _ _ fact545 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact547 : TopologyByExample.CSpace (sp38) :=
  propLogic15 _ _ _ Shared03.fact86 Shared03.fact490 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact548 : TopologyByExample.DSpace (sp38) :=
  propLogic15 _ _ _ Shared03.fact102 Shared03.fact491 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact549 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic23 _ _ _ fact547 fact548 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp38)))
private theorem fact550 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic89 _ _ _ Shared03.fact1208 fact549 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact551 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic68 _ _ _ Shared03.fact1076 fact550 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact552 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic91 _ _ _ Shared03.fact566 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact553 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic58 _ _ _ fact552 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact554 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic91 _ _ _ Shared03.fact565 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact555 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic58 _ _ _ fact554 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact556 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic15 _ _ _ Shared03.fact99 Shared03.fact504 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact557 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic89 _ _ _ Shared03.fact580 fact556 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact558 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic68 _ _ _ Shared03.fact626 fact557 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact559 : CompactSpace (sp38) :=
  propLogic15 _ _ _ Shared03.fact90 Shared03.fact500 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact560 : CompactSpace (sp9) :=
  propLogic89 _ _ _ Shared03.fact577 fact559 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact561 : CompactSpace (sp1) :=
  propLogic68 _ _ _ Shared03.fact617 fact560 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact562 : LocallyCompactSpace (sp38) :=
  propLogic15 _ _ _ Shared03.fact117 Shared03.fact489 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact563 : LocallyCompactSpace (sp9) :=
  propLogic89 _ _ _ Shared03.fact570 fact562 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact564 : LocallyCompactSpace (sp1) :=
  propLogic68 _ _ _ Shared03.fact625 fact563 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact565 : PrespectralSpace (sp38) :=
  propLogic15 _ _ _ Shared03.fact94 Shared03.fact502 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact566 : PrespectralSpace (sp9) :=
  propLogic89 _ _ _ Shared03.fact569 fact565 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact567 : PrespectralSpace (sp1) :=
  propLogic68 _ _ _ Shared03.fact620 fact566 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition568 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1126 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1126
private theorem fact569 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  have _h1125 : Nonempty (sp58) := condition444
  have _h1127 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic80 _ _ _ _ _ Shared03.fact498 («conditional_rule.product-coherent-transfers» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact570 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic90 _ _ _ fact569 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact571 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic58 _ _ _ fact570 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact572 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  have _h1134 : Nonempty (sp58) := condition444
  have _h1135 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic60 _ _ _ Shared03.fact103 («conditional_rule.product-noetherian» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact573 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic90 _ _ _ fact572 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact574 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic58 _ _ _ fact573 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact575 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic60 _ _ _ Shared03.fact988 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact576 : ¬(Finite (sp1)) :=
  propLogic60 _ _ _ Shared03.fact969 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact577 : ¬(Countable (sp38)) :=
  have _h1146 : Nonempty (sp58) := condition444
  have _h1147 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic60 _ _ _ Shared03.fact101 («conditional_rule.product-countable» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact578 : ¬(Countable (sp9)) :=
  propLogic90 _ _ _ fact577 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact579 : ¬(Countable (sp1)) :=
  propLogic58 _ _ _ fact578 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact580 : FirstCountableTopology (sp38) :=
  propLogic15 _ _ _ Shared03.fact109 Shared03.fact512 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact581 : FirstCountableTopology (sp9) :=
  propLogic89 _ _ _ Shared03.fact584 fact580 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact582 : FirstCountableTopology (sp1) :=
  propLogic68 _ _ _ Shared03.fact634 fact581 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact583 : ¬(SecondCountableTopology (sp38)) :=
  have _h1160 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic37 _ _ Shared03.fact123 («conditional_rule.product-second-countable-first-factor» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact584 : ¬(SecondCountableTopology (sp9)) :=
  propLogic90 _ _ _ fact583 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact585 : ¬(SecondCountableTopology (sp1)) :=
  propLogic58 _ _ _ fact584 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact586 : ¬(BaireSpace (sp1)) :=
  propLogic60 _ _ _ Shared03.fact950 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact587 : T0Space (sp38) :=
  propLogic15 _ _ _ Shared03.fact135 Shared03.fact522 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact588 : T0Space (sp9) :=
  propLogic89 _ _ _ Shared03.fact560 fact587 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact589 : T0Space (sp1) :=
  propLogic68 _ _ _ Shared03.fact643 fact588 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact590 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic90 _ _ _ Shared00.fact1055 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact591 : ¬(T1Space (sp3)) :=
  propLogic91 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact592 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic91 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact593 : ¬(T2Space (sp3)) :=
  propLogic91 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact594 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic90 _ _ _ Shared00.fact1039 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact595 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic90 _ _ _ Shared00.fact1060 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact596 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic90 _ _ _ Shared00.fact1053 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact597 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic90 _ _ _ Shared00.fact1019 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact598 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic89 _ _ _ Shared03.fact121 Shared00.fact1048 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact599 : TopologyByExample.BSpace (sp3) :=
  propLogic89 _ _ _ Shared03.fact76 Shared00.fact1022 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact600 : TopologyByExample.CSpace (sp3) :=
  propLogic89 _ _ _ Shared03.fact86 Shared00.fact1026 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact601 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic89 _ _ _ Shared03.fact99 Shared00.fact1035 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact602 : CompactSpace (sp3) :=
  propLogic89 _ _ _ Shared03.fact90 Shared00.fact1030 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact603 : LocallyCompactSpace (sp3) :=
  propLogic89 _ _ _ Shared03.fact117 Shared00.fact1044 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact604 : PrespectralSpace (sp3) :=
  propLogic89 _ _ _ Shared03.fact94 Shared00.fact1033 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact605 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic90 _ _ _ Shared00.fact1028 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact606 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic91 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact607 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic91 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact608 : ¬(Finite (sp3)) :=
  propLogic91 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact609 : ¬(Countable (sp3)) :=
  propLogic91 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact610 : FirstCountableTopology (sp3) :=
  propLogic89 _ _ _ Shared03.fact109 Shared00.fact1041 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact611 : ¬(SecondCountableTopology (sp3)) :=
  propLogic91 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact612 : ¬(BaireSpace (sp3)) :=
  propLogic90 _ _ _ Shared00.fact1023 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact613 : T0Space (sp3) :=
  propLogic89 _ _ _ Shared03.fact135 Shared00.fact1057 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact614 : TopologyByExample.TDSpace (sp38) :=
  propLogic15 _ _ _ Shared03.fact134 Shared03.fact523 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact615 : TopologyByExample.TDSpace (sp15) :=
  propLogic68 _ _ _ Shared03.fact644 fact614 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact616 : ¬(T1Space (sp15)) :=
  propLogic60 _ _ _ Shared03.fact982 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact617 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic60 _ _ _ Shared03.fact970 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact618 : ¬(T2Space (sp15)) :=
  propLogic60 _ _ _ Shared03.fact984 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact619 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic60 _ _ _ Shared03.fact630 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact620 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic60 _ _ _ Shared03.fact976 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact621 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic60 _ _ _ Shared03.fact977 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact622 : AlexandrovDiscrete (sp58) :=
  propLogic84 _ _ _ Shared03.fact71 Shared03.fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact623 : AlexandrovDiscrete (sp38) :=
  propLogic15 _ _ _ fact622 Shared03.fact484 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact624 : AlexandrovDiscrete (sp15) :=
  propLogic68 _ _ _ Shared03.fact624 fact623 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact625 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic68 _ _ _ Shared03.fact1076 fact549 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact626 : TopologyByExample.BSpace (sp38) :=
  propLogic15 _ _ _ Shared03.fact76 Shared03.fact487 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact627 : TopologyByExample.BSpace (sp15) :=
  propLogic68 _ _ _ Shared03.fact1163 fact626 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact628 : TopologyByExample.CSpace (sp15) :=
  propLogic68 _ _ _ Shared03.fact1167 fact547 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact629 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic68 _ _ _ Shared03.fact626 fact556 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact630 : CompactSpace (sp15) :=
  propLogic68 _ _ _ Shared03.fact617 fact559 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact631 : LocallyCompactSpace (sp15) :=
  propLogic68 _ _ _ Shared03.fact625 fact562 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact632 : PrespectralSpace (sp15) :=
  propLogic68 _ _ _ Shared03.fact620 fact565 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact633 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic58 _ _ _ fact569 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact634 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic58 _ _ _ fact572 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact635 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic60 _ _ _ Shared03.fact988 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact636 : ¬(Finite (sp15)) :=
  propLogic60 _ _ _ Shared03.fact969 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact637 : ¬(Countable (sp15)) :=
  propLogic58 _ _ _ fact577 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact638 : FirstCountableTopology (sp15) :=
  propLogic68 _ _ _ Shared03.fact634 fact580 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact639 : ¬(SecondCountableTopology (sp15)) :=
  propLogic58 _ _ _ fact583 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact640 : ¬(BaireSpace (sp15)) :=
  propLogic60 _ _ _ Shared03.fact950 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact641 : T0Space (sp15) :=
  propLogic68 _ _ _ Shared03.fact643 fact587 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact642 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic58 _ _ _ Shared01.fact963 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact643 : ¬(T1Space (sp17)) :=
  propLogic60 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact644 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic60 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact645 : ¬(T2Space (sp17)) :=
  propLogic60 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact646 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic58 _ _ _ Shared01.fact955 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact647 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic58 _ _ _ Shared01.fact966 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact648 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic58 _ _ _ Shared01.fact962 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact649 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic58 _ _ _ Shared01.fact941 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact650 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic68 _ _ _ Shared03.fact121 Shared01.fact961 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact651 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic58 _ _ _ Shared01.fact942 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact652 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic58 _ _ _ Shared01.fact945 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact653 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic68 _ _ _ Shared03.fact99 Shared01.fact954 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact654 : ¬(CompactSpace (sp17)) :=
  propLogic58 _ _ _ Shared01.fact949 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact655 : LocallyCompactSpace (sp17) :=
  propLogic68 _ _ _ Shared03.fact117 Shared01.fact959 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact656 : ¬(PrespectralSpace (sp17)) :=
  propLogic58 _ _ _ Shared01.fact950 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact657 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic68 _ _ _ Shared03.fact87 Shared01.fact948 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact658 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic60 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact659 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic60 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact660 : ¬(Finite (sp17)) :=
  propLogic60 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact661 : ¬(Countable (sp17)) :=
  propLogic60 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact662 : FirstCountableTopology (sp17) :=
  propLogic68 _ _ _ Shared03.fact109 Shared01.fact958 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact663 : ¬(SecondCountableTopology (sp17)) :=
  propLogic60 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact664 : ¬(BaireSpace (sp17)) :=
  propLogic58 _ _ _ Shared01.fact943 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact665 : T0Space (sp17) :=
  propLogic68 _ _ _ Shared03.fact135 Shared01.fact965 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact666 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic50 _ _ _ Shared03.fact884 («conditional_rule.sum-t-d» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact667 : ¬(T1Space (sp43)) :=
  propLogic46 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact668 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic46 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact669 : ¬(T2Space (sp43)) :=
  propLogic46 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact670 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic50 _ _ _ Shared03.fact869 («conditional_rule.sum-d-space» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact671 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic50 _ _ _ Shared03.fact881 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact672 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic50 _ _ _ Shared03.fact882 («conditional_rule.sum-sober» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact673 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic50 _ _ _ Shared01.fact727 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact674 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic66 _ _ _ Shared03.fact121 Shared01.fact742 («conditional_rule.sum-scott» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact675 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic50 _ _ _ Shared01.fact729 («conditional_rule.sum-b-space» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact676 : TopologyByExample.CSpace (sp43) :=
  propLogic66 _ _ _ Shared03.fact86 Shared03.fact864 («conditional_rule.sum-c-space» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact677 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic66 _ _ _ Shared03.fact99 Shared03.fact866 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact678 : ¬(CompactSpace (sp43)) :=
  propLogic50 _ _ _ Shared03.fact860 («conditional_rule.sum-compact» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact679 : LocallyCompactSpace (sp43) :=
  propLogic66 _ _ _ Shared03.fact117 Shared03.fact865 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact680 : ¬(PrespectralSpace (sp43)) :=
  propLogic50 _ _ _ Shared03.fact862 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact681 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic66 _ _ _ Shared03.fact87 Shared01.fact732 («conditional_rule.sum-coherent» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact682 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic46 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact683 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic46 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact684 : ¬(Finite (sp43)) :=
  propLogic46 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact685 : ¬(Countable (sp43)) :=
  propLogic46 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact686 : FirstCountableTopology (sp43) :=
  propLogic66 _ _ _ Shared03.fact109 Shared03.fact873 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact687 : ¬(SecondCountableTopology (sp43)) :=
  propLogic46 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact688 : ¬(BaireSpace (sp43)) :=
  propLogic50 _ _ _ Shared03.fact856 («conditional_rule.sum-baire» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact689 : T0Space (sp43) :=
  propLogic66 _ _ _ Shared03.fact135 Shared03.fact880 («conditional_rule.sum-t0» (X := (sp58)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact690 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic40 _ _ fact642 («conditional_rule.open-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition691 : Nonempty (sp17) := by
  have h1376 : Nonempty (sp58) := condition444
  let : Nonempty (sp58) := h1376
  have h1375 : Nonempty (sp17) := inferInstance
  exact h1375
private theorem fact692 : ¬(T1Space (sp2)) :=
  have _h1377 : Nonempty (sp17) := condition691
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp17)))
private theorem fact693 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h1380 : Nonempty (sp17) := condition691
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp17)))
private theorem fact694 : ¬(T2Space (sp2)) :=
  have _h1383 : Nonempty (sp17) := condition691
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp17)))
private theorem fact695 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic40 _ _ fact646 («conditional_rule.open-extension-d-space» (X := (sp17)))
private theorem fact696 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic40 _ _ fact647 («conditional_rule.open-extension-well-filtered» (X := (sp17)))
private theorem fact697 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic40 _ _ fact648 («conditional_rule.open-extension-sober» (X := (sp17)))
private theorem fact698 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic40 _ _ fact649 («conditional_rule.open-extension-alexandrov» (X := (sp17)))
private theorem fact699 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic12 _ _ fact650 («conditional_rule.open-extension-scott» (X := (sp17)))
private theorem fact700 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic40 _ _ fact651 («conditional_rule.open-extension-b-space» (X := (sp17)))
private theorem fact701 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic40 _ _ fact652 («conditional_rule.open-extension-c-space» (X := (sp17)))
private theorem fact702 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic12 _ _ fact653 («conditional_rule.open-extension-core-compact» (X := (sp17)))
private theorem fact703 : CompactSpace (sp2) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp17)))
private theorem fact704 : LocallyCompactSpace (sp2) :=
  propLogic12 _ _ fact655 («conditional_rule.open-extension-locally-compact» (X := (sp17)))
private theorem fact705 : ¬(PrespectralSpace (sp2)) :=
  propLogic40 _ _ fact656 («conditional_rule.open-extension-compact-open-basis» (X := (sp17)))
private theorem fact706 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic12 _ _ fact657 («conditional_rule.open-extension-coherent» (X := (sp17)))
private theorem fact707 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic40 _ _ fact658 («conditional_rule.open-extension-noetherian» (X := (sp17)))
private theorem fact708 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h1412 : Nonempty (sp17) := condition691
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact709 : ¬(Finite (sp2)) :=
  propLogic40 _ _ fact660 («conditional_rule.open-extension-finite» (X := (sp17)))
private theorem fact710 : ¬(Countable (sp2)) :=
  propLogic40 _ _ fact661 («conditional_rule.open-extension-countable» (X := (sp17)))
private theorem fact711 : FirstCountableTopology (sp2) :=
  propLogic12 _ _ fact662 («conditional_rule.open-extension-first-countable» (X := (sp17)))
private theorem fact712 : ¬(SecondCountableTopology (sp2)) :=
  propLogic40 _ _ fact663 («conditional_rule.open-extension-second-countable» (X := (sp17)))
private theorem fact713 : ¬(BaireSpace (sp2)) :=
  propLogic40 _ _ fact664 («conditional_rule.open-extension-baire» (X := (sp17)))
private theorem fact714 : T0Space (sp2) :=
  propLogic12 _ _ fact665 («conditional_rule.open-extension-t0» (X := (sp17)))
private theorem fact715 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic40 _ _ fact666 («conditional_rule.open-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition716 : Nonempty (sp43) := by
  have h1430 : Nonempty (sp58) := condition444
  let : Nonempty (sp58) := h1430
  have h1429 : Nonempty (sp43) := inferInstance
  exact h1429
private theorem fact717 : ¬(T1Space (sp25)) :=
  have _h1431 : Nonempty (sp43) := condition716
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact718 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h1434 : Nonempty (sp43) := condition716
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact719 : ¬(T2Space (sp25)) :=
  have _h1437 : Nonempty (sp43) := condition716
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact720 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic40 _ _ fact670 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact721 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic40 _ _ fact671 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact722 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic40 _ _ fact672 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact723 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic40 _ _ fact673 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact724 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic12 _ _ fact674 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact725 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic40 _ _ fact675 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact726 : TopologyByExample.CSpace (sp25) :=
  propLogic12 _ _ fact676 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact727 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic12 _ _ fact677 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact728 : CompactSpace (sp25) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact729 : LocallyCompactSpace (sp25) :=
  propLogic12 _ _ fact679 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact730 : ¬(PrespectralSpace (sp25)) :=
  propLogic40 _ _ fact680 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact731 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic12 _ _ fact681 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact732 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic40 _ _ fact682 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact733 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h1466 : Nonempty (sp43) := condition716
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact734 : ¬(Finite (sp25)) :=
  propLogic40 _ _ fact684 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact735 : ¬(Countable (sp25)) :=
  propLogic40 _ _ fact685 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact736 : FirstCountableTopology (sp25) :=
  propLogic12 _ _ fact686 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact737 : ¬(SecondCountableTopology (sp25)) :=
  propLogic40 _ _ fact687 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact738 : ¬(BaireSpace (sp25)) :=
  propLogic40 _ _ fact688 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact739 : T0Space (sp25) :=
  propLogic12 _ _ fact689 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact740 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic90 _ _ _ Shared02.fact540 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact741 : ¬(T1Space (sp31)) :=
  propLogic91 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact742 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic91 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact743 : ¬(T2Space (sp31)) :=
  propLogic91 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact744 : TopologyByExample.DSpace (sp31) :=
  propLogic89 _ _ _ Shared03.fact102 Shared02.fact531 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact745 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic90 _ _ _ Shared02.fact546 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact746 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic90 _ _ _ Shared02.fact539 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact747 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic90 _ _ _ Shared02.fact520 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact748 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic90 _ _ _ Shared02.fact537 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact749 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic90 _ _ _ Shared02.fact521 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact750 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic90 _ _ _ Shared02.fact523 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact751 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic89 _ _ _ Shared03.fact99 Shared02.fact529 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact752 : CompactSpace (sp31) :=
  propLogic89 _ _ _ Shared03.fact90 Shared02.fact527 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact753 : LocallyCompactSpace (sp31) :=
  propLogic89 _ _ _ Shared03.fact117 Shared02.fact536 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact754 : PrespectralSpace (sp31) :=
  propLogic89 _ _ _ Shared03.fact94 Shared02.fact528 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact755 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic89 _ _ _ Shared03.fact87 Shared02.fact525 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact756 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic91 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact757 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic91 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact758 : ¬(Finite (sp31)) :=
  propLogic91 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact759 : ¬(Countable (sp31)) :=
  propLogic91 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact760 : FirstCountableTopology (sp31) :=
  propLogic89 _ _ _ Shared03.fact109 Shared02.fact533 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact761 : ¬(SecondCountableTopology (sp31)) :=
  propLogic91 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact762 : ¬(BaireSpace (sp31)) :=
  propLogic90 _ _ _ Shared02.fact522 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact763 : T0Space (sp31) :=
  propLogic89 _ _ _ Shared03.fact135 Shared02.fact541 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact764 : TopologyByExample.TDSpace (sp52) :=
  propLogic68 _ _ _ Shared03.fact134 Shared03.fact637 («conditional_rule.sum-t-d» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact765 : ¬(T1Space (sp52)) :=
  propLogic60 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact766 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic58 _ _ _ Shared03.fact665 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact767 : ¬(T2Space (sp52)) :=
  propLogic58 _ _ _ Shared03.fact677 («conditional_rule.sum-t2» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact768 : TopologyByExample.DSpace (sp52) :=
  propLogic68 _ _ _ Shared03.fact102 Shared03.fact600 («conditional_rule.sum-d-space» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact769 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic58 _ _ _ Shared03.fact601 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact770 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic58 _ _ _ Shared03.fact602 («conditional_rule.sum-sober» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact771 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic58 _ _ _ Shared03.fact595 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact772 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic58 _ _ _ Shared03.fact638 («conditional_rule.sum-scott» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact773 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic58 _ _ _ Shared03.fact604 («conditional_rule.sum-b-space» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact774 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic58 _ _ _ Shared03.fact603 («conditional_rule.sum-c-space» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact775 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic68 _ _ _ Shared03.fact99 Shared03.fact623 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact776 : CompactSpace (sp52) :=
  propLogic68 _ _ _ Shared03.fact90 Shared03.fact616 («conditional_rule.sum-compact» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact777 : LocallyCompactSpace (sp52) :=
  propLogic68 _ _ _ Shared03.fact117 Shared03.fact622 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact778 : PrespectralSpace (sp52) :=
  propLogic68 _ _ _ Shared03.fact94 Shared03.fact619 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact779 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic68 _ _ _ Shared03.fact87 Shared02.fact232 («conditional_rule.sum-coherent» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact780 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic60 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact781 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic58 _ _ _ Shared03.fact681 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact782 : ¬(Finite (sp52)) :=
  propLogic58 _ _ _ Shared03.fact662 («conditional_rule.sum-finite» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact783 : ¬(Countable (sp52)) :=
  propLogic60 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact784 : FirstCountableTopology (sp52) :=
  propLogic68 _ _ _ Shared03.fact109 Shared03.fact633 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact785 : ¬(SecondCountableTopology (sp52)) :=
  propLogic60 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact786 : ¬(BaireSpace (sp52)) :=
  propLogic58 _ _ _ Shared03.fact609 («conditional_rule.sum-baire» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact787 : T0Space (sp52) :=
  propLogic68 _ _ _ Shared03.fact135 Shared03.fact646 («conditional_rule.sum-t0» (X := (sp58)) (Y := (CofiniteTopology ℕ)))
private theorem fact788 : TopologyByExample.TDSpace (sp63) :=
  propLogic68 _ _ _ fact488 Shared03.fact637 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact789 : T1Space (sp63) :=
  propLogic68 _ _ _ fact487 Shared03.fact599 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact790 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact665 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact791 : ¬(T2Space (sp63)) :=
  propLogic58 _ _ _ Shared03.fact677 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact792 : TopologyByExample.DSpace (sp63) :=
  propLogic68 _ _ _ fact493 Shared03.fact600 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact793 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact601 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact794 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact602 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact795 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic58 _ _ _ Shared03.fact595 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact796 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact638 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact797 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact604 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact798 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact603 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact799 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic68 _ _ _ fact514 Shared03.fact623 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact800 : CompactSpace (sp63) :=
  propLogic68 _ _ _ fact510 Shared03.fact616 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact801 : LocallyCompactSpace (sp63) :=
  propLogic68 _ _ _ fact513 Shared03.fact622 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact802 : PrespectralSpace (sp63) :=
  propLogic68 _ _ _ fact520 Shared03.fact619 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact803 : TopologyByExample.KCSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact486 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleArrow)))
private theorem fact804 : TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact803 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleArrow)))
private theorem fact805 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic68 _ _ _ fact804 Shared02.fact232 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact806 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic60 _ _ _ fact526 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact807 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact681 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact808 : ¬(Finite (sp63)) :=
  propLogic58 _ _ _ Shared03.fact662 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact809 : ¬(Countable (sp63)) :=
  propLogic60 _ _ _ fact525 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact810 : FirstCountableTopology (sp63) :=
  propLogic68 _ _ _ fact524 Shared03.fact633 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact811 : ¬(SecondCountableTopology (sp63)) :=
  propLogic60 _ _ _ fact498 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact812 : ¬(BaireSpace (sp63)) :=
  propLogic58 _ _ _ Shared03.fact609 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact813 : T0Space (sp63) :=
  propLogic68 _ _ _ fact535 Shared03.fact646 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact814 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic90 _ _ _ Shared02.fact1016 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact815 : ¬(T1Space (sp18)) :=
  propLogic91 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact816 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic91 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact817 : ¬(T2Space (sp18)) :=
  propLogic91 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact818 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic90 _ _ _ Shared02.fact1010 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact819 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic90 _ _ _ Shared02.fact1018 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact820 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic90 _ _ _ Shared02.fact1015 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact821 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic90 _ _ _ Shared02.fact1000 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact822 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic89 _ _ _ Shared03.fact121 Shared02.fact1013 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact823 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic90 _ _ _ Shared02.fact1001 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact824 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic90 _ _ _ Shared02.fact1003 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact825 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic89 _ _ _ Shared03.fact99 Shared02.fact1009 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact826 : CompactSpace (sp18) :=
  propLogic89 _ _ _ Shared03.fact90 Shared02.fact1007 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact827 : LocallyCompactSpace (sp18) :=
  propLogic89 _ _ _ Shared03.fact117 Shared02.fact1012 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact828 : PrespectralSpace (sp18) :=
  propLogic89 _ _ _ Shared03.fact94 Shared02.fact1008 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact829 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic89 _ _ _ Shared03.fact87 Shared02.fact1005 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact830 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic91 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact831 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic91 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact832 : ¬(Finite (sp18)) :=
  propLogic91 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact833 : ¬(Countable (sp18)) :=
  propLogic91 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact834 : FirstCountableTopology (sp18) :=
  propLogic89 _ _ _ Shared03.fact109 Shared02.fact1011 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact835 : ¬(SecondCountableTopology (sp18)) :=
  propLogic91 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact836 : ¬(BaireSpace (sp18)) :=
  propLogic90 _ _ _ Shared02.fact1002 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact837 : T0Space (sp18) :=
  propLogic89 _ _ _ Shared03.fact135 Shared02.fact1017 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact838 : TopologyByExample.TDSpace (sp12) :=
  propLogic89 _ _ _ Shared03.fact134 Shared02.fact514 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact839 : ¬(T1Space (sp12)) :=
  propLogic91 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact840 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic91 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact841 : ¬(T2Space (sp12)) :=
  propLogic91 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact842 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic90 _ _ _ Shared02.fact506 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact843 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic90 _ _ _ Shared02.fact518 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact844 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic90 _ _ _ Shared02.fact513 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact845 : AlexandrovDiscrete (sp12) :=
  propLogic89 _ _ _ fact622 Shared02.fact495 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact846 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic90 _ _ _ Shared02.fact511 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact847 : TopologyByExample.BSpace (sp12) :=
  propLogic89 _ _ _ Shared03.fact76 Shared02.fact496 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact848 : TopologyByExample.CSpace (sp12) :=
  propLogic89 _ _ _ Shared03.fact86 Shared02.fact499 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact849 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic89 _ _ _ Shared03.fact99 Shared02.fact504 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact850 : CompactSpace (sp12) :=
  propLogic89 _ _ _ Shared03.fact90 Shared02.fact502 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact851 : LocallyCompactSpace (sp12) :=
  propLogic89 _ _ _ Shared03.fact117 Shared02.fact510 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact852 : PrespectralSpace (sp12) :=
  propLogic89 _ _ _ Shared03.fact94 Shared02.fact503 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact853 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic89 _ _ _ Shared03.fact87 Shared02.fact501 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact854 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic91 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact855 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic91 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact856 : ¬(Finite (sp12)) :=
  propLogic91 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact857 : ¬(Countable (sp12)) :=
  propLogic91 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact858 : FirstCountableTopology (sp12) :=
  propLogic89 _ _ _ Shared03.fact109 Shared02.fact508 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact859 : ¬(SecondCountableTopology (sp12)) :=
  propLogic91 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact860 : ¬(BaireSpace (sp12)) :=
  propLogic90 _ _ _ Shared02.fact498 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact861 : T0Space (sp12) :=
  propLogic89 _ _ _ Shared03.fact135 Shared02.fact515 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact862 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic90 _ _ _ Shared01.fact857 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact863 : ¬(T1Space (sp20)) :=
  propLogic91 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact864 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic91 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact865 : ¬(T2Space (sp20)) :=
  propLogic91 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact866 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic90 _ _ _ Shared01.fact843 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact867 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic90 _ _ _ Shared01.fact863 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact868 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic90 _ _ _ Shared01.fact856 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact869 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic90 _ _ _ Shared01.fact829 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact870 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic89 _ _ _ Shared03.fact121 Shared01.fact853 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact871 : TopologyByExample.BSpace (sp20) :=
  propLogic89 _ _ _ Shared03.fact76 Shared01.fact831 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact872 : TopologyByExample.CSpace (sp20) :=
  propLogic89 _ _ _ Shared03.fact86 Shared01.fact834 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact873 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic89 _ _ _ Shared03.fact99 Shared01.fact840 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact874 : CompactSpace (sp20) :=
  propLogic89 _ _ _ Shared03.fact90 Shared01.fact838 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact875 : LocallyCompactSpace (sp20) :=
  propLogic89 _ _ _ Shared03.fact117 Shared01.fact849 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact876 : PrespectralSpace (sp20) :=
  propLogic89 _ _ _ Shared03.fact94 Shared01.fact839 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact877 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic89 _ _ _ Shared03.fact87 Shared01.fact836 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact878 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic91 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact879 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic91 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact880 : ¬(Finite (sp20)) :=
  propLogic91 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact881 : ¬(Countable (sp20)) :=
  propLogic91 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact882 : FirstCountableTopology (sp20) :=
  propLogic89 _ _ _ Shared03.fact109 Shared01.fact845 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact883 : ¬(SecondCountableTopology (sp20)) :=
  propLogic91 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact884 : ¬(BaireSpace (sp20)) :=
  propLogic90 _ _ _ Shared01.fact832 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact885 : T0Space (sp20) :=
  propLogic89 _ _ _ Shared03.fact135 Shared01.fact858 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact886 : TopologyByExample.TDSpace (sp45) :=
  propLogic68 _ _ _ Shared03.fact134 Shared03.fact644 («conditional_rule.sum-t-d» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact887 : ¬(T1Space (sp45)) :=
  propLogic60 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact888 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic60 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact889 : ¬(T2Space (sp45)) :=
  propLogic60 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact890 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic58 _ _ _ Shared03.fact630 («conditional_rule.sum-d-space» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact891 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic58 _ _ _ Shared03.fact976 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact892 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic58 _ _ _ Shared03.fact977 («conditional_rule.sum-sober» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact893 : AlexandrovDiscrete (sp45) :=
  propLogic68 _ _ _ fact622 Shared03.fact624 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact894 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic68 _ _ _ Shared03.fact121 Shared03.fact1076 («conditional_rule.sum-scott» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact895 : TopologyByExample.BSpace (sp45) :=
  propLogic68 _ _ _ Shared03.fact76 Shared03.fact1163 («conditional_rule.sum-b-space» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact896 : TopologyByExample.CSpace (sp45) :=
  propLogic68 _ _ _ Shared03.fact86 Shared03.fact1167 («conditional_rule.sum-c-space» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact897 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic68 _ _ _ Shared03.fact99 Shared03.fact626 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact898 : CompactSpace (sp45) :=
  propLogic68 _ _ _ Shared03.fact90 Shared03.fact617 («conditional_rule.sum-compact» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact899 : LocallyCompactSpace (sp45) :=
  propLogic68 _ _ _ Shared03.fact117 Shared03.fact625 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact900 : PrespectralSpace (sp45) :=
  propLogic68 _ _ _ Shared03.fact94 Shared03.fact620 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact901 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic68 _ _ _ Shared03.fact87 Shared03.fact1170 («conditional_rule.sum-coherent» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact902 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic60 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact903 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic60 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact904 : ¬(Finite (sp45)) :=
  propLogic60 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact905 : ¬(Countable (sp45)) :=
  propLogic60 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact906 : FirstCountableTopology (sp45) :=
  propLogic68 _ _ _ Shared03.fact109 Shared03.fact634 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact907 : ¬(SecondCountableTopology (sp45)) :=
  propLogic60 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact908 : ¬(BaireSpace (sp45)) :=
  propLogic58 _ _ _ Shared03.fact950 («conditional_rule.sum-baire» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact909 : T0Space (sp45) :=
  propLogic68 _ _ _ Shared03.fact135 Shared03.fact643 («conditional_rule.sum-t0» (X := (sp58)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact910 : TopologyByExample.TDSpace (sp55) :=
  propLogic14 _ _ _ Shared03.fact173 Shared03.fact523 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition911 : Nonempty TopologyByExample.ErdosSpace := by
  have h1823 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1823
private theorem fact912 : ¬(T1Space (sp55)) :=
  have _h1824 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1825 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic50 _ _ _ Shared03.fact675 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact913 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1828 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1829 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic53 _ _ _ Shared01.fact225 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact914 : ¬(T2Space (sp55)) :=
  have _h1832 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1833 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic50 _ _ _ Shared01.fact232 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact915 : TopologyByExample.DSpace (sp55) :=
  propLogic14 _ _ _ Shared03.fact169 Shared03.fact491 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact916 : TopologyByExample.SoberSpace (sp55) :=
  propLogic14 _ _ _ Shared03.fact166 Shared03.fact492 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact917 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic4 _ _ fact916 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp55)))
private theorem fact918 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h1842 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1843 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic46 _ _ _ Shared03.fact151 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact919 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h1846 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1847 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic49 _ _ _ _ _ Shared03.fact174 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact920 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h1850 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1851 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic46 _ _ _ Shared03.fact154 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact921 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h1854 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1855 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic46 _ _ _ Shared03.fact163 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact922 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  have _h1858 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1859 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic46 _ _ _ Shared03.fact167 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact923 : ¬(CompactSpace (sp55)) :=
  have _h1862 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1863 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic46 _ _ _ Shared03.fact165 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact924 : ¬(LocallyCompactSpace (sp55)) :=
  have _h1866 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1867 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic48 _ _ _ Shared03.fact162 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact925 : ¬(PrespectralSpace (sp55)) :=
  have _h1870 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1871 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic46 _ _ _ Shared03.fact153 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact926 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h1874 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1875 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic44 _ _ _ _ _ Shared03.fact498 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact927 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h1878 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1879 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic46 _ _ _ Shared03.fact172 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact928 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1882 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1883 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic46 _ _ _ Shared03.fact149 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact929 : ¬(Finite (sp55)) :=
  have _h1886 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1887 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact930 : ¬(Countable (sp55)) :=
  have _h1890 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1891 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic46 _ _ _ Shared03.fact168 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact931 : FirstCountableTopology (sp55) :=
  propLogic14 _ _ _ Shared03.fact171 Shared03.fact512 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact932 : SecondCountableTopology (sp55) :=
  propLogic14 _ _ _ Shared03.fact158 Shared03.fact670 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact933 : ¬(BaireSpace (sp55)) :=
  have _h1898 : Nonempty TopologyByExample.ErdosSpace := condition911
  have _h1899 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic52 _ _ _ _ _ _ _ Shared03.fact157 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact934 : T0Space (sp55) :=
  propLogic14 _ _ _ Shared03.fact175 Shared03.fact522 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact935 : TopologyByExample.TDSpace (sp59) :=
  propLogic12 _ _ Shared03.fact173 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ErdosSpace)))
private theorem fact936 : ¬(T1Space (sp59)) :=
  have _h1906 : Nonempty TopologyByExample.ErdosSpace := condition911
  propLogic42 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact937 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1909 : Nonempty TopologyByExample.ErdosSpace := condition911
  propLogic42 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact938 : ¬(T2Space (sp59)) :=
  have _h1912 : Nonempty TopologyByExample.ErdosSpace := condition911
  propLogic42 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact939 : TopologyByExample.DSpace (sp59) :=
  propLogic12 _ _ Shared03.fact169 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact940 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic12 _ _ Shared03.fact176 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ErdosSpace)))
private theorem fact941 : TopologyByExample.SoberSpace (sp59) :=
  propLogic12 _ _ Shared03.fact166 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ErdosSpace)))
private theorem fact942 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic40 _ _ Shared03.fact151 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ErdosSpace)))
private theorem fact943 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic40 _ _ Shared03.fact174 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ErdosSpace)))
private theorem fact944 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic40 _ _ Shared03.fact154 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact945 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic40 _ _ Shared03.fact163 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact946 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic40 _ _ Shared03.fact167 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact947 : CompactSpace (sp59) :=
  propLogic30 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact948 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic40 _ _ Shared03.fact162 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact949 : ¬(PrespectralSpace (sp59)) :=
  propLogic40 _ _ Shared03.fact153 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
private theorem fact950 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic12 _ _ Shared03.fact164 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ErdosSpace)))
private theorem fact951 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic40 _ _ Shared03.fact172 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ErdosSpace)))
private theorem fact952 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1941 : Nonempty TopologyByExample.ErdosSpace := condition911
  propLogic42 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact953 : ¬(Finite (sp59)) :=
  propLogic40 _ _ Shared03.fact170 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact954 : ¬(Countable (sp59)) :=
  propLogic40 _ _ Shared03.fact168 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact955 : FirstCountableTopology (sp59) :=
  propLogic12 _ _ Shared03.fact171 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact956 : SecondCountableTopology (sp59) :=
  propLogic12 _ _ Shared03.fact158 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact957 : ¬(BaireSpace (sp59)) :=
  propLogic40 _ _ Shared03.fact157 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ErdosSpace)))
private theorem fact958 : T0Space (sp59) :=
  propLogic12 _ _ Shared03.fact175 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact959 : TopologyByExample.TDSpace (sp26) :=
  propLogic89 _ _ _ fact4 Shared03.fact475 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact960 : ¬(T1Space (sp26)) :=
  propLogic90 _ _ _ Shared03.fact479 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact961 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic90 _ _ _ Shared03.fact460 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact962 : ¬(T2Space (sp26)) :=
  propLogic90 _ _ _ Shared03.fact481 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact963 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic90 _ _ _ Shared03.fact452 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact964 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic90 _ _ _ Shared03.fact482 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact965 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic90 _ _ _ Shared03.fact472 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact966 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic91 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact967 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic91 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact968 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic91 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact969 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic91 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact970 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic89 _ _ _ fact28 Shared03.fact448 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact971 : CompactSpace (sp26) :=
  propLogic89 _ _ _ fact12 Shared03.fact440 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact972 : LocallyCompactSpace (sp26) :=
  propLogic89 _ _ _ fact27 Shared03.fact461 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact973 : PrespectralSpace (sp26) :=
  propLogic89 _ _ _ fact36 Shared03.fact443 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact974 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic90 _ _ _ Shared03.fact437 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact975 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic91 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact976 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic90 _ _ _ Shared03.fact483 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact977 : ¬(Finite (sp26)) :=
  propLogic91 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact978 : ¬(Countable (sp26)) :=
  propLogic91 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact979 : ¬(FirstCountableTopology (sp26)) :=
  propLogic91 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact980 : ¬(SecondCountableTopology (sp26)) :=
  propLogic91 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact981 : BaireSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact982 : BaireSpace (sp26) :=
  propLogic89 _ _ _ fact981 Shared03.fact434 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact983 : T0Space (sp26) :=
  propLogic89 _ _ _ fact54 Shared03.fact477 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact984 : TopologyByExample.TDSpace (sp54) :=
  propLogic15 _ _ _ fact4 Shared03.fact474 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact985 : T1Space (sp54) :=
  propLogic15 _ _ _ fact3 Shared03.fact419 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition986 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h2010 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h2010
private theorem fact987 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2011 : Nonempty TopologyByExample.FortTwoToC.Space := condition986
  have _h2012 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic57 _ _ _ Shared03.fact459 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact988 : ¬(T2Space (sp54)) :=
  have _h2015 : Nonempty TopologyByExample.FortTwoToC.Space := condition986
  have _h2016 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact480 («conditional_rule.product-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact989 : TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact990 : TopologyByExample.DSpace (sp54) :=
  propLogic15 _ _ _ fact989 Shared03.fact768 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact991 : TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact992 : TopologyByExample.SoberSpace (sp54) :=
  propLogic15 _ _ _ fact991 Shared03.fact432 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact993 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic4 _ _ fact992 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact994 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h2029 : Nonempty TopologyByExample.FortTwoToC.Space := condition986
  have _h2030 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact422 («conditional_rule.product-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact995 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h2033 : Nonempty TopologyByExample.FortTwoToC.Space := condition986
  have _h2034 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic61 _ _ _ _ _ Shared03.fact464 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact996 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h2037 : Nonempty TopologyByExample.FortTwoToC.Space := condition986
  have _h2038 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact427 («conditional_rule.product-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact997 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h2041 : Nonempty TopologyByExample.FortTwoToC.Space := condition986
  have _h2042 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact426 («conditional_rule.product-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact998 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic15 _ _ _ fact28 Shared03.fact447 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact999 : CompactSpace (sp54) :=
  propLogic15 _ _ _ fact12 Shared03.fact439 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1000 : LocallyCompactSpace (sp54) :=
  propLogic15 _ _ _ fact27 Shared03.fact431 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1001 : PrespectralSpace (sp54) :=
  propLogic15 _ _ _ fact36 Shared03.fact430 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1002 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h2053 : Nonempty TopologyByExample.FortTwoToC.Space := condition986
  have _h2054 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic80 _ _ _ _ _ Shared03.fact436 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1003 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h2057 : Nonempty TopologyByExample.FortTwoToC.Space := condition986
  have _h2058 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact462 («conditional_rule.product-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1004 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2061 : Nonempty TopologyByExample.FortTwoToC.Space := condition986
  have _h2062 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact420 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1005 : ¬(Finite (sp54)) :=
  have _h2065 : Nonempty TopologyByExample.FortTwoToC.Space := condition986
  have _h2066 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact453 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1006 : ¬(Countable (sp54)) :=
  have _h2069 : Nonempty TopologyByExample.FortTwoToC.Space := condition986
  have _h2070 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact449 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1007 : ¬(FirstCountableTopology (sp54)) :=
  have _h2073 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic37 _ _ fact50 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1008 : ¬(SecondCountableTopology (sp54)) :=
  have _h2076 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic37 _ _ fact14 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1009 : BaireSpace (sp54) :=
  have _h2079 : Nonempty TopologyByExample.FortTwoToC.Space := condition986
  have _h2080 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic63 _ _ _ _ _ _ _ fact981 Shared03.fact431 Shared03.fact433 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1010 : T0Space (sp54) :=
  propLogic15 _ _ _ fact54 Shared03.fact476 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1011 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic90 _ _ _ Shared01.fact495 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1012 : ¬(T1Space (sp13)) :=
  propLogic91 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1013 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic91 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1014 : ¬(T2Space (sp13)) :=
  propLogic91 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1015 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic90 _ _ _ Shared01.fact479 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1016 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic90 _ _ _ Shared01.fact502 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1017 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic90 _ _ _ Shared01.fact493 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1018 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic90 _ _ _ Shared01.fact450 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1019 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic90 _ _ _ Shared01.fact489 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1020 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic90 _ _ _ Shared01.fact453 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1021 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic90 _ _ _ Shared01.fact461 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1022 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic89 _ _ _ Shared03.fact99 Shared01.fact474 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1023 : CompactSpace (sp13) :=
  propLogic89 _ _ _ Shared03.fact90 Shared01.fact467 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1024 : LocallyCompactSpace (sp13) :=
  propLogic89 _ _ _ Shared03.fact117 Shared01.fact488 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1025 : PrespectralSpace (sp13) :=
  propLogic89 _ _ _ Shared03.fact94 Shared01.fact469 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1026 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic89 _ _ _ Shared03.fact87 Shared01.fact464 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1027 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic91 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1028 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic91 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1029 : ¬(Finite (sp13)) :=
  propLogic91 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1030 : ¬(Countable (sp13)) :=
  propLogic91 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1031 : ¬(FirstCountableTopology (sp13)) :=
  propLogic90 _ _ _ Shared01.fact483 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1032 : ¬(SecondCountableTopology (sp13)) :=
  propLogic91 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1033 : BaireSpace (sp13) :=
  propLogic89 _ _ _ Shared03.fact83 Shared01.fact460 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1034 : T0Space (sp13) :=
  propLogic89 _ _ _ Shared03.fact135 Shared01.fact497 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1035 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic50 _ _ _ Shared03.fact734 («conditional_rule.sum-t-d» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1036 : ¬(T1Space (sp46)) :=
  propLogic46 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1037 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic46 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1038 : ¬(T2Space (sp46)) :=
  propLogic46 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1039 : TopologyByExample.DSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact102 Shared03.fact720 («conditional_rule.sum-d-space» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1040 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact144 Shared03.fact700 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1041 : TopologyByExample.SoberSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact128 Shared03.fact699 («conditional_rule.sum-sober» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1042 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic50 _ _ _ Shared01.fact447 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1043 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic50 _ _ _ Shared01.fact661 («conditional_rule.sum-scott» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1044 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic50 _ _ _ Shared01.fact452 («conditional_rule.sum-b-space» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1045 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic50 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1046 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact99 Shared03.fact713 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1047 : CompactSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact90 Shared03.fact707 («conditional_rule.sum-compact» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1048 : LocallyCompactSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact117 Shared03.fact698 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1049 : PrespectralSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact94 Shared03.fact697 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1050 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact87 Shared01.fact749 («conditional_rule.sum-coherent» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1051 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic46 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1052 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic46 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1053 : ¬(Finite (sp46)) :=
  propLogic46 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1054 : ¬(Countable (sp46)) :=
  propLogic46 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1055 : ¬(FirstCountableTopology (sp46)) :=
  propLogic50 _ _ _ Shared02.fact738 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1056 : ¬(SecondCountableTopology (sp46)) :=
  propLogic46 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1057 : BaireSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact83 Shared01.fact748 («conditional_rule.sum-baire» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1058 : T0Space (sp46) :=
  propLogic66 _ _ _ Shared03.fact135 Shared03.fact719 («conditional_rule.sum-t0» (X := (sp58)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1059 : TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1060 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1061 : TopologyByExample.TDSpace (sp50) :=
  propLogic34 _ _ Shared03.fact365 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1062 : TopologyByExample.PathPreconnectedSpace (sp50) :=
  propLogic30 _ («conditional_rule.closed-extension-path-connected» (X := (sp61)))
private theorem fact1063 : PreconnectedSpace (sp50) :=
  propLogic3 _ _ fact1062 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp50)))
private theorem fact1064 : TopologyByExample.HasIsolatedPoint (sp50) :=
  propLogic30 _ («conditional_rule.closed-extension-isolated-point» (X := (sp61)))
private theorem fact1065 : 3 ≤ Cardinal.mk (sp50) :=
  propLogic111 _ _ _ _ Shared03.fact319 («conditional_rule.closed-extension-small-cardinalities» (X := (sp61)))
private theorem fact1066 : ¬(Subsingleton (sp50)) :=
  propLogic73 _ _ fact1065 (fun h1 ↦ «conditional_rule.at-least-three-points-implies-nontrivial» (X := (sp50)) (h1 := h1))
private theorem fact1067 : ¬(T1Space (sp50)) :=
  propLogic59 _ _ _ _ fact1063 fact1064 fact1066 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp50)))
private theorem fact1068 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp50)) :=
  propLogic1 _ _ fact1067 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp50)))
private theorem fact1069 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic0 _ _ fact1068 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp50)))
private theorem fact1070 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic35 _ _ Shared03.fact370 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1071 : ¬(T2Space (sp50)) :=
  propLogic1 _ _ fact1070 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp50)))
private theorem fact1072 : TopologyByExample.DSpace (sp50) :=
  propLogic34 _ _ Shared03.fact339 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1073 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic34 _ _ Shared03.fact335 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1074 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic37 _ _ Shared03.fact305 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1075 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic94 _ _ _ Shared03.fact366 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1076 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic35 _ _ Shared03.fact309 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1077 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic35 _ _ Shared03.fact308 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1078 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic35 _ _ Shared03.fact336 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1079 : ¬(CompactSpace (sp50)) :=
  propLogic35 _ _ Shared03.fact316 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1080 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic35 _ _ Shared03.fact307 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1081 : ¬(PrespectralSpace (sp50)) :=
  propLogic35 _ _ Shared03.fact328 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1082 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic34 _ _ Shared03.fact325 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1083 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic35 _ _ Shared03.fact358 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1084 : ¬(SecondCountableTopology (sp50)) :=
  propLogic35 _ _ Shared03.fact368 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1085 : ¬(IndiscreteTopology (sp50)) :=
  propLogic0 _ _ fact1084 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp50)))
private theorem fact1086 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic24 _ _ _ fact1063 fact1085 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp50)))
private theorem fact1087 : ¬(Finite (sp50)) :=
  propLogic35 _ _ Shared03.fact341 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1088 : Countable (sp50) :=
  propLogic34 _ _ Shared03.fact312 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1089 : ¬(FirstCountableTopology (sp50)) :=
  propLogic35 _ _ Shared03.fact345 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1090 : BaireSpace (sp50) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1091 : T0Space (sp50) :=
  propLogic34 _ _ Shared03.fact373 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1092 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic35 _ _ Shared02.fact324 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1093 : ¬(T1Space (sp5)) :=
  propLogic1 _ _ fact1092 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp5)))
private theorem fact1094 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic1 _ _ fact1093 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp5)))
private theorem fact1095 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic0 _ _ fact1094 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp5)))
private theorem fact1096 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic30 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1097 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2260 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1098 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)) := by
  have h2261 : Nonempty TopologyByExample.NatTopScottSpace := condition1097
  let : Nonempty TopologyByExample.NatTopScottSpace := h2261
  have h2259 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)) := inferInstance
  exact h2259
private theorem fact1099 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))) :=
  have _h2262 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)) := condition1098
  propLogic42 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1100 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic37 _ _ fact1099 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1101 : ¬(T2Space (sp5)) :=
  propLogic21 _ _ _ fact1096 fact1100 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1102 : TopologyByExample.DSpace (sp5) :=
  propLogic34 _ _ Shared02.fact297 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1103 : TopologyByExample.WellFilteredSpace (sp5) :=
  propLogic34 _ _ Shared02.fact334 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1104 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic35 _ _ Shared02.fact321 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1105 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic37 _ _ Shared02.fact267 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1106 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic94 _ _ _ Shared02.fact315 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1107 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic35 _ _ Shared02.fact272 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1108 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic35 _ _ Shared02.fact274 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1109 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic35 _ _ Shared02.fact289 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1110 : CompactSpace (sp5) :=
  propLogic34 _ _ Shared02.fact282 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1111 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic35 _ _ Shared02.fact308 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1112 : ¬(PrespectralSpace (sp5)) :=
  propLogic35 _ _ Shared02.fact285 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1113 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic34 _ _ Shared02.fact281 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1114 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic35 _ _ Shared02.fact311 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1115 : LocallyPathConnectedSpace (sp5) :=
  propLogic30 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1116 : LocallyConnectedSpace (sp5) :=
  propLogic3 _ _ fact1115 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp5)))
private theorem fact1117 : CountablyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))) :=
  propLogic30 _ («conditional_rule.open-extension-countably-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (sp61))))
private theorem fact1118 : CountablyCompactSpace (sp5) :=
  propLogic34 _ _ fact1117 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1119 : ¬(FirstCountableTopology (sp5)) :=
  propLogic35 _ _ Shared02.fact306 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1120 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic24 _ _ _ fact1118 fact1119 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp5)))
private theorem fact1121 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic24 _ _ _ fact1116 fact1120 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp5)))
private theorem fact1122 : ¬(Finite (sp5)) :=
  propLogic35 _ _ Shared02.fact301 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1123 : Countable (sp5) :=
  propLogic34 _ _ Shared02.fact293 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1124 : ¬(SecondCountableTopology (sp5)) :=
  propLogic35 _ _ Shared02.fact318 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1125 : BaireSpace (sp5) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1126 : T0Space (sp5) :=
  propLogic34 _ _ Shared02.fact328 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (sp61)))))
private theorem fact1127 : TopologyByExample.TDSpace (sp30) :=
  propLogic34 _ _ Shared03.fact372 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact1128 : Countable (sp30) :=
  propLogic34 _ _ Shared03.fact338 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1129 : TopologyByExample.UltraconnectedSpace (sp51) :=
  propLogic30 _ («conditional_rule.open-extension-ultraconnected» (X := (sp61)))
private theorem fact1130 : TopologyByExample.UltraconnectedSpace (sp30) :=
  propLogic34 _ _ fact1129 («conditional_rule.closed-extension-ultraconnected» (X := (sp51)))
private theorem fact1131 : NormalSpace (sp30) :=
  propLogic3 _ _ fact1130 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp30)))
private theorem fact1132 : CountablyCompactSpace (sp51) :=
  propLogic30 _ («conditional_rule.open-extension-countably-compact» (X := (sp61)))
private theorem fact1133 : CountablyCompactSpace (sp30) :=
  propLogic34 _ _ fact1132 («conditional_rule.closed-extension-countably-compact» (X := (sp51)))
private theorem fact1134 : ¬(FirstCountableTopology (sp30)) :=
  propLogic35 _ _ Shared03.fact346 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1135 : ¬(PerfectlyNormalSpace (sp30)) :=
  propLogic24 _ _ _ fact1133 fact1134 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp30)))
private theorem fact1136 : ¬(T1Space (sp30)) :=
  propLogic59 _ _ _ _ fact1128 fact1131 fact1135 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp30)))
private theorem fact1137 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp30)) :=
  propLogic1 _ _ fact1136 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp30)))
private theorem fact1138 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic0 _ _ fact1137 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp30)))
private theorem fact1139 : TopologyByExample.PathPreconnectedSpace (sp30) :=
  propLogic30 _ («conditional_rule.closed-extension-path-connected» (X := (sp51)))
private theorem fact1140 : TopologyByExample.PathPreconnectedSpace (sp51) :=
  propLogic30 _ («conditional_rule.open-extension-path-connected» (X := (sp61)))
private theorem fact1141 : 3 ≤ Cardinal.mk (sp51) :=
  propLogic111 _ _ _ _ Shared03.fact319 («conditional_rule.open-extension-small-cardinalities» (X := (sp61)))
private theorem fact1142 : ¬(Subsingleton (sp51)) :=
  propLogic73 _ _ fact1141 (fun h1 ↦ «conditional_rule.at-least-three-points-implies-nontrivial» (X := (sp51)) (h1 := h1))
private theorem fact1143 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp51)) :=
  propLogic6 _ _ _ fact1140 fact1142 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp51)))
private theorem fact1144 : ¬(TopologyByExample.ArcConnectedSpace (sp30)) :=
  propLogic37 _ _ fact1143 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp51)))
private theorem fact1145 : ¬(T2Space (sp30)) :=
  propLogic21 _ _ _ fact1139 fact1144 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp30)))
private theorem fact1146 : TopologyByExample.DSpace (sp30) :=
  propLogic34 _ _ Shared03.fact340 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1147 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic34 _ _ Shared03.fact376 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1148 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic35 _ _ Shared03.fact371 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1149 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic37 _ _ Shared03.fact306 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1150 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic94 _ _ _ Shared03.fact367 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1151 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic35 _ _ Shared03.fact310 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1152 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic35 _ _ Shared03.fact322 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1153 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic35 _ _ Shared03.fact337 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1154 : CompactSpace (sp30) :=
  propLogic34 _ _ Shared03.fact327 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1155 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic35 _ _ Shared03.fact352 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1156 : ¬(PrespectralSpace (sp30)) :=
  propLogic35 _ _ Shared03.fact329 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1157 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic34 _ _ Shared03.fact326 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1158 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic35 _ _ Shared03.fact359 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1159 : LocallyPathConnectedSpace (sp30) :=
  propLogic30 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp51)))
private theorem fact1160 : LocallyConnectedSpace (sp30) :=
  propLogic3 _ _ fact1159 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp30)))
private theorem fact1161 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic24 _ _ _ fact1160 fact1135 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp30)))
private theorem fact1162 : ¬(Finite (sp30)) :=
  propLogic35 _ _ Shared03.fact342 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1163 : ¬(SecondCountableTopology (sp30)) :=
  propLogic35 _ _ Shared03.fact369 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1164 : BaireSpace (sp30) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1165 : T0Space (sp30) :=
  propLogic34 _ _ Shared03.fact374 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1166 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic40 _ _ fact240 («conditional_rule.closed-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1167 : Nonempty (sp62) := by
  have h2399 : Nonempty TopologyByExample.Telophase := condition254
  let : Nonempty TopologyByExample.Telophase := h2399
  have h2400 : Nonempty (WithDiscreteTopology ℝ) := condition255
  let : Nonempty (WithDiscreteTopology ℝ) := h2400
  have h2398 : Nonempty (sp62) := inferInstance
  exact h2398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1168 : Nonempty (sp34) := by
  have h2401 : Nonempty (sp62) := condition1167
  let : Nonempty (sp62) := h2401
  have h2397 : Nonempty (sp34) := inferInstance
  exact h2397
private theorem fact1169 : ¬(T1Space (sp11)) :=
  have _h2402 : Nonempty (sp34) := condition1168
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1170 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2405 : Nonempty (sp34) := condition1168
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1171 : ¬(T2Space (sp11)) :=
  have _h2408 : Nonempty (sp34) := condition1168
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1172 : TopologyByExample.DSpace (sp11) :=
  propLogic12 _ _ fact245 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1173 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic40 _ _ fact246 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1174 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic40 _ _ fact247 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1175 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic92 _ _ fact248 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1176 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic93 _ _ _ fact249 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1177 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic40 _ _ fact250 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1178 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic40 _ _ fact251 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1179 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic12 _ _ fact253 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1180 : ¬(CompactSpace (sp11)) :=
  propLogic40 _ _ fact257 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1181 : LocallyCompactSpace (sp11) :=
  propLogic12 _ _ fact259 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1182 : ¬(PrespectralSpace (sp11)) :=
  propLogic40 _ _ fact261 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1183 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic40 _ _ fact263 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1184 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic40 _ _ fact265 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1185 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2437 : Nonempty (sp34) := condition1168
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1186 : ¬(Finite (sp11)) :=
  propLogic40 _ _ fact267 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1187 : ¬(Countable (sp11)) :=
  propLogic40 _ _ fact269 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1188 : FirstCountableTopology (sp11) :=
  propLogic12 _ _ fact271 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1189 : ¬(SecondCountableTopology (sp11)) :=
  propLogic40 _ _ fact273 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1190 : BaireSpace (sp11) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1191 : T0Space (sp11) :=
  propLogic12 _ _ fact276 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1192 : TopologyByExample.TDSpace (sp62) :=
  propLogic14 _ _ _ Shared03.fact904 Shared01.fact186 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1193 : T1Space (sp62) :=
  propLogic14 _ _ _ Shared03.fact903 Shared03.fact1025 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1194 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h2456 : Nonempty TopologyByExample.Telophase := condition254
  have _h2457 : Nonempty (WithDiscreteTopology ℝ) := condition255
  propLogic48 _ _ _ Shared02.fact1038 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1195 : ¬(T2Space (sp62)) :=
  have _h2460 : Nonempty TopologyByExample.Telophase := condition254
  have _h2461 : Nonempty (WithDiscreteTopology ℝ) := condition255
  propLogic46 _ _ _ Shared02.fact1043 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1196 : TopologyByExample.SoberSpace (sp62) :=
  propLogic14 _ _ _ Shared03.fact930 Shared01.fact184 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1197 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic4 _ _ fact1196 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp62)))
private theorem fact1198 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h2468 : Nonempty TopologyByExample.Telophase := condition254
  have _h2469 : Nonempty (WithDiscreteTopology ℝ) := condition255
  propLogic46 _ _ _ Shared03.fact905 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1199 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h2472 : Nonempty TopologyByExample.Telophase := condition254
  have _h2473 : Nonempty (WithDiscreteTopology ℝ) := condition255
  propLogic49 _ _ _ _ _ Shared03.fact927 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1200 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h2476 : Nonempty TopologyByExample.Telophase := condition254
  have _h2477 : Nonempty (WithDiscreteTopology ℝ) := condition255
  propLogic46 _ _ _ Shared03.fact896 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1201 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h2480 : Nonempty TopologyByExample.Telophase := condition254
  have _h2481 : Nonempty (WithDiscreteTopology ℝ) := condition255
  propLogic46 _ _ _ Shared03.fact906 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1202 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2484 : Nonempty TopologyByExample.Telophase := condition254
  have _h2485 : Nonempty (WithDiscreteTopology ℝ) := condition255
  propLogic46 _ _ _ Shared02.fact1045 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1203 : ¬(Finite (sp62)) :=
  have _h2488 : Nonempty TopologyByExample.Telophase := condition254
  have _h2489 : Nonempty (WithDiscreteTopology ℝ) := condition255
  propLogic50 _ _ _ Shared03.fact995 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1204 : BaireSpace (sp62) :=
  have _h2492 : Nonempty TopologyByExample.Telophase := condition254
  have _h2493 : Nonempty (WithDiscreteTopology ℝ) := condition255
  propLogic43 _ _ _ _ _ _ _ Shared03.fact898 Shared03.fact1001 Shared01.fact187 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1205 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic58 _ _ _ Shared03.fact932 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1206 : ¬(T1Space (sp24)) :=
  propLogic60 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1207 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic60 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1208 : ¬(T2Space (sp24)) :=
  propLogic60 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1209 : TopologyByExample.DSpace (sp24) :=
  propLogic68 _ _ _ Shared03.fact102 Shared03.fact917 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1210 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic68 _ _ _ Shared03.fact144 Shared03.fact939 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1211 : TopologyByExample.SoberSpace (sp24) :=
  propLogic68 _ _ _ Shared03.fact128 Shared03.fact931 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1212 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic58 _ _ _ Shared03.fact894 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1213 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic58 _ _ _ Shared03.fact928 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1214 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic58 _ _ _ Shared03.fact897 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1215 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic58 _ _ _ Shared03.fact907 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1216 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic68 _ _ _ Shared03.fact99 Shared03.fact915 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1217 : CompactSpace (sp24) :=
  propLogic68 _ _ _ Shared03.fact90 Shared03.fact911 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1218 : LocallyCompactSpace (sp24) :=
  propLogic68 _ _ _ Shared03.fact117 Shared03.fact926 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1219 : ¬(PrespectralSpace (sp24)) :=
  propLogic58 _ _ _ Shared03.fact912 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1220 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic58 _ _ _ Shared03.fact909 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1221 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic60 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1222 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic60 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1223 : ¬(Finite (sp24)) :=
  propLogic60 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1224 : ¬(Countable (sp24)) :=
  propLogic60 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1225 : FirstCountableTopology (sp24) :=
  propLogic68 _ _ _ Shared03.fact109 Shared03.fact922 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1226 : ¬(SecondCountableTopology (sp24)) :=
  propLogic60 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1227 : BaireSpace (sp24) :=
  propLogic68 _ _ _ Shared03.fact83 Shared03.fact902 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1228 : T0Space (sp24) :=
  propLogic68 _ _ _ Shared03.fact135 Shared03.fact934 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1229 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic60 _ _ _ Shared03.fact413 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1230 : ¬(T1Space (sp44)) :=
  propLogic60 _ _ _ Shared03.fact935 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1231 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic60 _ _ _ Shared03.fact924 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1232 : ¬(T2Space (sp44)) :=
  propLogic60 _ _ _ Shared03.fact937 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1233 : TopologyByExample.DSpace (sp44) :=
  propLogic68 _ _ _ Shared03.fact899 Shared00.fact583 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1234 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic68 _ _ _ Shared03.fact901 Shared00.fact607 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1235 : TopologyByExample.SoberSpace (sp44) :=
  propLogic68 _ _ _ Shared03.fact900 Shared00.fact599 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1236 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic60 _ _ _ Shared03.fact892 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1237 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic68 _ _ _ Shared01.fact851 Shared00.fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1238 : TopologyByExample.BSpace (sp44) :=
  propLogic68 _ _ _ Shared03.fact397 Shared00.fact557 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1239 : TopologyByExample.CSpace (sp44) :=
  propLogic68 _ _ _ Shared03.fact402 Shared00.fact570 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1240 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic68 _ _ _ Shared03.fact404 Shared00.fact578 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1241 : ¬(CompactSpace (sp44)) :=
  propLogic58 _ _ _ Shared00.fact574 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1242 : LocallyCompactSpace (sp44) :=
  propLogic68 _ _ _ Shared03.fact403 Shared00.fact590 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1243 : PrespectralSpace (sp44) :=
  propLogic68 _ _ _ Shared03.fact398 Shared00.fact576 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1244 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic58 _ _ _ Shared00.fact571 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1245 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic58 _ _ _ Shared00.fact592 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1246 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic60 _ _ _ Shared02.fact690 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1247 : ¬(Finite (sp44)) :=
  propLogic60 _ _ _ Shared03.fact923 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1248 : ¬(Countable (sp44)) :=
  propLogic58 _ _ _ Shared00.fact580 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1249 : FirstCountableTopology (sp44) :=
  propLogic68 _ _ _ Shared03.fact921 Shared00.fact587 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1250 : ¬(SecondCountableTopology (sp44)) :=
  propLogic58 _ _ _ Shared00.fact596 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1251 : BaireSpace (sp44) :=
  propLogic68 _ _ _ Shared00.fact172 Shared00.fact567 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1252 : T0Space (sp44) :=
  propLogic68 _ _ _ Shared03.fact417 Shared00.fact603 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact1253 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic40 _ _ fact423 («conditional_rule.closed-extension-t-d» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1254 : Nonempty (sp40) := by
  have h2596 : Nonempty (sp58) := condition444
  let : Nonempty (sp58) := h2596
  have h2597 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2597
  have h2595 : Nonempty (sp40) := inferInstance
  exact h2595
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1255 : Nonempty (sp4) := by
  have h2598 : Nonempty (sp40) := condition1254
  let : Nonempty (sp40) := h2598
  have h2594 : Nonempty (sp4) := inferInstance
  exact h2594
private theorem fact1256 : ¬(T1Space (sp0)) :=
  have _h2599 : Nonempty (sp4) := condition1255
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp4)))
private theorem fact1257 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2602 : Nonempty (sp4) := condition1255
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp4)))
private theorem fact1258 : ¬(T2Space (sp0)) :=
  have _h2605 : Nonempty (sp4) := condition1255
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp4)))
private theorem fact1259 : TopologyByExample.DSpace (sp0) :=
  propLogic12 _ _ fact428 («conditional_rule.closed-extension-d-space» (X := (sp4)))
private theorem fact1260 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic40 _ _ fact429 («conditional_rule.closed-extension-well-filtered» (X := (sp4)))
private theorem fact1261 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic40 _ _ fact430 («conditional_rule.closed-extension-sober» (X := (sp4)))
private theorem fact1262 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic92 _ _ fact431 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp4)))
private theorem fact1263 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic93 _ _ _ fact432 («conditional_rule.closed-extension-scott» (X := (sp4)))
private theorem fact1264 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic40 _ _ fact433 («conditional_rule.closed-extension-b-space» (X := (sp4)))
private theorem fact1265 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic40 _ _ fact434 («conditional_rule.closed-extension-c-space» (X := (sp4)))
private theorem fact1266 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic12 _ _ fact436 («conditional_rule.closed-extension-core-compact» (X := (sp4)))
private theorem fact1267 : CompactSpace (sp0) :=
  propLogic12 _ _ fact438 («conditional_rule.closed-extension-compact» (X := (sp4)))
private theorem fact1268 : LocallyCompactSpace (sp0) :=
  propLogic12 _ _ fact440 («conditional_rule.closed-extension-locally-compact» (X := (sp4)))
private theorem fact1269 : PrespectralSpace (sp0) :=
  propLogic12 _ _ fact442 («conditional_rule.closed-extension-compact-open-basis» (X := (sp4)))
private theorem fact1270 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic40 _ _ fact447 («conditional_rule.closed-extension-coherent» (X := (sp4)))
private theorem fact1271 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic40 _ _ fact449 («conditional_rule.closed-extension-noetherian» (X := (sp4)))
private theorem fact1272 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2634 : Nonempty (sp4) := condition1255
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp4)))
private theorem fact1273 : ¬(Finite (sp0)) :=
  propLogic40 _ _ fact451 («conditional_rule.closed-extension-finite» (X := (sp4)))
private theorem fact1274 : ¬(Countable (sp0)) :=
  propLogic40 _ _ fact453 («conditional_rule.closed-extension-countable» (X := (sp4)))
private theorem fact1275 : FirstCountableTopology (sp0) :=
  propLogic12 _ _ fact455 («conditional_rule.closed-extension-first-countable» (X := (sp4)))
private theorem fact1276 : ¬(SecondCountableTopology (sp0)) :=
  propLogic40 _ _ fact457 («conditional_rule.closed-extension-second-countable» (X := (sp4)))
private theorem fact1277 : BaireSpace (sp0) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp4)))
private theorem fact1278 : T0Space (sp0) :=
  propLogic12 _ _ fact460 («conditional_rule.closed-extension-t0» (X := (sp4)))
private theorem fact1279 : TopologyByExample.TDSpace (sp6) :=
  propLogic12 _ _ fact461 («conditional_rule.closed-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1280 : Nonempty (sp28) := by
  have h2652 : Nonempty (sp58) := condition444
  let : Nonempty (sp58) := h2652
  have h2651 : Nonempty (sp28) := inferInstance
  exact h2651
private theorem fact1281 : ¬(T1Space (sp6)) :=
  have _h2653 : Nonempty (sp28) := condition1280
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp28)))
private theorem fact1282 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2656 : Nonempty (sp28) := condition1280
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp28)))
private theorem fact1283 : ¬(T2Space (sp6)) :=
  have _h2659 : Nonempty (sp28) := condition1280
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp28)))
private theorem fact1284 : TopologyByExample.DSpace (sp6) :=
  propLogic12 _ _ fact465 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1285 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic40 _ _ fact466 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1286 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic40 _ _ fact467 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1287 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic92 _ _ fact468 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1288 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic93 _ _ _ fact469 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1289 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic40 _ _ fact470 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1290 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic40 _ _ fact471 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1291 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic12 _ _ fact472 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1292 : CompactSpace (sp6) :=
  propLogic12 _ _ fact473 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1293 : LocallyCompactSpace (sp6) :=
  propLogic12 _ _ fact474 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1294 : PrespectralSpace (sp6) :=
  propLogic12 _ _ fact475 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1295 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic40 _ _ fact476 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1296 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic40 _ _ fact477 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1297 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2688 : Nonempty (sp28) := condition1280
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact1298 : ¬(Finite (sp6)) :=
  propLogic40 _ _ fact479 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1299 : ¬(Countable (sp6)) :=
  propLogic40 _ _ fact480 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1300 : FirstCountableTopology (sp6) :=
  propLogic12 _ _ fact481 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1301 : ¬(SecondCountableTopology (sp6)) :=
  propLogic40 _ _ fact482 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1302 : BaireSpace (sp6) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1303 : T0Space (sp6) :=
  propLogic12 _ _ fact484 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1304 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic90 _ _ _ Shared02.fact462 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1305 : ¬(T1Space (sp16)) :=
  propLogic91 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1306 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic91 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1307 : ¬(T2Space (sp16)) :=
  propLogic91 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1308 : TopologyByExample.DSpace (sp16) :=
  propLogic89 _ _ _ Shared03.fact102 Shared02.fact452 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1309 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic89 _ _ _ Shared03.fact144 Shared02.fact464 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1310 : TopologyByExample.SoberSpace (sp16) :=
  propLogic89 _ _ _ Shared03.fact128 Shared02.fact461 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1311 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic90 _ _ _ Shared02.fact434 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1312 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic90 _ _ _ Shared02.fact460 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1313 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic90 _ _ _ Shared02.fact437 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1314 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic90 _ _ _ Shared02.fact443 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1315 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic89 _ _ _ Shared03.fact99 Shared02.fact451 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1316 : CompactSpace (sp16) :=
  propLogic89 _ _ _ Shared03.fact90 Shared02.fact447 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1317 : LocallyCompactSpace (sp16) :=
  propLogic89 _ _ _ Shared03.fact117 Shared02.fact458 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1318 : PrespectralSpace (sp16) :=
  propLogic89 _ _ _ Shared03.fact94 Shared02.fact449 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1319 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic90 _ _ _ Shared02.fact444 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1320 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic91 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1321 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic91 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1322 : ¬(Finite (sp16)) :=
  propLogic91 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1323 : ¬(Countable (sp16)) :=
  propLogic91 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1324 : FirstCountableTopology (sp16) :=
  propLogic89 _ _ _ Shared03.fact109 Shared02.fact457 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1325 : ¬(SecondCountableTopology (sp16)) :=
  propLogic91 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1326 : BaireSpace (sp16) :=
  propLogic89 _ _ _ Shared03.fact83 Shared02.fact442 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1327 : T0Space (sp16) :=
  propLogic89 _ _ _ Shared03.fact135 Shared02.fact463 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1328 : TopologyByExample.TDSpace (sp40) :=
  propLogic15 _ _ _ Shared03.fact134 Shared03.fact474 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1329 : ¬(T1Space (sp40)) :=
  have _h2753 : Nonempty (sp58) := condition444
  have _h2754 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic60 _ _ _ Shared03.fact138 («conditional_rule.product-t1» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1330 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h2757 : Nonempty (sp58) := condition444
  have _h2758 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic57 _ _ _ Shared03.fact459 («conditional_rule.product-kc-space-factors» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1331 : ¬(T2Space (sp40)) :=
  have _h2761 : Nonempty (sp58) := condition444
  have _h2762 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact480 («conditional_rule.product-t2» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1332 : TopologyByExample.SoberSpace (sp40) :=
  propLogic15 _ _ _ Shared03.fact128 Shared03.fact432 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1333 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic4 _ _ fact1332 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp40)))
private theorem fact1334 : ¬(AlexandrovDiscrete (sp40)) :=
  have _h2769 : Nonempty (sp58) := condition444
  have _h2770 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact422 («conditional_rule.product-alexandrov» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1335 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  have _h2773 : Nonempty (sp58) := condition444
  have _h2774 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic61 _ _ _ _ _ Shared03.fact464 («conditional_rule.product-scott-transfers» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1336 : ¬(TopologyByExample.BSpace (sp40)) :=
  have _h2777 : Nonempty (sp58) := condition444
  have _h2778 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact427 («conditional_rule.product-b-space» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1337 : ¬(TopologyByExample.CSpace (sp40)) :=
  have _h2781 : Nonempty (sp58) := condition444
  have _h2782 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact426 («conditional_rule.product-c-space» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1338 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h2785 : Nonempty (sp58) := condition444
  have _h2786 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact420 («conditional_rule.product-zero-dimensional» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1339 : ¬(Finite (sp40)) :=
  have _h2789 : Nonempty (sp58) := condition444
  have _h2790 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic58 _ _ _ Shared03.fact453 («conditional_rule.product-finite» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1340 : BaireSpace (sp40) :=
  have _h2793 : Nonempty (sp58) := condition444
  have _h2794 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition445
  propLogic63 _ _ _ _ _ _ _ Shared03.fact83 Shared03.fact431 Shared03.fact433 («conditional_rule.product-baire-transfers» (X := (sp58)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1341 : TopologyByExample.TDSpace (sp56) :=
  propLogic68 _ _ _ fact488 Shared03.fact474 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1342 : T1Space (sp56) :=
  propLogic68 _ _ _ fact487 Shared03.fact419 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1343 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic58 _ _ _ Shared03.fact459 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1344 : ¬(T2Space (sp56)) :=
  propLogic58 _ _ _ Shared03.fact480 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1345 : TopologyByExample.DSpace (sp56) :=
  propLogic68 _ _ _ fact493 Shared03.fact768 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1346 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact803 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1347 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic68 _ _ _ fact1346 Shared03.fact433 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1348 : TopologyByExample.SoberSpace (sp56) :=
  propLogic68 _ _ _ fact523 Shared03.fact432 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1349 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic58 _ _ _ Shared03.fact422 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1350 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic58 _ _ _ Shared03.fact464 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1351 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic58 _ _ _ Shared03.fact427 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1352 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic58 _ _ _ Shared03.fact426 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1353 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic68 _ _ _ fact514 Shared03.fact447 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1354 : CompactSpace (sp56) :=
  propLogic68 _ _ _ fact510 Shared03.fact439 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1355 : LocallyCompactSpace (sp56) :=
  propLogic68 _ _ _ fact513 Shared03.fact431 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1356 : PrespectralSpace (sp56) :=
  propLogic68 _ _ _ fact520 Shared03.fact430 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1357 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic58 _ _ _ Shared03.fact436 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1358 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic58 _ _ _ Shared03.fact462 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1359 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic58 _ _ _ Shared03.fact420 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1360 : ¬(Finite (sp56)) :=
  propLogic58 _ _ _ Shared03.fact453 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1361 : ¬(Countable (sp56)) :=
  propLogic58 _ _ _ Shared03.fact449 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1362 : FirstCountableTopology (sp56) :=
  propLogic68 _ _ _ fact524 Shared03.fact457 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1363 : ¬(SecondCountableTopology (sp56)) :=
  propLogic60 _ _ _ fact498 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1364 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic4 _ _ fact510 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1365 : BaireSpace TopologyByExample.DoubleArrow :=
  propLogic14 _ _ _ fact1364 fact512 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1366 : BaireSpace (sp56) :=
  propLogic68 _ _ _ fact1365 Shared02.fact440 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1367 : T0Space (sp56) :=
  propLogic68 _ _ _ fact535 Shared03.fact476 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1368 : ¬(T1Space (sp38)) :=
  have _h2852 : Nonempty (sp58) := condition444
  have _h2853 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic60 _ _ _ Shared03.fact138 («conditional_rule.product-t1» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1369 : ¬(T1Space (sp9)) :=
  propLogic90 _ _ _ fact1368 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1370 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h2858 : Nonempty (sp58) := condition444
  have _h2859 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic96 _ _ _ Shared03.fact116 («conditional_rule.product-kc-space-factors» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1371 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic90 _ _ _ fact1370 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1372 : ¬(T2Space (sp38)) :=
  have _h2864 : Nonempty (sp58) := condition444
  have _h2865 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic60 _ _ _ Shared03.fact140 («conditional_rule.product-t2» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1373 : ¬(T2Space (sp9)) :=
  propLogic90 _ _ _ fact1372 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1374 : TopologyByExample.DSpace (sp9) :=
  propLogic89 _ _ _ Shared00.fact1110 fact548 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1375 : TopologyByExample.SoberSpace (sp38) :=
  propLogic15 _ _ _ Shared03.fact128 Shared03.fact492 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1376 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic4 _ _ fact1375 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp38)))
private theorem fact1377 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic89 _ _ _ Shared03.fact572 fact1376 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1378 : TopologyByExample.SoberSpace (sp9) :=
  propLogic89 _ _ _ Shared03.fact571 fact1375 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1379 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h2880 : Nonempty (sp58) := condition444
  have _h2881 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic60 _ _ _ Shared03.fact145 («conditional_rule.product-zero-dimensional» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1380 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic90 _ _ _ fact1379 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1381 : ¬(Finite (sp38)) :=
  have _h2886 : Nonempty (sp58) := condition444
  have _h2887 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic60 _ _ _ Shared03.fact104 («conditional_rule.product-finite» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1382 : ¬(Finite (sp9)) :=
  propLogic90 _ _ _ fact1381 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1383 : BaireSpace (sp38) :=
  have _h2892 : Nonempty (sp58) := condition444
  have _h2893 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition568
  propLogic63 _ _ _ _ _ _ _ Shared03.fact83 Shared03.fact489 Shared03.fact493 («conditional_rule.product-baire-transfers» (X := (sp58)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1384 : BaireSpace (sp9) :=
  propLogic89 _ _ _ Shared03.fact1193 fact1383 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1385 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic58 _ _ _ Shared02.fact682 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1386 : ¬(T1Space (sp21)) :=
  propLogic60 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1387 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic60 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1388 : ¬(T2Space (sp21)) :=
  propLogic60 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1389 : TopologyByExample.DSpace (sp21) :=
  propLogic68 _ _ _ Shared03.fact102 Shared02.fact667 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1390 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic68 _ _ _ Shared03.fact144 Shared02.fact688 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1391 : TopologyByExample.SoberSpace (sp21) :=
  propLogic68 _ _ _ Shared03.fact128 Shared02.fact681 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1392 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic58 _ _ _ Shared02.fact646 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1393 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic68 _ _ _ Shared03.fact121 Shared02.fact677 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1394 : TopologyByExample.BSpace (sp21) :=
  propLogic68 _ _ _ Shared03.fact76 Shared02.fact649 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1395 : TopologyByExample.CSpace (sp21) :=
  propLogic68 _ _ _ Shared03.fact86 Shared02.fact654 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1396 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic68 _ _ _ Shared03.fact99 Shared02.fact663 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1397 : CompactSpace (sp21) :=
  propLogic68 _ _ _ Shared03.fact90 Shared02.fact658 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1398 : LocallyCompactSpace (sp21) :=
  propLogic68 _ _ _ Shared03.fact117 Shared02.fact674 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1399 : PrespectralSpace (sp21) :=
  propLogic68 _ _ _ Shared03.fact94 Shared02.fact660 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1400 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic58 _ _ _ Shared02.fact656 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1401 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic60 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1402 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic60 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1403 : ¬(Finite (sp21)) :=
  propLogic60 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1404 : ¬(Countable (sp21)) :=
  propLogic60 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1405 : FirstCountableTopology (sp21) :=
  propLogic68 _ _ _ Shared03.fact109 Shared02.fact671 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1406 : ¬(SecondCountableTopology (sp21)) :=
  propLogic60 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1407 : BaireSpace (sp21) :=
  propLogic68 _ _ _ Shared03.fact83 Shared02.fact652 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1408 : T0Space (sp21) :=
  propLogic68 _ _ _ Shared03.fact135 Shared02.fact684 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1409 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic90 _ _ _ Shared03.fact589 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1410 : ¬(T1Space (sp7)) :=
  propLogic91 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1411 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic91 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1412 : ¬(T2Space (sp7)) :=
  propLogic91 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1413 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic90 _ _ _ Shared03.fact582 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1414 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic90 _ _ _ Shared03.fact591 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1415 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic90 _ _ _ Shared03.fact588 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1416 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic90 _ _ _ Shared03.fact564 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1417 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic90 _ _ _ Shared03.fact587 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1418 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic90 _ _ _ Shared03.fact567 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1419 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic90 _ _ _ Shared03.fact574 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1420 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic89 _ _ _ Shared03.fact99 Shared03.fact581 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1421 : CompactSpace (sp7) :=
  propLogic89 _ _ _ Shared03.fact90 Shared03.fact578 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1422 : LocallyCompactSpace (sp7) :=
  propLogic89 _ _ _ Shared03.fact117 Shared03.fact586 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1423 : PrespectralSpace (sp7) :=
  propLogic89 _ _ _ Shared03.fact94 Shared03.fact579 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1424 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic89 _ _ _ Shared03.fact87 Shared03.fact576 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1425 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic91 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1426 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic91 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1427 : ¬(Finite (sp7)) :=
  propLogic91 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1428 : ¬(Countable (sp7)) :=
  propLogic91 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1429 : FirstCountableTopology (sp7) :=
  propLogic89 _ _ _ Shared03.fact109 Shared03.fact585 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1430 : ¬(SecondCountableTopology (sp7)) :=
  propLogic91 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1431 : BaireSpace (sp7) :=
  propLogic89 _ _ _ Shared03.fact83 Shared03.fact573 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1432 : T0Space (sp7) :=
  propLogic89 _ _ _ Shared03.fact135 Shared03.fact590 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1433 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic40 _ _ fact740 («conditional_rule.closed-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1434 : Nonempty (sp31) := by
  have h2996 : Nonempty (sp58) := condition444
  let : Nonempty (sp58) := h2996
  have h2995 : Nonempty (sp31) := inferInstance
  exact h2995
private theorem fact1435 : ¬(T1Space (sp8)) :=
  have _h2997 : Nonempty (sp31) := condition1434
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1436 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h3000 : Nonempty (sp31) := condition1434
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1437 : ¬(T2Space (sp8)) :=
  have _h3003 : Nonempty (sp31) := condition1434
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1438 : TopologyByExample.DSpace (sp8) :=
  propLogic12 _ _ fact744 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1439 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic40 _ _ fact745 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1440 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic40 _ _ fact746 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1441 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic92 _ _ fact747 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1442 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic93 _ _ _ fact748 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1443 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic40 _ _ fact749 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1444 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic40 _ _ fact750 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1445 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic12 _ _ fact751 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1446 : CompactSpace (sp8) :=
  propLogic12 _ _ fact752 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1447 : LocallyCompactSpace (sp8) :=
  propLogic12 _ _ fact753 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1448 : PrespectralSpace (sp8) :=
  propLogic12 _ _ fact754 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1449 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic12 _ _ fact755 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1450 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic40 _ _ fact756 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1451 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h3032 : Nonempty (sp31) := condition1434
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1452 : ¬(Finite (sp8)) :=
  propLogic40 _ _ fact758 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1453 : ¬(Countable (sp8)) :=
  propLogic40 _ _ fact759 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1454 : FirstCountableTopology (sp8) :=
  propLogic12 _ _ fact760 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1455 : ¬(SecondCountableTopology (sp8)) :=
  propLogic40 _ _ fact761 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1456 : BaireSpace (sp8) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1457 : T0Space (sp8) :=
  propLogic12 _ _ fact763 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1458 : TopologyByExample.TDSpace (sp33) :=
  propLogic12 _ _ fact764 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1459 : Nonempty (sp52) := by
  have h3050 : Nonempty (sp58) := condition444
  let : Nonempty (sp58) := h3050
  have h3049 : Nonempty (sp52) := inferInstance
  exact h3049
private theorem fact1460 : ¬(T1Space (sp33)) :=
  have _h3051 : Nonempty (sp52) := condition1459
  propLogic42 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1461 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h3054 : Nonempty (sp52) := condition1459
  propLogic42 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1462 : ¬(T2Space (sp33)) :=
  have _h3057 : Nonempty (sp52) := condition1459
  propLogic42 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1463 : TopologyByExample.DSpace (sp33) :=
  propLogic12 _ _ fact768 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1464 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic40 _ _ fact769 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1465 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic40 _ _ fact770 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1466 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic92 _ _ fact771 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1467 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic93 _ _ _ fact772 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1468 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic40 _ _ fact773 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1469 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic40 _ _ fact774 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1470 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic12 _ _ fact775 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1471 : CompactSpace (sp33) :=
  propLogic12 _ _ fact776 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1472 : LocallyCompactSpace (sp33) :=
  propLogic12 _ _ fact777 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1473 : PrespectralSpace (sp33) :=
  propLogic12 _ _ fact778 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1474 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic12 _ _ fact779 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1475 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic40 _ _ fact780 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1476 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h3086 : Nonempty (sp52) := condition1459
  propLogic42 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1477 : ¬(Finite (sp33)) :=
  propLogic40 _ _ fact782 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1478 : ¬(Countable (sp33)) :=
  propLogic40 _ _ fact783 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1479 : FirstCountableTopology (sp33) :=
  propLogic12 _ _ fact784 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1480 : ¬(SecondCountableTopology (sp33)) :=
  propLogic40 _ _ fact785 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1481 : BaireSpace (sp33) :=
  propLogic30 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1482 : T0Space (sp33) :=
  propLogic12 _ _ fact787 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1483 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic58 _ _ _ Shared03.fact1212 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1484 : ¬(T1Space (sp14)) :=
  propLogic60 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1485 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic60 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1486 : ¬(T2Space (sp14)) :=
  propLogic60 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1487 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic58 _ _ _ Shared03.fact1203 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1488 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic58 _ _ _ Shared03.fact1216 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1489 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic58 _ _ _ Shared03.fact1211 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1490 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic58 _ _ _ Shared03.fact1191 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1491 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic68 _ _ _ Shared03.fact121 Shared03.fact1209 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1492 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic58 _ _ _ Shared03.fact1192 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1493 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic58 _ _ _ Shared03.fact1195 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1494 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic68 _ _ _ Shared03.fact99 Shared03.fact1202 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1495 : CompactSpace (sp14) :=
  propLogic68 _ _ _ Shared03.fact90 Shared03.fact1200 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1496 : LocallyCompactSpace (sp14) :=
  propLogic68 _ _ _ Shared03.fact117 Shared03.fact1207 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1497 : PrespectralSpace (sp14) :=
  propLogic68 _ _ _ Shared03.fact94 Shared03.fact1201 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1498 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic68 _ _ _ Shared03.fact87 Shared03.fact1198 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1499 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic60 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1500 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic60 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1501 : ¬(Finite (sp14)) :=
  propLogic60 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1502 : ¬(Countable (sp14)) :=
  propLogic60 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1503 : FirstCountableTopology (sp14) :=
  propLogic68 _ _ _ Shared03.fact109 Shared03.fact1205 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1504 : ¬(SecondCountableTopology (sp14)) :=
  propLogic60 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1505 : BaireSpace (sp14) :=
  propLogic68 _ _ _ Shared03.fact83 Shared03.fact1194 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1506 : T0Space (sp14) :=
  propLogic68 _ _ _ Shared03.fact135 Shared03.fact1213 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1507 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic50 _ _ _ Shared03.fact561 («conditional_rule.sum-t-d» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1508 : ¬(T1Space (sp39)) :=
  propLogic46 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1509 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic46 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1510 : ¬(T2Space (sp39)) :=
  propLogic46 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1511 : TopologyByExample.DSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact102 Shared00.fact1110 («conditional_rule.sum-d-space» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1512 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact144 Shared03.fact572 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1513 : TopologyByExample.SoberSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact128 Shared03.fact571 («conditional_rule.sum-sober» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1514 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic50 _ _ _ Shared03.fact562 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1515 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact121 Shared03.fact1208 («conditional_rule.sum-scott» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1516 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic50 _ _ _ Shared03.fact566 («conditional_rule.sum-b-space» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1517 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic50 _ _ _ Shared03.fact565 («conditional_rule.sum-c-space» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1518 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact99 Shared03.fact580 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1519 : CompactSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact90 Shared03.fact577 («conditional_rule.sum-compact» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1520 : LocallyCompactSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact117 Shared03.fact570 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1521 : PrespectralSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact94 Shared03.fact569 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1522 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact87 Shared03.fact1196 («conditional_rule.sum-coherent» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1523 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic46 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1524 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic46 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1525 : ¬(Finite (sp39)) :=
  propLogic46 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1526 : ¬(Countable (sp39)) :=
  propLogic46 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1527 : FirstCountableTopology (sp39) :=
  propLogic66 _ _ _ Shared03.fact109 Shared03.fact584 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1528 : ¬(SecondCountableTopology (sp39)) :=
  propLogic46 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1529 : BaireSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact83 Shared03.fact1193 («conditional_rule.sum-baire» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1530 : T0Space (sp39) :=
  propLogic66 _ _ _ Shared03.fact135 Shared03.fact560 («conditional_rule.sum-t0» (X := (sp58)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1531 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic90 _ _ _ Shared00.fact392 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1532 : ¬(T1Space (sp10)) :=
  propLogic91 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1533 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic91 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1534 : ¬(T2Space (sp10)) :=
  propLogic91 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1535 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic90 _ _ _ Shared00.fact376 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1536 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic90 _ _ _ Shared00.fact398 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1537 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic90 _ _ _ Shared00.fact391 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1538 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic90 _ _ _ Shared00.fact354 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1539 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic90 _ _ _ Shared00.fact387 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1540 : TopologyByExample.BSpace (sp10) :=
  propLogic89 _ _ _ Shared03.fact76 Shared00.fact357 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1541 : TopologyByExample.CSpace (sp10) :=
  propLogic89 _ _ _ Shared03.fact86 Shared00.fact361 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1542 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic89 _ _ _ Shared03.fact99 Shared00.fact371 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1543 : CompactSpace (sp10) :=
  propLogic89 _ _ _ Shared03.fact90 Shared00.fact366 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1544 : LocallyCompactSpace (sp10) :=
  propLogic89 _ _ _ Shared03.fact117 Shared00.fact386 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1545 : PrespectralSpace (sp10) :=
  propLogic89 _ _ _ Shared03.fact94 Shared00.fact368 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1546 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic89 _ _ _ Shared03.fact87 Shared00.fact364 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1547 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic91 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1548 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic91 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1549 : ¬(Finite (sp10)) :=
  propLogic91 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1550 : ¬(Countable (sp10)) :=
  propLogic91 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1551 : FirstCountableTopology (sp10) :=
  propLogic89 _ _ _ Shared03.fact109 Shared00.fact381 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1552 : ¬(SecondCountableTopology (sp10)) :=
  propLogic91 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1553 : BaireSpace (sp10) :=
  propLogic89 _ _ _ Shared03.fact83 Shared00.fact359 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1554 : T0Space (sp10) :=
  propLogic89 _ _ _ Shared03.fact135 Shared00.fact393 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1555 : TopologyByExample.TDSpace (sp36) :=
  propLogic68 _ _ _ Shared03.fact134 Shared03.fact473 («conditional_rule.sum-t-d» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1556 : ¬(T1Space (sp36)) :=
  propLogic58 _ _ _ Shared03.fact478 («conditional_rule.sum-t1» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1557 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic58 _ _ _ Shared03.fact514 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1558 : ¬(T2Space (sp36)) :=
  propLogic58 _ _ _ Shared03.fact527 («conditional_rule.sum-t2» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1559 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic58 _ _ _ Shared03.fact451 («conditional_rule.sum-d-space» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1560 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic58 _ _ _ Shared03.fact470 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1561 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic58 _ _ _ Shared03.fact471 («conditional_rule.sum-sober» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1562 : AlexandrovDiscrete (sp36) :=
  propLogic68 _ _ _ fact622 Shared03.fact444 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1563 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic58 _ _ _ Shared03.fact509 («conditional_rule.sum-scott» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1564 : TopologyByExample.BSpace (sp36) :=
  propLogic68 _ _ _ Shared03.fact76 Shared03.fact486 («conditional_rule.sum-b-space» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1565 : TopologyByExample.CSpace (sp36) :=
  propLogic68 _ _ _ Shared03.fact86 Shared03.fact496 («conditional_rule.sum-c-space» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1566 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic68 _ _ _ Shared03.fact99 Shared03.fact446 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1567 : CompactSpace (sp36) :=
  propLogic68 _ _ _ Shared03.fact90 Shared03.fact438 («conditional_rule.sum-compact» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1568 : LocallyCompactSpace (sp36) :=
  propLogic68 _ _ _ Shared03.fact117 Shared03.fact445 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1569 : PrespectralSpace (sp36) :=
  propLogic68 _ _ _ Shared03.fact94 Shared03.fact442 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1570 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic68 _ _ _ Shared03.fact87 Shared02.fact5 («conditional_rule.sum-coherent» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1571 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic60 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1572 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic58 _ _ _ Shared03.fact535 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1573 : ¬(Finite (sp36)) :=
  propLogic58 _ _ _ Shared03.fact510 («conditional_rule.sum-finite» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1574 : ¬(Countable (sp36)) :=
  propLogic58 _ _ _ Shared03.fact506 («conditional_rule.sum-countable» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1575 : FirstCountableTopology (sp36) :=
  propLogic68 _ _ _ Shared03.fact109 Shared03.fact455 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1576 : ¬(SecondCountableTopology (sp36)) :=
  propLogic58 _ _ _ Shared03.fact467 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1577 : BaireSpace (sp36) :=
  propLogic68 _ _ _ Shared03.fact83 Shared03.fact429 («conditional_rule.sum-baire» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1578 : T0Space (sp36) :=
  propLogic68 _ _ _ Shared03.fact135 Shared03.fact469 («conditional_rule.sum-t0» (X := (sp58)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1579 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic58 _ _ _ Shared03.fact413 («conditional_rule.sum-t-d» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1580 : ¬(T1Space (sp42)) :=
  propLogic60 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1581 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic60 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1582 : ¬(T2Space (sp42)) :=
  propLogic60 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1583 : TopologyByExample.DSpace (sp42) :=
  propLogic68 _ _ _ Shared03.fact102 Shared03.fact899 («conditional_rule.sum-d-space» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1584 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic68 _ _ _ Shared03.fact144 Shared03.fact901 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1585 : TopologyByExample.SoberSpace (sp42) :=
  propLogic68 _ _ _ Shared03.fact128 Shared03.fact900 («conditional_rule.sum-sober» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1586 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic58 _ _ _ Shared03.fact892 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1587 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic68 _ _ _ Shared03.fact121 Shared01.fact851 («conditional_rule.sum-scott» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1588 : TopologyByExample.BSpace (sp42) :=
  propLogic68 _ _ _ Shared03.fact76 Shared03.fact397 («conditional_rule.sum-b-space» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1589 : TopologyByExample.CSpace (sp42) :=
  propLogic68 _ _ _ Shared03.fact86 Shared03.fact402 («conditional_rule.sum-c-space» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1590 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic68 _ _ _ Shared03.fact99 Shared03.fact404 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1591 : CompactSpace (sp42) :=
  propLogic68 _ _ _ Shared03.fact90 Shared03.fact394 («conditional_rule.sum-compact» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1592 : LocallyCompactSpace (sp42) :=
  propLogic68 _ _ _ Shared03.fact117 Shared03.fact403 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1593 : PrespectralSpace (sp42) :=
  propLogic68 _ _ _ Shared03.fact94 Shared03.fact398 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1594 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic68 _ _ _ Shared03.fact87 Shared02.fact276 («conditional_rule.sum-coherent» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1595 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic60 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1596 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic60 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1597 : ¬(Finite (sp42)) :=
  propLogic60 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1598 : ¬(Countable (sp42)) :=
  propLogic60 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1599 : FirstCountableTopology (sp42) :=
  propLogic68 _ _ _ Shared03.fact109 Shared03.fact921 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1600 : ¬(SecondCountableTopology (sp42)) :=
  propLogic60 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1601 : BaireSpace (sp42) :=
  propLogic68 _ _ _ Shared03.fact83 Shared00.fact172 («conditional_rule.sum-baire» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1602 : T0Space (sp42) :=
  propLogic68 _ _ _ Shared03.fact135 Shared03.fact417 («conditional_rule.sum-t0» (X := (sp58)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1603 : TopologyByExample.TDSpace (sp41) :=
  propLogic68 _ _ _ Shared03.fact134 Shared02.fact592 («conditional_rule.sum-t-d» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1604 : ¬(T1Space (sp41)) :=
  propLogic60 _ _ _ Shared03.fact138 («conditional_rule.sum-t1» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1605 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic60 _ _ _ Shared03.fact116 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1606 : ¬(T2Space (sp41)) :=
  propLogic60 _ _ _ Shared03.fact140 («conditional_rule.sum-t2» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1607 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic58 _ _ _ Shared03.fact1009 («conditional_rule.sum-d-space» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1608 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic58 _ _ _ Shared03.fact1034 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1609 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic58 _ _ _ Shared03.fact1035 («conditional_rule.sum-sober» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1610 : AlexandrovDiscrete (sp41) :=
  propLogic68 _ _ _ fact622 Shared03.fact1003 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1611 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic68 _ _ _ Shared03.fact121 Shared03.fact1028 («conditional_rule.sum-scott» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1612 : TopologyByExample.BSpace (sp41) :=
  propLogic68 _ _ _ Shared03.fact76 Shared02.fact926 («conditional_rule.sum-b-space» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1613 : TopologyByExample.CSpace (sp41) :=
  propLogic68 _ _ _ Shared03.fact86 Shared02.fact927 («conditional_rule.sum-c-space» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1614 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic68 _ _ _ Shared03.fact99 Shared03.fact1005 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1615 : CompactSpace (sp41) :=
  propLogic68 _ _ _ Shared03.fact90 Shared03.fact1199 («conditional_rule.sum-compact» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1616 : LocallyCompactSpace (sp41) :=
  propLogic68 _ _ _ Shared03.fact117 Shared03.fact1004 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1617 : PrespectralSpace (sp41) :=
  propLogic68 _ _ _ Shared03.fact94 Shared03.fact1125 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1618 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic68 _ _ _ Shared03.fact87 Shared03.fact1197 («conditional_rule.sum-coherent» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1619 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic60 _ _ _ Shared03.fact103 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1620 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic60 _ _ _ Shared03.fact145 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1621 : ¬(Finite (sp41)) :=
  propLogic60 _ _ _ Shared03.fact104 («conditional_rule.sum-finite» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1622 : ¬(Countable (sp41)) :=
  propLogic60 _ _ _ Shared03.fact101 («conditional_rule.sum-countable» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1623 : FirstCountableTopology (sp41) :=
  propLogic68 _ _ _ Shared03.fact109 Shared03.fact1135 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1624 : ¬(SecondCountableTopology (sp41)) :=
  propLogic60 _ _ _ Shared03.fact123 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1625 : BaireSpace (sp41) :=
  propLogic68 _ _ _ Shared03.fact83 Shared03.fact993 («conditional_rule.sum-baire» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1626 : T0Space (sp41) :=
  propLogic68 _ _ _ Shared03.fact135 Shared03.fact1033 («conditional_rule.sum-t0» (X := (sp58)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1627 : TopologyByExample.DSpace Bool :=
  propLogic3 _ _ Shared00.fact38 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Bool)))
private theorem fact1628 : TopologyByExample.CoherentSpace Bool :=
  propLogic3 _ _ Shared03.fact92 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Bool)))
private theorem fact1629 : Countable Bool :=
  propLogic3 _ _ Shared03.fact73 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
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
theorem witness130 : (TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T1Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T2Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) := ⟨fact208, fact207, fact209, fact206, fact210, fact211, fact212, fact216, fact217, fact223, fact222, fact224, fact229, fact221, fact230, fact231, fact235, fact225, fact234, fact233, fact215, fact238, fact220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow (TopologyByExample.FiniteSupportOrdinalPower.Space) = (fun i ↦ (163967 : Nat).testBit i.val) :=
  Core.mk_realises 163967 (dec_true fact208) (dec_true fact207) (dec_true fact209) (dec_true fact206) (dec_true fact210) (dec_true fact211) (dec_true fact212) (dec_false fact216) (dec_false fact217) (dec_false fact223) (dec_false fact222) (dec_false fact224) (dec_false fact229) (dec_false fact221) (dec_false fact230) (dec_true fact231) (dec_false fact235) (dec_true fact225) (dec_false fact234) (dec_false fact233) (dec_false fact215) (dec_false fact238) (dec_false fact220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (163967 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FiniteSupportOrdinalPower.Space), inferInstance, fact239, realises130⟩
-- 11101100000000010001000: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨Shared03.fact365, Shared03.fact302, Shared03.fact324, Shared00.fact133, Shared03.fact339, Shared03.fact335, Shared03.fact370, Shared03.fact305, Shared03.fact366, Shared03.fact309, Shared03.fact308, Shared03.fact336, Shared03.fact316, Shared03.fact307, Shared03.fact328, Shared03.fact325, Shared03.fact358, Shared00.fact135, Shared03.fact341, Shared03.fact312, Shared03.fact345, Shared03.fact368, Shared03.fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (557111 : Nat).testBit i.val) :=
  Core.mk_realises 557111 (dec_true Shared03.fact365) (dec_true Shared03.fact302) (dec_true Shared03.fact324) (dec_false Shared00.fact133) (dec_true Shared03.fact339) (dec_true Shared03.fact335) (dec_false Shared03.fact370) (dec_false Shared03.fact305) (dec_false Shared03.fact366) (dec_false Shared03.fact309) (dec_false Shared03.fact308) (dec_false Shared03.fact336) (dec_false Shared03.fact316) (dec_false Shared03.fact307) (dec_false Shared03.fact328) (dec_true Shared03.fact325) (dec_false Shared03.fact358) (dec_false Shared00.fact135) (dec_false Shared03.fact341) (dec_true Shared03.fact312) (dec_false Shared03.fact345) (dec_false Shared03.fact368) (dec_false Shared03.fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, Shared03.fact373, realises174⟩
-- 10001100000010010001000: open-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared03.fact372, Shared03.fact349, Shared03.fact351, Shared03.fact375, Shared03.fact340, Shared03.fact376, Shared03.fact371, Shared03.fact306, Shared03.fact367, Shared03.fact310, Shared03.fact322, Shared03.fact337, Shared03.fact327, Shared03.fact352, Shared03.fact329, Shared03.fact326, Shared03.fact359, Shared03.fact377, Shared03.fact342, Shared03.fact338, Shared03.fact346, Shared03.fact369, Shared03.fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (561201 : Nat).testBit i.val) :=
  Core.mk_realises 561201 (dec_true Shared03.fact372) (dec_false Shared03.fact349) (dec_false Shared03.fact351) (dec_false Shared03.fact375) (dec_true Shared03.fact340) (dec_true Shared03.fact376) (dec_false Shared03.fact371) (dec_false Shared03.fact306) (dec_false Shared03.fact367) (dec_false Shared03.fact310) (dec_false Shared03.fact322) (dec_false Shared03.fact337) (dec_true Shared03.fact327) (dec_false Shared03.fact352) (dec_false Shared03.fact329) (dec_true Shared03.fact326) (dec_false Shared03.fact359) (dec_false Shared03.fact377) (dec_false Shared03.fact342) (dec_true Shared03.fact338) (dec_false Shared03.fact346) (dec_false Shared03.fact369) (dec_false Shared03.fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared03.fact374, realises188⟩
-- 00001000000101000000100: sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness229 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact240, fact241, fact242, fact243, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact253, fact257, fact259, fact261, fact263, fact265, fact266, fact267, fact269, fact271, fact273, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises229 : Core.studyRow (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  Core.mk_realises 1058832 (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact253) (dec_false fact257) (dec_true fact259) (dec_false fact261) (dec_false fact263) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact269) (dec_true fact271) (dec_false fact273) (dec_false fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact276, realises229⟩
-- 00000000101101000000100: sum(real-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness234 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises234 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  Core.mk_realises 1060096 (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_false fact286) (dec_true fact287) (dec_true fact288) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_false fact298) (dec_false fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow234 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact300, realises234⟩
-- 10000000000111000000100: sum(either-or, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  Core.mk_realises 1062913 (dec_true fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact312) (dec_true fact313) (dec_true fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_false fact322) (dec_false fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact324, realises236⟩
-- 00000000101111000000100: open-extension(sum(real-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness242 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact325, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises242 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1064192 : Nat).testBit i.val) :=
  Core.mk_realises 1064192 (dec_false fact325) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_true fact337) (dec_true fact338) (dec_true fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_true fact347) (dec_false fact348) (dec_false fact349)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow242 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1064192 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact350, realises242⟩
-- 00000000111101100000100: sum(nat-top-scott, sum(nat-upper-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness251 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact351, fact352, fact353, fact354, fact356, fact358, fact360, fact361, fact363, fact365, fact367, fact369, fact371, fact373, fact375, fact377, fact379, fact380, fact381, fact383, fact385, fact387, fact389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises251 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1076992 : Nat).testBit i.val) :=
  Core.mk_realises 1076992 (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact356) (dec_false fact358) (dec_false fact360) (dec_false fact361) (dec_true fact363) (dec_true fact365) (dec_true fact367) (dec_true fact369) (dec_false fact371) (dec_true fact373) (dec_true fact375) (dec_false fact377) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact383) (dec_true fact385) (dec_false fact387) (dec_false fact389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow251 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact391, realises251⟩
-- 10000001111101100000100: sum(nat-upper-alexandrov, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness252 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact392, fact393, fact394, fact395, fact355, fact357, fact359, fact396, fact362, fact364, fact366, fact368, fact370, fact372, fact374, fact376, fact378, fact397, fact398, fact382, fact384, fact386, fact388⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises252 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (1077121 : Nat).testBit i.val) :=
  Core.mk_realises 1077121 (dec_true fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact355) (dec_false fact357) (dec_false fact359) (dec_true fact396) (dec_true fact362) (dec_true fact364) (dec_true fact366) (dec_true fact368) (dec_false fact370) (dec_true fact372) (dec_true fact374) (dec_false fact376) (dec_false fact378) (dec_false fact397) (dec_false fact398) (dec_false fact382) (dec_true fact384) (dec_false fact386) (dec_false fact388)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow252 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1077121 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact390, realises252⟩
-- 10000000000111100000100: sum(either-or, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness254 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises254 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  Core.mk_realises 1079297 (dec_true fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact410) (dec_true fact411) (dec_true fact412) (dec_true fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_true fact419) (dec_false fact420) (dec_false fact421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow254 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact422, realises254⟩
-- 00001000000111100000100: sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness255 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact423, fact424, fact425, fact426, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact436, fact438, fact440, fact442, fact447, fact449, fact450, fact451, fact453, fact455, fact457, fact458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises255 : Core.studyRow (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  Core.mk_realises 1079312 (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact436) (dec_true fact438) (dec_true fact440) (dec_true fact442) (dec_false fact447) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact453) (dec_true fact455) (dec_false fact457) (dec_false fact458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow255 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact460, realises255⟩
-- 10001000000111100000100: sum(either-or, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness256 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises256 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  Core.mk_realises 1079313 (dec_true fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_true fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_true fact472) (dec_true fact473) (dec_true fact474) (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_false fact482) (dec_false fact483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow256 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact484, realises256⟩
-- 11001000000111100000100: sum(double-arrow, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness257 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact489, fact490, fact491, fact492, fact494, fact495, fact496, fact502, fact504, fact507, fact508, fact515, fact516, fact517, fact521, fact522, fact527, fact528, fact530, fact531, fact532, fact533, fact534⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises257 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  Core.mk_realises 1079315 (dec_true fact489) (dec_true fact490) (dec_false fact491) (dec_false fact492) (dec_true fact494) (dec_false fact495) (dec_false fact496) (dec_false fact502) (dec_false fact504) (dec_false fact507) (dec_false fact508) (dec_true fact515) (dec_true fact516) (dec_true fact517) (dec_true fact521) (dec_false fact522) (dec_false fact527) (dec_false fact528) (dec_false fact530) (dec_false fact531) (dec_true fact532) (dec_false fact533) (dec_false fact534)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact536, realises257⟩
-- 00000000100111100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness258 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact546, fact551, fact553, fact555, fact558, fact561, fact564, fact567, fact571, fact574, fact575, fact576, fact579, fact582, fact585, fact586⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises258 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  Core.mk_realises 1079552 (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact546) (dec_true fact551) (dec_false fact553) (dec_false fact555) (dec_true fact558) (dec_true fact561) (dec_true fact564) (dec_true fact567) (dec_false fact571) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact579) (dec_true fact582) (dec_false fact585) (dec_false fact586)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact589, realises258⟩
-- 00000000111111100000100: sum(either-or, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  Core.mk_realises 1081088 (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_true fact598) (dec_true fact599) (dec_true fact600) (dec_true fact601) (dec_true fact602) (dec_true fact603) (dec_true fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact610) (dec_false fact611) (dec_false fact612)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact613, realises261⟩
-- 10000001111111100000100: sum(nat-upper-alexandrov, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness262 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact624, fact625, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises262 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  Core.mk_realises 1081217 (dec_true fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_true fact624) (dec_true fact625) (dec_true fact627) (dec_true fact628) (dec_true fact629) (dec_true fact630) (dec_true fact631) (dec_true fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_true fact638) (dec_false fact639) (dec_false fact640)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact641, realises262⟩
-- 00000000100101010000100: sum(either-or, sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness284 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises284 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  Core.mk_realises 1091840 (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_true fact650) (dec_false fact651) (dec_false fact652) (dec_true fact653) (dec_false fact654) (dec_true fact655) (dec_false fact656) (dec_true fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_true fact662) (dec_false fact663) (dec_false fact664)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow284 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact665, realises284⟩
-- 00000000101101010000100: sum(either-or, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness286 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises286 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  Core.mk_realises 1092864 (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_true fact674) (dec_false fact675) (dec_true fact676) (dec_true fact677) (dec_false fact678) (dec_true fact679) (dec_false fact680) (dec_true fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_true fact686) (dec_false fact687) (dec_false fact688)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow286 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact689, realises286⟩
-- 00000000100111010000100: open-extension(sum(either-or, sum(real-scott, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness292 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact690, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises292 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  Core.mk_realises 1095936 (dec_false fact690) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_false fact700) (dec_false fact701) (dec_true fact702) (dec_true fact703) (dec_true fact704) (dec_false fact705) (dec_true fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_true fact711) (dec_false fact712) (dec_false fact713)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow292 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, fact714, realises292⟩
-- 00000000101111010000100: open-extension(sum(either-or, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness294 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact715, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises294 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  Core.mk_realises 1096960 (dec_false fact715) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_true fact724) (dec_false fact725) (dec_true fact726) (dec_true fact727) (dec_true fact728) (dec_true fact729) (dec_false fact730) (dec_true fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_true fact736) (dec_false fact737) (dec_false fact738)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow294 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact739, realises294⟩
-- 00001000000111110000100: sum(either-or, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness307 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises307 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  Core.mk_realises 1112080 (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_true fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_true fact751) (dec_true fact752) (dec_true fact753) (dec_true fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_false fact761) (dec_false fact762)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow307 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact763, realises307⟩
-- 10001000000111110000100: sum(either-or, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness308 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises308 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  Core.mk_realises 1112081 (dec_true fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_true fact775) (dec_true fact776) (dec_true fact777) (dec_true fact778) (dec_true fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_false fact785) (dec_false fact786)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow308 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact787, realises308⟩
-- 11001000000111110000100: sum(double-arrow, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness309 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) := ⟨fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises309 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  Core.mk_realises 1112083 (dec_true fact788) (dec_true fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_true fact799) (dec_true fact800) (dec_true fact801) (dec_true fact802) (dec_true fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow309 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)), inferInstance, fact813, realises309⟩
-- 00000000100111110000100: sum(either-or, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness310 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises310 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  Core.mk_realises 1112320 (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_true fact826) (dec_true fact827) (dec_true fact828) (dec_true fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834) (dec_false fact835) (dec_false fact836)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow310 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact837, realises310⟩
-- 10000001011111110000100: sum(either-or, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness312 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises312 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  Core.mk_realises 1113729 (dec_true fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_true fact845) (dec_false fact846) (dec_true fact847) (dec_true fact848) (dec_true fact849) (dec_true fact850) (dec_true fact851) (dec_true fact852) (dec_true fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858) (dec_false fact859) (dec_false fact860)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow312 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact861, realises312⟩
-- 00000000111111110000100: sum(either-or, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness313 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises313 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  Core.mk_realises 1113856 (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_true fact870) (dec_true fact871) (dec_true fact872) (dec_true fact873) (dec_true fact874) (dec_true fact875) (dec_true fact876) (dec_true fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882) (dec_false fact883) (dec_false fact884)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow313 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact885, realises313⟩
-- 10000001111111110000100: sum(either-or, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness314 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises314 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  Core.mk_realises 1113985 (dec_true fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_true fact893) (dec_true fact894) (dec_true fact895) (dec_true fact896) (dec_true fact897) (dec_true fact898) (dec_true fact899) (dec_true fact900) (dec_true fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_false fact907) (dec_false fact908)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow314 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact909, realises314⟩
-- 10001110000000000000110: product(erdos-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness329 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact910, fact912, fact913, fact914, fact915, fact917, fact916, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises329 : Core.studyRow ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  Core.mk_realises 3145841 (dec_true fact910) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_true fact915) (dec_true fact917) (dec_true fact916) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_true fact931) (dec_true fact932) (dec_false fact933)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow329 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact934, realises329⟩
-- 11111110000000010000110: erdos-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness378 : (TopologyByExample.TDSpace TopologyByExample.ErdosSpace) ∧ (T1Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ErdosSpace) ∧ (T2Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ErdosSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(CompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ErdosSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace)) ∧ (¬(Finite TopologyByExample.ErdosSpace)) ∧ (¬(Countable TopologyByExample.ErdosSpace)) ∧ (FirstCountableTopology TopologyByExample.ErdosSpace) ∧ (SecondCountableTopology TopologyByExample.ErdosSpace) ∧ (¬(BaireSpace TopologyByExample.ErdosSpace)) := ⟨Shared03.fact173, Shared03.fact148, Shared03.fact152, Shared03.fact147, Shared03.fact169, Shared03.fact176, Shared03.fact166, Shared03.fact151, Shared03.fact174, Shared03.fact154, Shared03.fact163, Shared03.fact167, Shared03.fact165, Shared03.fact162, Shared03.fact153, Shared03.fact164, Shared03.fact172, Shared03.fact149, Shared03.fact170, Shared03.fact168, Shared03.fact171, Shared03.fact158, Shared03.fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises378 : Core.studyRow (TopologyByExample.ErdosSpace) = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  Core.mk_realises 3178623 (dec_true Shared03.fact173) (dec_true Shared03.fact148) (dec_true Shared03.fact152) (dec_true Shared03.fact147) (dec_true Shared03.fact169) (dec_true Shared03.fact176) (dec_true Shared03.fact166) (dec_false Shared03.fact151) (dec_false Shared03.fact174) (dec_false Shared03.fact154) (dec_false Shared03.fact163) (dec_false Shared03.fact167) (dec_false Shared03.fact165) (dec_false Shared03.fact162) (dec_false Shared03.fact153) (dec_true Shared03.fact164) (dec_false Shared03.fact172) (dec_false Shared03.fact149) (dec_false Shared03.fact170) (dec_false Shared03.fact168) (dec_true Shared03.fact171) (dec_true Shared03.fact158) (dec_false Shared03.fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow378 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosSpace), inferInstance, Shared03.fact175, realises378⟩
-- 10001110000010010000110: open-extension(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness385 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) := ⟨fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises385 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)) = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  Core.mk_realises 3182705 (dec_true fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_true fact939) (dec_true fact940) (dec_true fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_true fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_true fact955) (dec_true fact956) (dec_false fact957)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow385 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)), inferInstance, fact958, realises385⟩
-- 10000000000111100000001: sum(fort-two-to-c, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness566 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact982⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises566 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  Core.mk_realises 4225025 (dec_true fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_true fact970) (dec_true fact971) (dec_true fact972) (dec_true fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_true fact982)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow566 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact983, realises566⟩
-- 11001110000111100000001: product(fort-two-to-c, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness572 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact984, fact985, fact987, fact988, fact990, fact993, fact992, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises572 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  Core.mk_realises 4225139 (dec_true fact984) (dec_true fact985) (dec_false fact987) (dec_false fact988) (dec_true fact990) (dec_true fact993) (dec_true fact992) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_true fact999) (dec_true fact1000) (dec_true fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_true fact1009)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow572 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1010, realises572⟩
-- 00000000000111110000001: sum(either-or, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness647 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises647 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  Core.mk_realises 4257792 (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022) (dec_true fact1023) (dec_true fact1024) (dec_true fact1025) (dec_true fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow647 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1034, realises647⟩
-- 00001110000111110000001: sum(either-or, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness652 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises652 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  Core.mk_realises 4257904 (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039) (dec_true fact1040) (dec_true fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1046) (dec_true fact1047) (dec_true fact1048) (dec_true fact1049) (dec_true fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_true fact1057)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow652 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1058, realises652⟩
-- 11111110000111110100001: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness672 : (TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (LocallyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (PrespectralSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (BaireSpace TopologyByExample.FortTwoToC.Space) := ⟨fact4, fact3, fact39, fact2, fact989, fact1059, fact991, fact17, fact19, fact22, fact21, fact28, fact12, fact27, fact36, fact1060, fact40, fact35, fact15, fact48, fact50, fact14, fact981⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises672 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  Core.mk_realises 4388991 (dec_true fact4) (dec_true fact3) (dec_true fact39) (dec_true fact2) (dec_true fact989) (dec_true fact1059) (dec_true fact991) (dec_false fact17) (dec_false fact19) (dec_false fact22) (dec_false fact21) (dec_true fact28) (dec_true fact12) (dec_true fact27) (dec_true fact36) (dec_true fact1060) (dec_false fact40) (dec_true fact35) (dec_false fact15) (dec_false fact48) (dec_false fact50) (dec_false fact14) (dec_true fact981)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow672 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact54, realises672⟩
-- 10001100000000010001001: closed-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness708 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact1061, fact1067, fact1069, fact1071, fact1072, fact1073, fact1070, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1086, fact1087, fact1088, fact1089, fact1084, fact1090⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises708 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  Core.mk_realises 4751409 (dec_true fact1061) (dec_false fact1067) (dec_false fact1069) (dec_false fact1071) (dec_true fact1072) (dec_true fact1073) (dec_false fact1070) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_true fact1082) (dec_false fact1083) (dec_false fact1086) (dec_false fact1087) (dec_true fact1088) (dec_false fact1089) (dec_false fact1084) (dec_true fact1090)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow708 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact1091, realises708⟩
-- 00001100000010010001001: closed-extension(open-extension(sum(nat-top-scott, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness720 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1092, fact1093, fact1095, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1121, fact1122, fact1123, fact1119, fact1124, fact1125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises720 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  Core.mk_realises 4755504 (dec_false fact1092) (dec_false fact1093) (dec_false fact1095) (dec_false fact1101) (dec_true fact1102) (dec_true fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_true fact1110) (dec_false fact1111) (dec_false fact1112) (dec_true fact1113) (dec_false fact1114) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123) (dec_false fact1119) (dec_false fact1124) (dec_true fact1125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow720 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1126, realises720⟩
-- 10001100000010010001001: closed-extension(open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness721 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1127, fact1136, fact1138, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1161, fact1162, fact1128, fact1134, fact1163, fact1164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises721 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  Core.mk_realises 4755505 (dec_true fact1127) (dec_false fact1136) (dec_false fact1138) (dec_false fact1145) (dec_true fact1146) (dec_true fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_true fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_false fact1158) (dec_false fact1161) (dec_false fact1162) (dec_true fact1128) (dec_false fact1134) (dec_false fact1163) (dec_true fact1164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow721 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1165, realises721⟩
-- 00001000000101000000101: closed-extension(sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness758 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1166, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises758 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  Core.mk_realises 5253136 (dec_false fact1166) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_true fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_true fact1179) (dec_false fact1180) (dec_true fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_true fact1188) (dec_false fact1189) (dec_true fact1190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow758 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1191, realises758⟩
-- 11001110000101000000101: product(telophase, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness762 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) := ⟨fact1192, fact1193, fact1194, fact1195, fact244, fact1197, fact1196, fact1198, fact1199, fact1200, fact1201, fact252, fact256, fact258, fact260, fact262, fact264, fact1202, fact1203, fact268, fact270, fact272, fact1204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises762 : Core.studyRow ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  Core.mk_realises 5253235 (dec_true fact1192) (dec_true fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact244) (dec_true fact1197) (dec_true fact1196) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_true fact252) (dec_false fact256) (dec_true fact258) (dec_false fact260) (dec_false fact262) (dec_false fact264) (dec_false fact1202) (dec_false fact1203) (dec_false fact268) (dec_true fact270) (dec_false fact272) (dec_true fact1204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow762 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)), inferInstance, fact275, realises762⟩
-- 00001110000111000000101: sum(either-or, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness772 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises772 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  Core.mk_realises 5257328 (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_true fact1209) (dec_true fact1210) (dec_true fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_true fact1217) (dec_true fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_true fact1225) (dec_false fact1226) (dec_true fact1227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow772 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1228, realises772⟩
-- 00001110111101100000101: sum(nat-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness792 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises792 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  Core.mk_realises 5271408 (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_true fact1233) (dec_true fact1234) (dec_true fact1235) (dec_false fact1236) (dec_true fact1237) (dec_true fact1238) (dec_true fact1239) (dec_true fact1240) (dec_false fact1241) (dec_true fact1242) (dec_true fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_false fact1250) (dec_true fact1251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow792 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact1252, realises792⟩
-- 10001111111101100000101: product(poset-two-zeros, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness794 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) := ⟨Shared00.fact602, Shared00.fact604, Shared00.fact589, Shared00.fact606, Shared00.fact583, Shared00.fact607, Shared00.fact599, Shared00.fact555, Shared00.fact593, Shared00.fact557, Shared00.fact570, Shared00.fact578, Shared00.fact574, Shared00.fact590, Shared00.fact576, Shared00.fact571, Shared00.fact592, Shared00.fact611, Shared00.fact584, Shared00.fact580, Shared00.fact587, Shared00.fact596, Shared00.fact567⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises794 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  Core.mk_realises 5271537 (dec_true Shared00.fact602) (dec_false Shared00.fact604) (dec_false Shared00.fact589) (dec_false Shared00.fact606) (dec_true Shared00.fact583) (dec_true Shared00.fact607) (dec_true Shared00.fact599) (dec_true Shared00.fact555) (dec_true Shared00.fact593) (dec_true Shared00.fact557) (dec_true Shared00.fact570) (dec_true Shared00.fact578) (dec_false Shared00.fact574) (dec_true Shared00.fact590) (dec_true Shared00.fact576) (dec_false Shared00.fact571) (dec_false Shared00.fact592) (dec_false Shared00.fact611) (dec_false Shared00.fact584) (dec_false Shared00.fact580) (dec_true Shared00.fact587) (dec_false Shared00.fact596) (dec_true Shared00.fact567)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow794 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271537 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)), inferInstance, Shared00.fact603, realises794⟩
-- 00001000000111100000101: closed-extension(sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness797 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1253, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises797 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  Core.mk_realises 5273616 (dec_false fact1253) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_true fact1267) (dec_true fact1268) (dec_true fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_true fact1275) (dec_false fact1276) (dec_true fact1277)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow797 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1278, realises797⟩
-- 10001000000111100000101: closed-extension(sum(either-or, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness798 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1279, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises798 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  Core.mk_realises 5273617 (dec_true fact1279) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_true fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291) (dec_true fact1292) (dec_true fact1293) (dec_true fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_false fact1301) (dec_true fact1302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow798 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1303, realises798⟩
-- 00001110000111100000101: sum(either-or, product(cantor-two-origins, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness799 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises799 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  Core.mk_realises 5273712 (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_true fact1308) (dec_true fact1309) (dec_true fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_true fact1315) (dec_true fact1316) (dec_true fact1317) (dec_true fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact1324) (dec_false fact1325) (dec_true fact1326)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow799 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1327, realises799⟩
-- 10001110000111100000101: product(either-or, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness800 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1328, fact1329, fact1330, fact1331, fact427, fact1333, fact1332, fact1334, fact1335, fact1336, fact1337, fact435, fact437, fact439, fact441, fact446, fact448, fact1338, fact1339, fact452, fact454, fact456, fact1340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises800 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  Core.mk_realises 5273713 (dec_true fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact427) (dec_true fact1333) (dec_true fact1332) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_true fact435) (dec_true fact437) (dec_true fact439) (dec_true fact441) (dec_false fact446) (dec_false fact448) (dec_false fact1338) (dec_false fact1339) (dec_false fact452) (dec_true fact454) (dec_false fact456) (dec_true fact1340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow800 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact459, realises800⟩
-- 11001110000111100000101: sum(double-arrow, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness801 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1341, fact1342, fact1343, fact1344, fact1345, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises801 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  Core.mk_realises 5273715 (dec_true fact1341) (dec_true fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_true fact1347) (dec_true fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_true fact1353) (dec_true fact1354) (dec_true fact1355) (dec_true fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_true fact1362) (dec_false fact1363) (dec_true fact1366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow801 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1367, realises801⟩
-- 00001110100111100000101: sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness803 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact537, fact1369, fact1371, fact1373, fact1374, fact1377, fact1378, fact545, fact550, fact552, fact554, fact557, fact560, fact563, fact566, fact570, fact573, fact1380, fact1382, fact578, fact581, fact584, fact1384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises803 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  Core.mk_realises 5273968 (dec_false fact537) (dec_false fact1369) (dec_false fact1371) (dec_false fact1373) (dec_true fact1374) (dec_true fact1377) (dec_true fact1378) (dec_false fact545) (dec_true fact550) (dec_false fact552) (dec_false fact554) (dec_true fact557) (dec_true fact560) (dec_true fact563) (dec_true fact566) (dec_false fact570) (dec_false fact573) (dec_false fact1380) (dec_false fact1382) (dec_false fact578) (dec_true fact581) (dec_false fact584) (dec_true fact1384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow803 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact588, realises803⟩
-- 00001110111111100000101: sum(either-or, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness807 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises807 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  Core.mk_realises 5275504 (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_true fact1389) (dec_true fact1390) (dec_true fact1391) (dec_false fact1392) (dec_true fact1393) (dec_true fact1394) (dec_true fact1395) (dec_true fact1396) (dec_true fact1397) (dec_true fact1398) (dec_true fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_true fact1405) (dec_false fact1406) (dec_true fact1407)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow807 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1408, realises807⟩
-- 10001111111111100000101: product(either-or, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness809 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact614, fact1368, fact1370, fact1372, fact548, fact1376, fact1375, fact623, fact549, fact626, fact547, fact556, fact559, fact562, fact565, fact569, fact572, fact1379, fact1381, fact577, fact580, fact583, fact1383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises809 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  Core.mk_realises 5275633 (dec_true fact614) (dec_false fact1368) (dec_false fact1370) (dec_false fact1372) (dec_true fact548) (dec_true fact1376) (dec_true fact1375) (dec_true fact623) (dec_true fact549) (dec_true fact626) (dec_true fact547) (dec_true fact556) (dec_true fact559) (dec_true fact562) (dec_true fact565) (dec_false fact569) (dec_false fact572) (dec_false fact1379) (dec_false fact1381) (dec_false fact577) (dec_true fact580) (dec_false fact583) (dec_true fact1383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow809 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact587, realises809⟩
-- 00000000000111110000101: sum(either-or, product(closed-ray-omega-one, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness863 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises863 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  Core.mk_realises 5306368 (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_true fact1420) (dec_true fact1421) (dec_true fact1422) (dec_true fact1423) (dec_true fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_true fact1429) (dec_false fact1430) (dec_true fact1431)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow863 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1432, realises863⟩
-- 00001000000111110000101: closed-extension(sum(either-or, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness865 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1433, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises865 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  Core.mk_realises 5306384 (dec_false fact1433) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_true fact1446) (dec_true fact1447) (dec_true fact1448) (dec_true fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_true fact1454) (dec_false fact1455) (dec_true fact1456)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow865 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1457, realises865⟩
-- 10001000000111110000101: closed-extension(sum(either-or, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness866 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1458, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises866 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  Core.mk_realises 5306385 (dec_true fact1458) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_true fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_true fact1470) (dec_true fact1471) (dec_true fact1472) (dec_true fact1473) (dec_true fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_true fact1479) (dec_false fact1480) (dec_true fact1481)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow866 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1482, realises866⟩
-- 00000000100111110000101: sum(either-or, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness869 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises869 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  Core.mk_realises 5306624 (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_true fact1494) (dec_true fact1495) (dec_true fact1496) (dec_true fact1497) (dec_true fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_true fact1503) (dec_false fact1504) (dec_true fact1505)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow869 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1506, realises869⟩
-- 00001110100111110000101: sum(either-or, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness870 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises870 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  Core.mk_realises 5306736 (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513) (dec_false fact1514) (dec_true fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact1518) (dec_true fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_true fact1527) (dec_false fact1528) (dec_true fact1529)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow870 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1530, realises870⟩
-- 00000000011111110000101: sum(either-or, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness871 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises871 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  Core.mk_realises 5307904 (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542) (dec_true fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551) (dec_false fact1552) (dec_true fact1553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow871 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1554, realises871⟩
-- 10000001011111110000101: sum(either-or, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness872 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises872 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  Core.mk_realises 5308033 (dec_true fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_false fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566) (dec_true fact1567) (dec_true fact1568) (dec_true fact1569) (dec_true fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1575) (dec_false fact1576) (dec_true fact1577)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow872 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1578, realises872⟩
-- 00001110111111110000101: sum(either-or, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness874 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises874 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  Core.mk_realises 5308272 (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_true fact1584) (dec_true fact1585) (dec_false fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_true fact1591) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_true fact1599) (dec_false fact1600) (dec_true fact1601)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow874 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1602, realises874⟩
-- 10000001111111110000101: sum(either-or, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness875 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises875 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  Core.mk_realises 5308289 (dec_true fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_true fact1610) (dec_true fact1611) (dec_true fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_true fact1623) (dec_false fact1624) (dec_true fact1625)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow875 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1626, realises875⟩
-- 10001111111111110000101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness876 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared03.fact134, Shared03.fact138, Shared03.fact116, Shared03.fact140, Shared03.fact102, Shared03.fact144, Shared03.fact128, fact622, Shared03.fact121, Shared03.fact76, Shared03.fact86, Shared03.fact99, Shared03.fact90, Shared03.fact117, Shared03.fact94, Shared03.fact87, Shared03.fact103, Shared03.fact145, Shared03.fact104, Shared03.fact101, Shared03.fact109, Shared03.fact123, Shared03.fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises876 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  Core.mk_realises 5308401 (dec_true Shared03.fact134) (dec_false Shared03.fact138) (dec_false Shared03.fact116) (dec_false Shared03.fact140) (dec_true Shared03.fact102) (dec_true Shared03.fact144) (dec_true Shared03.fact128) (dec_true fact622) (dec_true Shared03.fact121) (dec_true Shared03.fact76) (dec_true Shared03.fact86) (dec_true Shared03.fact99) (dec_true Shared03.fact90) (dec_true Shared03.fact117) (dec_true Shared03.fact94) (dec_true Shared03.fact87) (dec_false Shared03.fact103) (dec_false Shared03.fact145) (dec_false Shared03.fact104) (dec_false Shared03.fact101) (dec_true Shared03.fact109) (dec_false Shared03.fact123) (dec_true Shared03.fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow876 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, Shared03.fact135, realises876⟩
-- 11111110000111110100101: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness887 : (TopologyByExample.TDSpace TopologyByExample.DoubleArrow) ∧ (T1Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleArrow) ∧ (T2Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.DSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.SoberSpace TopologyByExample.DoubleArrow) ∧ (¬(AlexandrovDiscrete TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow) ∧ (CompactSpace TopologyByExample.DoubleArrow) ∧ (LocallyCompactSpace TopologyByExample.DoubleArrow) ∧ (PrespectralSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (¬(SecondCountableTopology TopologyByExample.DoubleArrow)) ∧ (BaireSpace TopologyByExample.DoubleArrow) := ⟨fact488, fact487, fact803, fact486, fact493, fact1346, fact523, fact501, fact503, fact506, fact505, fact514, fact510, fact513, fact520, fact804, fact526, fact519, fact529, fact525, fact524, fact498, fact1365⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises887 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  Core.mk_realises 5437567 (dec_true fact488) (dec_true fact487) (dec_true fact803) (dec_true fact486) (dec_true fact493) (dec_true fact1346) (dec_true fact523) (dec_false fact501) (dec_false fact503) (dec_false fact506) (dec_false fact505) (dec_true fact514) (dec_true fact510) (dec_true fact513) (dec_true fact520) (dec_true fact804) (dec_false fact526) (dec_true fact519) (dec_false fact529) (dec_false fact525) (dec_true fact524) (dec_false fact498) (dec_true fact1365)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow887 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, fact535, realises887⟩
-- 11111111111111111111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1116 : (TopologyByExample.TDSpace Bool) ∧ (T1Space Bool) ∧ (TopologyByExample.KCSpace Bool) ∧ (T2Space Bool) ∧ (TopologyByExample.DSpace Bool) ∧ (TopologyByExample.WellFilteredSpace Bool) ∧ (TopologyByExample.SoberSpace Bool) ∧ (AlexandrovDiscrete Bool) ∧ (TopologyByExample.ScottTopologySpace Bool) ∧ (TopologyByExample.BSpace Bool) ∧ (TopologyByExample.CSpace Bool) ∧ (TopologyByExample.CoreCompactSpace Bool) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (PrespectralSpace Bool) ∧ (TopologyByExample.CoherentSpace Bool) ∧ (TopologicalSpace.NoetherianSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (Finite Bool) ∧ (Countable Bool) ∧ (FirstCountableTopology Bool) ∧ (SecondCountableTopology Bool) ∧ (BaireSpace Bool) := ⟨Shared03.fact133, Shared00.fact38, Shared03.fact142, Shared03.fact126, fact1627, Shared03.fact143, Shared03.fact127, Shared03.fact74, Shared03.fact120, Shared03.fact75, Shared03.fact85, Shared03.fact98, Shared03.fact89, Shared03.fact97, Shared03.fact93, fact1628, Shared03.fact92, Shared00.fact52, Shared03.fact73, fact1629, Shared03.fact108, Shared03.fact107, Shared03.fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1116 : Core.studyRow (Bool) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared03.fact133) (dec_true Shared00.fact38) (dec_true Shared03.fact142) (dec_true Shared03.fact126) (dec_true fact1627) (dec_true Shared03.fact143) (dec_true Shared03.fact127) (dec_true Shared03.fact74) (dec_true Shared03.fact120) (dec_true Shared03.fact75) (dec_true Shared03.fact85) (dec_true Shared03.fact98) (dec_true Shared03.fact89) (dec_true Shared03.fact97) (dec_true Shared03.fact93) (dec_true fact1628) (dec_true Shared03.fact92) (dec_true Shared00.fact52) (dec_true Shared03.fact73) (dec_true fact1629) (dec_true Shared03.fact108) (dec_true Shared03.fact107) (dec_true Shared03.fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared03.fact132, realises1116⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
