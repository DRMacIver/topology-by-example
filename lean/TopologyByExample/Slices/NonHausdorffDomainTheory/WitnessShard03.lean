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
public import TopologyByExample.Spaces.CollapsedBernstein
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
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
import TopologyByExample.Spaces.OrdinalSupportHomeo
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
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
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp8 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp10 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp11 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp13 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp14 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp15 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp16 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp17 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp18 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp19 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp20 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp21 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp22 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp23 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp24 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp27 := (TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp30 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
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
private noncomputable abbrev sp43 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp45 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp46 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp47 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp48 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp49 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp50 := (TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp51 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp53 := TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp54 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp55 := (OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))
private noncomputable abbrev sp56 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp57 := (TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp58 := (TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp59 := (ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp60 := (TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp61 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp63 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev sp64 := (TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp65 := (TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp66 := OnePoint (TopologyByExample.ErdosSpace)
private theorem fact0 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
private theorem fact1 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4 : TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5 : TopologyByExample.TDSpace (sp36) :=
  propLogic67 _ _ _ fact4 Shared02.fact446 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(T1Space (sp36)) :=
  propLogic71 _ _ _ Shared02.fact449 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic71 _ _ _ Shared02.fact434 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(T2Space (sp36)) :=
  propLogic71 _ _ _ Shared02.fact450 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic71 _ _ _ Shared02.fact430 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic71 _ _ _ Shared02.fact451 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic71 _ _ _ Shared02.fact444 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact13 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
private theorem fact14 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact15 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact16 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic23 _ _ _ fact12 fact15 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact17 : ¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space) :=
  propLogic15 _ _ _ fact3 fact16 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact18 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic66 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space) :=
  propLogic12 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact20 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic66 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic12 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact22 : ¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact23 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic66 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic66 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact26 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic49 _ _ _ fact2 fact25 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact27 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic49 _ _ _ fact26 fact25 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact28 : TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact29 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic67 _ _ _ fact28 Shared02.fact427 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : CompactSpace (sp36) :=
  propLogic67 _ _ _ fact12 Shared02.fact421 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : LocallyCompactSpace (sp36) :=
  propLogic67 _ _ _ fact27 Shared02.fact435 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact33 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
private theorem fact35 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic111 _ _ _ _ fact33 fact2 fact34 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact36 : PrespectralSpace TopologyByExample.FortTwoToC.Space :=
  propLogic59 _ _ _ fact35 fact27 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact37 : PrespectralSpace (sp36) :=
  propLogic67 _ _ _ fact36 Shared02.fact423 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic71 _ _ _ Shared02.fact418 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic20 _ _ _ fact39 fact15 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic66 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic71 _ _ _ Shared02.fact452 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : ¬(Finite (sp36)) :=
  propLogic66 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact45 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact46 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic112 _ _ _ _ fact12 fact2 fact13 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
private theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic98 _ _ _ _ fact2 fact45 fact46 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact48 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact49 : ¬(Countable (sp36)) :=
  propLogic66 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic113 _ _ _ _ fact12 fact3 fact46 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact51 : ¬(FirstCountableTopology (sp36)) :=
  propLogic66 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(SecondCountableTopology (sp36)) :=
  propLogic66 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : ¬(BaireSpace (sp36)) :=
  propLogic71 _ _ _ Shared02.fact416 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact55 : T0Space (sp36) :=
  propLogic67 _ _ _ fact54 Shared02.fact447 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : TopologyByExample.TDSpace (sp43) :=
  propLogic72 _ _ _ Shared00.fact464 Shared01.fact319 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact57 : ¬(T1Space (sp43)) :=
  propLogic61 _ _ _ Shared01.fact296 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact58 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact298 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact59 : ¬(T2Space (sp43)) :=
  propLogic61 _ _ _ Shared01.fact322 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact60 : TopologyByExample.DSpace (sp43) :=
  propLogic72 _ _ _ Shared00.fact455 Shared01.fact287 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact61 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic72 _ _ _ Shared00.fact468 Shared01.fact323 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact62 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact318 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact63 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic61 _ _ _ Shared01.fact253 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact314 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact65 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact257 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact66 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact269 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact67 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact284 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact68 : ¬(CompactSpace (sp43)) :=
  propLogic62 _ _ _ Shared00.fact449 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact69 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact299 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact70 : ¬(PrespectralSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact276 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic72 _ _ _ Shared00.fact448 Shared01.fact273 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact72 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact306 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact324 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact74 : ¬(Finite (sp43)) :=
  propLogic61 _ _ _ Shared01.fact289 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact75 : ¬(Countable (sp43)) :=
  propLogic62 _ _ _ Shared00.fact453 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact76 : ¬(FirstCountableTopology (sp43)) :=
  propLogic61 _ _ _ Shared01.fact293 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact77 : ¬(SecondCountableTopology (sp43)) :=
  propLogic61 _ _ _ Shared01.fact316 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact78 : ¬(BaireSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact268 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact79 : T0Space (sp43) :=
  propLogic72 _ _ _ Shared00.fact466 Shared01.fact321 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp53)))
private theorem fact80 : TopologyByExample.TDSpace (sp59) :=
  propLogic72 _ _ _ Shared00.fact464 Shared02.fact952 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact81 : T1Space (sp59) :=
  propLogic72 _ _ _ Shared00.fact467 Shared02.fact920 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact82 : TopologyByExample.KCSpace (sp59) :=
  propLogic72 _ _ _ Shared00.fact447 Shared02.fact934 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact83 : ¬(T2Space (sp59)) :=
  propLogic61 _ _ _ Shared00.fact173 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact84 : TopologyByExample.DSpace (sp59) :=
  propLogic72 _ _ _ Shared00.fact455 Shared02.fact940 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact85 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic72 _ _ _ Shared00.fact468 Shared02.fact935 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact86 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact957 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact87 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic61 _ _ _ Shared02.fact923 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact88 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact953 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact89 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact927 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact90 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact926 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact91 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact936 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact92 : ¬(CompactSpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact942 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact93 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact925 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact94 : ¬(PrespectralSpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact931 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact95 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic72 _ _ _ Shared00.fact448 Shared01.fact272 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact96 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic61 _ _ _ Shared02.fact950 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact97 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic61 _ _ _ Shared00.fact175 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact98 : ¬(Finite (sp59)) :=
  propLogic61 _ _ _ Shared02.fact943 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact99 : ¬(Countable (sp59)) :=
  propLogic62 _ _ _ Shared00.fact453 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact100 : ¬(FirstCountableTopology (sp59)) :=
  propLogic61 _ _ _ Shared02.fact947 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact101 : ¬(SecondCountableTopology (sp59)) :=
  propLogic61 _ _ _ Shared02.fact955 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact102 : ¬(BaireSpace (sp59)) :=
  propLogic61 _ _ _ Shared01.fact267 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact103 : T0Space (sp59) :=
  propLogic72 _ _ _ Shared00.fact466 Shared02.fact960 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp63)))
private theorem fact104 : TopologyByExample.TDSpace (sp60) :=
  propLogic72 _ _ _ Shared00.fact124 Shared01.fact243 («conditional_rule.sum-t-d» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact105 : T1Space (sp60) :=
  propLogic72 _ _ _ Shared00.fact99 Shared01.fact233 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact106 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic61 _ _ _ Shared01.fact239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact107 : ¬(T2Space (sp60)) :=
  propLogic61 _ _ _ Shared01.fact246 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact108 : TopologyByExample.DSpace (sp60) :=
  propLogic72 _ _ _ Shared00.fact120 Shared01.fact234 («conditional_rule.sum-d-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact109 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic72 _ _ _ Shared00.fact127 Shared01.fact247 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact110 : TopologyByExample.SoberSpace (sp60) :=
  propLogic72 _ _ _ Shared00.fact117 Shared01.fact242 («conditional_rule.sum-sober» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact111 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic62 _ _ _ Shared00.fact102 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact112 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic62 _ _ _ Shared00.fact125 («conditional_rule.sum-scott» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact113 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic62 _ _ _ Shared00.fact105 («conditional_rule.sum-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact114 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic62 _ _ _ Shared00.fact114 («conditional_rule.sum-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact115 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic62 _ _ _ Shared00.fact118 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact116 : ¬(CompactSpace (sp60)) :=
  propLogic62 _ _ _ Shared00.fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact117 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic62 _ _ _ Shared00.fact113 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact118 : ¬(PrespectralSpace (sp60)) :=
  propLogic62 _ _ _ Shared00.fact104 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact119 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic72 _ _ _ Shared00.fact115 Shared01.fact223 («conditional_rule.sum-coherent» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact120 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic62 _ _ _ Shared00.fact123 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact121 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic62 _ _ _ Shared00.fact100 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact122 : ¬(Finite (sp60)) :=
  propLogic62 _ _ _ Shared00.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact123 : ¬(Countable (sp60)) :=
  propLogic62 _ _ _ Shared00.fact119 («conditional_rule.sum-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact124 : ¬(FirstCountableTopology (sp60)) :=
  propLogic61 _ _ _ Shared01.fact238 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact125 : ¬(SecondCountableTopology (sp60)) :=
  propLogic61 _ _ _ Shared01.fact241 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact126 : ¬(BaireSpace (sp60)) :=
  propLogic62 _ _ _ Shared00.fact108 («conditional_rule.sum-baire» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact127 : T0Space (sp60) :=
  propLogic72 _ _ _ Shared00.fact126 Shared01.fact245 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact128 : TopologyByExample.TDSpace (sp44) :=
  propLogic36 _ _ fact80 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition129 : Nonempty ℝ := by
  have h254 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition130 : Nonempty (ℝ × ℝ) := by
  have h255 : Nonempty ℝ := condition129
  let : Nonempty ℝ := h255
  have h256 : Nonempty ℝ := condition129
  let : Nonempty ℝ := h256
  have h253 : Nonempty (ℝ × ℝ) := inferInstance
  exact h253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition131 : Nonempty (sp59) := by
  have h257 : Nonempty (ℝ × ℝ) := condition130
  let : Nonempty (ℝ × ℝ) := h257
  have h252 : Nonempty (sp59) := inferInstance
  exact h252
private theorem fact132 : ¬(T1Space (sp44)) :=
  have _h258 : Nonempty (sp59) := condition131
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact133 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h261 : Nonempty (sp59) := condition131
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact134 : ¬(T2Space (sp44)) :=
  have _h264 : Nonempty (sp59) := condition131
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact135 : TopologyByExample.DSpace (sp44) :=
  propLogic36 _ _ fact84 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact136 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic36 _ _ fact85 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact137 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic35 _ _ fact86 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact138 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic35 _ _ fact87 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact139 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic35 _ _ fact88 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact140 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic35 _ _ fact89 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact141 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic35 _ _ fact90 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact142 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic35 _ _ fact91 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact143 : CompactSpace (sp44) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact144 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic35 _ _ fact93 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact145 : ¬(PrespectralSpace (sp44)) :=
  propLogic35 _ _ fact94 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact146 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic36 _ _ fact95 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact147 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic35 _ _ fact96 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact148 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h293 : Nonempty (sp59) := condition131
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact149 : ¬(Finite (sp44)) :=
  propLogic35 _ _ fact98 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact150 : ¬(Countable (sp44)) :=
  propLogic35 _ _ fact99 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact151 : ¬(FirstCountableTopology (sp44)) :=
  propLogic35 _ _ fact100 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact152 : ¬(SecondCountableTopology (sp44)) :=
  propLogic35 _ _ fact101 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact153 : ¬(BaireSpace (sp44)) :=
  propLogic35 _ _ fact102 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact154 : T0Space (sp44) :=
  propLogic36 _ _ fact103 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact155 : T1Space (sp66) :=
  propLogic30 _ _ Shared00.fact99 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact156 : TopologyByExample.TDSpace (sp66) :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp66)))
private theorem fact157 : TopologyByExample.TDSpace (sp55) :=
  propLogic72 _ _ _ Shared01.fact243 fact156 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact158 : T1Space (sp55) :=
  propLogic72 _ _ _ Shared01.fact233 fact155 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact159 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic62 _ _ _ Shared01.fact239 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact160 : ¬(T2Space (sp66)) :=
  propLogic33 _ _ _ Shared00.fact112 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact161 : ¬(T2Space (sp55)) :=
  propLogic61 _ _ _ fact160 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact162 : TopologyByExample.DSpace (sp66) :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp66)))
private theorem fact163 : TopologyByExample.DSpace (sp55) :=
  propLogic72 _ _ _ Shared01.fact234 fact162 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact164 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic34 _ _ _ _ _ _ _ _ _ _ Shared00.fact98 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact165 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic72 _ _ _ Shared01.fact247 fact164 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact166 : TopologyByExample.SoberSpace (sp66) :=
  propLogic29 _ _ _ _ _ _ _ _ _ _ Shared00.fact98 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact167 : TopologyByExample.SoberSpace (sp55) :=
  propLogic72 _ _ _ Shared01.fact242 fact166 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact168 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact169 : TotallyDisconnectedSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact170 : ¬(LocallyConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic96 _ _ _ fact169 Shared00.fact101 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
private theorem fact171 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact172 : ¬(LocallyPathConnectedSpace (sp66)) :=
  propLogic32 _ _ fact171 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact173 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp66)))
private theorem fact174 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic61 _ _ _ fact173 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact175 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic12 _ _ _ fact156 fact173 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp66)))
private theorem fact176 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic61 _ _ _ fact175 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact177 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic27 _ _ _ _ _ _ _ _ _ _ Shared00.fact113 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact178 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp66)))
private theorem fact179 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp66)))
private theorem fact180 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic61 _ _ _ fact179 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact181 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic61 _ _ _ fact178 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact182 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic11 _ _ _ fact166 fact177 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp66)))
private theorem fact183 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic61 _ _ _ fact182 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact184 : CompactSpace (sp66) :=
  propLogic26 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact185 : CompactSpace (sp55) :=
  propLogic72 _ _ _ Shared01.fact224 fact184 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact186 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic61 _ _ _ fact177 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact187 : ¬(PrespectralSpace (sp66)) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp66)))
private theorem fact188 : ¬(PrespectralSpace (sp55)) :=
  propLogic61 _ _ _ fact187 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact189 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic78 _ _ _ _ _ _ _ _ _ _ Shared00.fact98 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact190 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic72 _ _ _ Shared01.fact223 fact189 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact191 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic32 _ _ Shared00.fact123 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ErdosSpace)))
private theorem fact192 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic61 _ _ _ fact191 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic32 _ _ Shared00.fact100 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact194 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic61 _ _ _ fact193 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact195 : ¬(Finite (sp66)) :=
  propLogic31 _ _ Shared00.fact121 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact196 : ¬(Finite (sp55)) :=
  propLogic61 _ _ _ fact195 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact197 : ¬(Countable (sp66)) :=
  propLogic31 _ _ Shared00.fact119 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact198 : ¬(Countable (sp55)) :=
  propLogic61 _ _ _ fact197 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact199 : TopologyByExample.KCSpace (sp66) :=
  propLogic110 _ _ _ _ _ _ _ _ _ _ Shared00.fact98 Shared00.fact122 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact200 : TopologyByExample.UniqueSequentialLimitsSpace (sp66) :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp66)))
private theorem fact201 : ¬(FirstCountableTopology (sp66)) :=
  propLogic15 _ _ _ fact200 fact160 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp66)))
private theorem fact202 : ¬(FirstCountableTopology (sp55)) :=
  propLogic61 _ _ _ fact201 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact203 : ¬(SecondCountableTopology (sp66)) :=
  propLogic3 _ _ fact201 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp66)))
private theorem fact204 : ¬(SecondCountableTopology (sp55)) :=
  propLogic61 _ _ _ fact203 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact205 : ¬(BaireSpace (sp66)) :=
  propLogic25 _ _ _ _ _ _ _ _ _ _ Shared00.fact108 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact206 : ¬(BaireSpace (sp55)) :=
  propLogic61 _ _ _ fact205 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact207 : T0Space (sp66) :=
  propLogic30 _ _ Shared00.fact126 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact208 : T0Space (sp55) :=
  propLogic72 _ _ _ Shared01.fact245 fact207 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact209 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic71 _ _ _ Shared00.fact689 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact210 : ¬(T1Space (sp23)) :=
  propLogic66 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact211 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic66 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact212 : ¬(T2Space (sp23)) :=
  propLogic66 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact213 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic71 _ _ _ Shared00.fact680 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact214 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic71 _ _ _ Shared00.fact693 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact215 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic71 _ _ _ Shared00.fact688 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact216 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic71 _ _ _ Shared00.fact670 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact217 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic71 _ _ _ Shared00.fact686 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact218 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic71 _ _ _ Shared00.fact671 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact219 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic71 _ _ _ Shared00.fact673 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact220 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic67 _ _ _ Shared02.fact83 Shared00.fact678 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact221 : CompactSpace (sp23) :=
  propLogic67 _ _ _ Shared02.fact74 Shared00.fact676 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact222 : LocallyCompactSpace (sp23) :=
  propLogic67 _ _ _ Shared02.fact99 Shared00.fact684 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact223 : PrespectralSpace (sp23) :=
  propLogic67 _ _ _ Shared02.fact78 Shared00.fact677 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact224 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic67 _ _ _ Shared02.fact71 Shared00.fact675 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact225 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic66 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact226 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic66 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact227 : ¬(Finite (sp23)) :=
  propLogic66 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact228 : ¬(Countable (sp23)) :=
  propLogic66 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact229 : ¬(FirstCountableTopology (sp23)) :=
  propLogic71 _ _ _ Shared00.fact682 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact230 : ¬(SecondCountableTopology (sp23)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact231 : ¬(BaireSpace (sp23)) :=
  propLogic71 _ _ _ Shared00.fact672 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact232 : T0Space (sp23) :=
  propLogic67 _ _ _ Shared02.fact117 Shared00.fact690 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact233 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic71 _ _ _ Shared00.fact659 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact234 : ¬(T1Space (sp33)) :=
  propLogic66 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact235 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic66 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact236 : ¬(T2Space (sp33)) :=
  propLogic66 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact237 : TopologyByExample.DSpace (sp33) :=
  propLogic67 _ _ _ Shared02.fact86 Shared00.fact649 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact238 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic71 _ _ _ Shared00.fact665 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact239 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic71 _ _ _ Shared00.fact658 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact240 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic71 _ _ _ Shared00.fact636 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact241 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic71 _ _ _ Shared00.fact655 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact242 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic71 _ _ _ Shared00.fact637 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact243 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic71 _ _ _ Shared00.fact639 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact244 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic67 _ _ _ Shared02.fact83 Shared00.fact645 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact245 : CompactSpace (sp33) :=
  propLogic67 _ _ _ Shared02.fact74 Shared00.fact643 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact246 : LocallyCompactSpace (sp33) :=
  propLogic67 _ _ _ Shared02.fact99 Shared00.fact654 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact247 : PrespectralSpace (sp33) :=
  propLogic67 _ _ _ Shared02.fact78 Shared00.fact644 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact248 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic67 _ _ _ Shared02.fact71 Shared00.fact641 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact249 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic66 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact250 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic66 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact251 : ¬(Finite (sp33)) :=
  propLogic66 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact252 : ¬(Countable (sp33)) :=
  propLogic66 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact253 : ¬(FirstCountableTopology (sp33)) :=
  propLogic71 _ _ _ Shared00.fact651 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact254 : ¬(SecondCountableTopology (sp33)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact255 : ¬(BaireSpace (sp33)) :=
  propLogic71 _ _ _ Shared00.fact638 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact256 : T0Space (sp33) :=
  propLogic67 _ _ _ Shared02.fact117 Shared00.fact660 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact257 : TopologyByExample.TDSpace (sp38) :=
  propLogic72 _ _ _ Shared02.fact116 Shared03.fact776 («conditional_rule.sum-t-d» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact258 : ¬(T1Space (sp38)) :=
  propLogic62 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact259 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact767 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact260 : ¬(T2Space (sp38)) :=
  propLogic61 _ _ _ Shared03.fact782 («conditional_rule.sum-t2» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact261 : TopologyByExample.DSpace (sp38) :=
  propLogic72 _ _ _ Shared02.fact86 Shared03.fact763 («conditional_rule.sum-d-space» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact262 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact766 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact263 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact773 («conditional_rule.sum-sober» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact264 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic61 _ _ _ Shared03.fact400 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact265 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact770 («conditional_rule.sum-scott» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact266 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact405 («conditional_rule.sum-b-space» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact267 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact404 («conditional_rule.sum-c-space» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact268 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic72 _ _ _ Shared02.fact83 Shared03.fact422 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact269 : CompactSpace (sp38) :=
  propLogic72 _ _ _ Shared02.fact74 Shared03.fact414 («conditional_rule.sum-compact» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact270 : LocallyCompactSpace (sp38) :=
  propLogic72 _ _ _ Shared02.fact99 Shared03.fact421 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact271 : PrespectralSpace (sp38) :=
  propLogic72 _ _ _ Shared02.fact78 Shared03.fact417 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact272 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic72 _ _ _ Shared02.fact71 Shared00.fact6 («conditional_rule.sum-coherent» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact273 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic62 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact274 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact786 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact275 : ¬(Finite (sp38)) :=
  propLogic61 _ _ _ Shared00.fact14 («conditional_rule.sum-finite» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact276 : ¬(Countable (sp38)) :=
  propLogic62 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact277 : ¬(FirstCountableTopology (sp38)) :=
  propLogic61 _ _ _ Shared03.fact399 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact278 : ¬(SecondCountableTopology (sp38)) :=
  propLogic61 _ _ _ Shared03.fact432 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact279 : ¬(BaireSpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact407 («conditional_rule.sum-baire» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact280 : T0Space (sp38) :=
  propLogic72 _ _ _ Shared02.fact117 Shared03.fact437 («conditional_rule.sum-t0» (X := (sp61)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact281 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact282 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact283 : TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact282 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact284 : TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact285 : TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact282 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact286 : TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic2 _ _ fact284 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact287 : TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact288 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
private theorem fact289 : ¬(DiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact288 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact290 : ¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic15 _ _ _ fact282 fact289 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact291 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic12 _ _ _ fact283 fact290 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact292 : ¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic12 _ _ _ fact283 fact290 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact293 : ¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact292 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact294 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition295 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := by
  have h582 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  exact h582
private theorem fact296 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h583 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := condition295
  propLogic0 _ _ fact294 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact297 : ¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic96 _ _ _ fact286 fact296 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact298 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic11 _ _ _ fact287 fact297 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact299 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic15 _ _ _ fact281 fact288 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact300 : ¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact301 : TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact284 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact302 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact299 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact303 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact304 : ¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact288 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact305 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
private theorem fact306 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact305 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact307 : ¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact308 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
private theorem fact309 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact310 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact309 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact311 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact312 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact282 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact313 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic41 _ _ _ Shared03.fact434 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact314 : ¬(T1Space (sp47)) :=
  propLogic41 _ _ _ Shared02.fact516 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact315 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic41 _ _ _ Shared02.fact729 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact316 : ¬(T2Space (sp47)) :=
  propLogic40 _ _ _ Shared00.fact173 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact317 : TopologyByExample.DSpace (sp47) :=
  propLogic42 _ _ _ Shared02.fact386 Shared02.fact940 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact318 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic42 _ _ _ Shared02.fact388 Shared02.fact935 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact319 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic40 _ _ _ Shared02.fact957 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact320 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic40 _ _ _ Shared02.fact923 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact321 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic40 _ _ _ Shared02.fact953 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact322 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic40 _ _ _ Shared02.fact927 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact323 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic40 _ _ _ Shared02.fact926 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact324 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic40 _ _ _ Shared02.fact936 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact325 : ¬(CompactSpace (sp47)) :=
  propLogic40 _ _ _ Shared02.fact942 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact326 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic40 _ _ _ Shared02.fact925 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact327 : ¬(PrespectralSpace (sp47)) :=
  propLogic40 _ _ _ Shared02.fact931 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact328 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic42 _ _ _ Shared02.fact829 Shared01.fact272 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact329 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic40 _ _ _ Shared02.fact950 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact330 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic40 _ _ _ Shared00.fact175 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact331 : ¬(Finite (sp47)) :=
  propLogic40 _ _ _ Shared02.fact943 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact332 : Countable (sp47) :=
  propLogic42 _ _ _ Shared03.fact428 Shared02.fact938 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact333 : ¬(FirstCountableTopology (sp47)) :=
  propLogic40 _ _ _ Shared02.fact947 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact334 : ¬(SecondCountableTopology (sp47)) :=
  propLogic40 _ _ _ Shared02.fact955 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact335 : ¬(BaireSpace (sp47)) :=
  propLogic40 _ _ _ Shared01.fact267 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact336 : T0Space (sp47) :=
  propLogic42 _ _ _ Shared03.fact438 Shared02.fact960 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact337 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic35 _ _ fact313 («conditional_rule.open-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition338 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h661 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition339 : Nonempty (sp47) := by
  have h662 : Nonempty TopologyByExample.NatTopScottSpace := condition338
  let : Nonempty TopologyByExample.NatTopScottSpace := h662
  have h660 : Nonempty (sp47) := inferInstance
  exact h660
private theorem fact340 : ¬(T1Space (sp29)) :=
  have _h663 : Nonempty (sp47) := condition339
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact341 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h666 : Nonempty (sp47) := condition339
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact342 : ¬(T2Space (sp29)) :=
  have _h669 : Nonempty (sp47) := condition339
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact343 : TopologyByExample.DSpace (sp29) :=
  propLogic36 _ _ fact317 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact344 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic36 _ _ fact318 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact345 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic35 _ _ fact319 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact346 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic35 _ _ fact320 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact347 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic35 _ _ fact321 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact348 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic35 _ _ fact322 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact349 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic35 _ _ fact323 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact350 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic35 _ _ fact324 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact351 : CompactSpace (sp29) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact352 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic35 _ _ fact326 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact353 : ¬(PrespectralSpace (sp29)) :=
  propLogic35 _ _ fact327 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact354 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic36 _ _ fact328 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact355 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic35 _ _ fact329 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact356 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h698 : Nonempty (sp47) := condition339
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact357 : ¬(Finite (sp29)) :=
  propLogic35 _ _ fact331 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact358 : Countable (sp29) :=
  propLogic36 _ _ fact332 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact359 : ¬(FirstCountableTopology (sp29)) :=
  propLogic35 _ _ fact333 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact360 : ¬(SecondCountableTopology (sp29)) :=
  propLogic35 _ _ fact334 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact361 : ¬(BaireSpace (sp29)) :=
  propLogic35 _ _ fact335 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact362 : T0Space (sp29) :=
  propLogic36 _ _ fact336 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact363 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic61 _ _ _ Shared02.fact514 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact364 : ¬(T1Space (sp35)) :=
  propLogic61 _ _ _ Shared02.fact517 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact365 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic61 _ _ _ Shared02.fact508 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact366 : ¬(T2Space (sp35)) :=
  propLogic61 _ _ _ Shared02.fact519 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact367 : TopologyByExample.DSpace (sp64) :=
  propLogic49 _ _ _ Shared03.fact730 Shared03.fact122 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact368 : TopologyByExample.DSpace (sp35) :=
  propLogic72 _ _ _ fact367 Shared02.fact501 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact369 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic61 _ _ _ Shared02.fact520 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact370 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic61 _ _ _ Shared02.fact513 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact371 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic61 _ _ _ Shared02.fact484 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact372 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic61 _ _ _ Shared02.fact511 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact373 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic61 _ _ _ Shared02.fact487 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact374 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic61 _ _ _ Shared02.fact489 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact375 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic49 _ _ _ Shared03.fact690 Shared03.fact119 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact376 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic72 _ _ _ fact375 Shared02.fact499 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition377 : Nonempty TopologyByExample.Telophase := by
  have h742 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition378 : Nonempty (WithDiscreteTopology ℝ) := by
  have h745 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h745
  have h746 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h745
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h746
  have h744 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h745
    let h_infinite := h746
    exact (inferInstance))
  exact h744
private theorem fact379 : ¬(CompactSpace (sp64)) :=
  have _h743 : Nonempty TopologyByExample.Telophase := condition377
  have _h747 : Nonempty (WithDiscreteTopology ℝ) := condition378
  propLogic40 _ _ _ Shared03.fact114 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact380 : ¬(CompactSpace (sp35)) :=
  propLogic62 _ _ _ fact379 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact381 : LocallyCompactSpace (sp64) :=
  propLogic49 _ _ _ Shared03.fact689 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact382 : LocallyCompactSpace (sp35) :=
  propLogic72 _ _ _ fact381 Shared02.fact509 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact383 : ¬(PrespectralSpace (sp64)) :=
  have _h756 : Nonempty TopologyByExample.Telophase := condition377
  have _h757 : Nonempty (WithDiscreteTopology ℝ) := condition378
  propLogic41 _ _ _ Shared03.fact669 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact384 : ¬(PrespectralSpace (sp35)) :=
  propLogic62 _ _ _ fact383 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact385 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  have _h762 : Nonempty TopologyByExample.Telophase := condition377
  have _h763 : Nonempty (WithDiscreteTopology ℝ) := condition378
  propLogic90 _ _ _ _ _ Shared03.fact682 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact386 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic62 _ _ _ fact385 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact387 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h768 : Nonempty TopologyByExample.Telophase := condition377
  have _h769 : Nonempty (WithDiscreteTopology ℝ) := condition378
  propLogic40 _ _ _ Shared03.fact124 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact388 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic62 _ _ _ fact387 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact389 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic61 _ _ _ Shared02.fact523 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact390 : ¬(Finite (sp35)) :=
  propLogic61 _ _ _ Shared02.fact505 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact391 : ¬(Countable (sp64)) :=
  have _h778 : Nonempty TopologyByExample.Telophase := condition377
  have _h779 : Nonempty (WithDiscreteTopology ℝ) := condition378
  propLogic40 _ _ _ Shared03.fact120 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact392 : ¬(Countable (sp35)) :=
  propLogic62 _ _ _ fact391 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact393 : FirstCountableTopology (sp64) :=
  propLogic49 _ _ _ Shared03.fact703 Shared03.fact123 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact394 : FirstCountableTopology (sp35) :=
  propLogic72 _ _ _ fact393 Shared02.fact506 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact395 : ¬(SecondCountableTopology (sp64)) :=
  have _h788 : Nonempty TopologyByExample.Telophase := condition377
  propLogic32 _ _ Shared03.fact127 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact396 : ¬(SecondCountableTopology (sp35)) :=
  propLogic62 _ _ _ fact395 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact397 : ¬(BaireSpace (sp35)) :=
  propLogic61 _ _ _ Shared02.fact488 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact398 : T0Space (sp64) :=
  propLogic49 _ _ _ Shared03.fact718 Shared03.fact129 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact399 : T0Space (sp35) :=
  propLogic72 _ _ _ fact398 Shared02.fact515 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact400 : ¬(T1Space (sp51)) :=
  propLogic71 _ _ _ Shared02.fact633 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact401 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic71 _ _ _ Shared02.fact621 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact402 : ¬(T2Space (sp51)) :=
  propLogic71 _ _ _ Shared02.fact634 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact403 : ¬(CompactSpace (sp51)) :=
  propLogic71 _ _ _ Shared03.fact927 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact404 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic71 _ _ _ Shared02.fact636 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact405 : TopologyByExample.TDSpace (sp28) :=
  propLogic72 _ _ _ Shared02.fact116 Shared03.fact717 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact406 : ¬(T1Space (sp28)) :=
  propLogic62 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact408 : ¬(T2Space (sp28)) :=
  propLogic62 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact409 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic61 _ _ _ Shared03.fact701 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact410 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic61 _ _ _ Shared03.fact724 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact411 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic61 _ _ _ Shared03.fact715 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact412 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic61 _ _ _ Shared03.fact674 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact413 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic61 _ _ _ Shared03.fact711 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic61 _ _ _ Shared03.fact675 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic61 _ _ _ Shared03.fact681 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact416 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic72 _ _ _ Shared02.fact83 Shared03.fact694 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact417 : CompactSpace (sp28) :=
  propLogic72 _ _ _ Shared02.fact74 Shared03.fact687 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact418 : LocallyCompactSpace (sp28) :=
  propLogic72 _ _ _ Shared02.fact99 Shared03.fact709 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact419 : ¬(PrespectralSpace (sp28)) :=
  propLogic61 _ _ _ Shared03.fact688 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact420 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic61 _ _ _ Shared03.fact683 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact421 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact422 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic62 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact423 : ¬(Finite (sp28)) :=
  propLogic62 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact424 : ¬(Countable (sp28)) :=
  propLogic62 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact425 : FirstCountableTopology (sp28) :=
  propLogic72 _ _ _ Shared02.fact93 Shared03.fact705 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact426 : ¬(SecondCountableTopology (sp28)) :=
  propLogic62 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact427 : ¬(BaireSpace (sp28)) :=
  propLogic61 _ _ _ Shared03.fact677 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact428 : T0Space (sp28) :=
  propLogic72 _ _ _ Shared02.fact117 Shared03.fact719 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact429 : TopologyByExample.TDSpace (sp20) :=
  propLogic67 _ _ _ Shared02.fact116 Shared02.fact446 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact430 : ¬(T1Space (sp20)) :=
  propLogic66 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic66 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact432 : ¬(T2Space (sp20)) :=
  propLogic66 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact433 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic71 _ _ _ Shared02.fact430 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact434 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic71 _ _ _ Shared02.fact451 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact435 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic71 _ _ _ Shared02.fact444 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact436 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic71 _ _ _ Shared02.fact413 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact437 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic71 _ _ _ Shared02.fact437 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact438 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic71 _ _ _ Shared02.fact414 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact439 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic71 _ _ _ Shared02.fact417 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact440 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic67 _ _ _ Shared02.fact83 Shared02.fact427 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact441 : CompactSpace (sp20) :=
  propLogic67 _ _ _ Shared02.fact74 Shared02.fact421 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact442 : LocallyCompactSpace (sp20) :=
  propLogic67 _ _ _ Shared02.fact99 Shared02.fact435 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact443 : PrespectralSpace (sp20) :=
  propLogic67 _ _ _ Shared02.fact78 Shared02.fact423 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact444 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic71 _ _ _ Shared02.fact418 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact445 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic66 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact446 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic66 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact447 : ¬(Finite (sp20)) :=
  propLogic66 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact448 : ¬(Countable (sp20)) :=
  propLogic66 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact449 : FirstCountableTopology (sp20) :=
  propLogic67 _ _ _ Shared02.fact93 Shared02.fact433 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(SecondCountableTopology (sp20)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact451 : ¬(BaireSpace (sp20)) :=
  propLogic71 _ _ _ Shared02.fact416 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact452 : T0Space (sp20) :=
  propLogic67 _ _ _ Shared02.fact117 Shared02.fact447 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact453 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact514 («conditional_rule.sum-t-d» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact454 : ¬(T1Space (sp4)) :=
  propLogic61 _ _ _ Shared02.fact517 («conditional_rule.sum-t1» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact455 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact508 («conditional_rule.sum-kc-space» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact456 : ¬(T2Space (sp4)) :=
  propLogic61 _ _ _ Shared02.fact519 («conditional_rule.sum-t2» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact457 : TopologyByExample.DSpace (sp41) :=
  propLogic59 _ _ _ Shared02.fact86 Shared02.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact458 : TopologyByExample.DSpace (sp4) :=
  propLogic72 _ _ _ fact457 Shared02.fact501 («conditional_rule.sum-d-space» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact459 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact520 («conditional_rule.sum-well-filtered» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact460 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact513 («conditional_rule.sum-sober» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact461 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic61 _ _ _ Shared02.fact484 («conditional_rule.sum-alexandrov» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact462 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact511 («conditional_rule.sum-scott» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact463 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact487 («conditional_rule.sum-b-space» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact464 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact489 («conditional_rule.sum-c-space» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact465 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic59 _ _ _ Shared02.fact83 Shared02.fact13 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact466 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic72 _ _ _ fact465 Shared02.fact499 («conditional_rule.sum-core-compact» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact467 : CompactSpace (sp41) :=
  propLogic59 _ _ _ Shared02.fact74 Shared02.fact12 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact468 : CompactSpace (sp4) :=
  propLogic72 _ _ _ fact467 Shared02.fact494 («conditional_rule.sum-compact» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact469 : LocallyCompactSpace (sp41) :=
  propLogic59 _ _ _ Shared02.fact99 Shared02.fact7 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact470 : LocallyCompactSpace (sp4) :=
  propLogic72 _ _ _ fact469 Shared02.fact509 («conditional_rule.sum-locally-compact» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact471 : PrespectralSpace (sp41) :=
  propLogic59 _ _ _ Shared02.fact78 Shared02.fact6 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact472 : PrespectralSpace (sp4) :=
  propLogic72 _ _ _ fact471 Shared02.fact496 («conditional_rule.sum-compact-open-basis» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition473 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h946 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h946
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition474 : Nonempty (sp61) := by
  have h947 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition473
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h947
  have h945 : Nonempty (sp61) := inferInstance
  exact h945
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition475 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h949 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h949
private theorem fact476 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  have _h948 : Nonempty (sp61) := condition474
  have _h950 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic79 _ _ _ _ _ Shared02.fact11 («conditional_rule.product-coherent-transfers» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact477 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic62 _ _ _ fact476 («conditional_rule.sum-coherent» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact478 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  have _h955 : Nonempty (sp61) := condition474
  have _h956 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact20 («conditional_rule.product-noetherian» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact479 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic62 _ _ _ fact478 («conditional_rule.sum-noetherian» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact480 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact523 («conditional_rule.sum-zero-dimensional» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact481 : ¬(Finite (sp4)) :=
  propLogic61 _ _ _ Shared02.fact505 («conditional_rule.sum-finite» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact482 : ¬(Countable (sp41)) :=
  have _h965 : Nonempty (sp61) := condition474
  have _h966 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact14 («conditional_rule.product-countable» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact483 : ¬(Countable (sp4)) :=
  propLogic62 _ _ _ fact482 («conditional_rule.sum-countable» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact484 : FirstCountableTopology (sp41) :=
  propLogic59 _ _ _ Shared02.fact93 Shared02.fact18 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact485 : FirstCountableTopology (sp4) :=
  propLogic72 _ _ _ fact484 Shared02.fact506 («conditional_rule.sum-first-countable» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact486 : ¬(SecondCountableTopology (sp41)) :=
  have _h975 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic32 _ _ Shared02.fact105 («conditional_rule.product-second-countable-first-factor» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact487 : ¬(SecondCountableTopology (sp4)) :=
  propLogic62 _ _ _ fact486 («conditional_rule.sum-second-countable» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact488 : ¬(BaireSpace (sp4)) :=
  propLogic61 _ _ _ Shared02.fact488 («conditional_rule.sum-baire» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact489 : T0Space (sp41) :=
  propLogic59 _ _ _ Shared02.fact117 Shared02.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact490 : T0Space (sp4) :=
  propLogic72 _ _ _ fact489 Shared02.fact515 («conditional_rule.sum-t0» (X := (sp41)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact491 : TopologyByExample.TDSpace (sp30) :=
  propLogic67 _ _ _ Shared02.fact116 Shared02.fact305 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact492 : ¬(T1Space (sp30)) :=
  propLogic66 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact493 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic66 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact494 : ¬(T2Space (sp30)) :=
  propLogic66 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact495 : TopologyByExample.DSpace (sp30) :=
  propLogic67 _ _ _ Shared02.fact86 Shared02.fact284 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact496 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic71 _ _ _ Shared02.fact312 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact497 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic71 _ _ _ Shared02.fact302 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact498 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic71 _ _ _ Shared02.fact266 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact499 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic71 _ _ _ Shared02.fact296 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact500 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic71 _ _ _ Shared02.fact268 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact501 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic71 _ _ _ Shared02.fact277 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact502 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic67 _ _ _ Shared02.fact83 Shared01.fact398 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact503 : CompactSpace (sp30) :=
  propLogic67 _ _ _ Shared02.fact74 Shared01.fact393 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact504 : LocallyCompactSpace (sp30) :=
  propLogic67 _ _ _ Shared02.fact99 Shared01.fact410 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact505 : PrespectralSpace (sp30) :=
  propLogic67 _ _ _ Shared02.fact78 Shared01.fact395 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact506 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic71 _ _ _ Shared02.fact279 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact507 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic66 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact508 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic66 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact509 : ¬(Finite (sp30)) :=
  propLogic66 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact510 : ¬(Countable (sp30)) :=
  propLogic66 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact511 : FirstCountableTopology (sp30) :=
  propLogic67 _ _ _ Shared02.fact93 Shared02.fact290 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact512 : ¬(SecondCountableTopology (sp30)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact513 : ¬(BaireSpace (sp30)) :=
  propLogic71 _ _ _ Shared02.fact275 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact514 : T0Space (sp30) :=
  propLogic67 _ _ _ Shared02.fact117 Shared02.fact308 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact515 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
private theorem fact516 : T2Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact515 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact517 : T1Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact516 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
private theorem fact518 : TopologyByExample.TDSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact517 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.DoubleArrow)))
private theorem fact519 : TopologyByExample.TDSpace (sp50) :=
  propLogic67 _ _ _ fact518 Shared02.fact305 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact520 : T1Space (sp50) :=
  propLogic67 _ _ _ fact517 Shared01.fact421 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact521 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic71 _ _ _ Shared01.fact409 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact522 : ¬(T2Space (sp50)) :=
  propLogic71 _ _ _ Shared01.fact423 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact523 : TopologyByExample.DSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact517 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact524 : TopologyByExample.DSpace (sp50) :=
  propLogic67 _ _ _ fact523 Shared02.fact284 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact525 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic71 _ _ _ Shared02.fact312 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact526 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic71 _ _ _ Shared02.fact302 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact527 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
private theorem fact528 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
private theorem fact529 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic15 _ _ _ fact527 fact528 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact530 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic0 _ _ fact529 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact531 : ¬(AlexandrovDiscrete TopologyByExample.DoubleArrow) :=
  propLogic15 _ _ _ fact517 fact530 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
private theorem fact532 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic66 _ _ _ fact531 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact533 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow) :=
  propLogic12 _ _ _ fact518 fact531 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact534 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic66 _ _ _ fact533 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact535 : ¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow) :=
  propLogic12 _ _ _ fact518 fact531 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact536 : ¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow) :=
  propLogic0 _ _ fact535 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact537 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic66 _ _ _ fact536 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact538 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic66 _ _ _ fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact539 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact540 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1080 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h1079 : CompactSpace TopologyByExample.DoubleArrow := propLogic1 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact539 h1080
    exact h1079
private theorem fact541 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact540 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact542 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic49 _ _ _ fact516 fact541 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem fact543 : LocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic49 _ _ _ fact542 fact541 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact544 : TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact545 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic67 _ _ _ fact544 Shared01.fact398 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact546 : CompactSpace (sp50) :=
  propLogic67 _ _ _ fact540 Shared01.fact393 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact547 : LocallyCompactSpace (sp50) :=
  propLogic67 _ _ _ fact543 Shared01.fact410 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact548 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact515 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact549 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic80 _ _ _ _ fact516 fact548 fact541 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
private theorem fact550 : PrespectralSpace TopologyByExample.DoubleArrow :=
  propLogic59 _ _ _ fact549 fact543 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.DoubleArrow)))
private theorem fact551 : PrespectralSpace (sp50) :=
  propLogic67 _ _ _ fact550 Shared01.fact395 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact552 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic71 _ _ _ Shared02.fact279 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact553 : TopologyByExample.SoberSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact516 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.DoubleArrow)))
private theorem fact554 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
private theorem fact555 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
private theorem fact556 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow) :=
  propLogic89 _ _ _ _ fact553 fact554 fact555 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact557 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic66 _ _ _ fact556 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact558 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic71 _ _ _ Shared01.fact425 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact559 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic0 _ _ fact528 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact560 : ¬(Finite (sp50)) :=
  propLogic66 _ _ _ fact559 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact561 : ¬(Countable (sp50)) :=
  propLogic66 _ _ _ fact555 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact562 : FirstCountableTopology (sp50) :=
  propLogic67 _ _ _ fact554 Shared02.fact290 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact563 : ¬(SecondCountableTopology (sp50)) :=
  propLogic66 _ _ _ fact528 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact564 : ¬(BaireSpace (sp50)) :=
  propLogic71 _ _ _ Shared02.fact275 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact565 : T0Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact517 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
private theorem fact566 : T0Space (sp50) :=
  propLogic67 _ _ _ fact565 Shared02.fact308 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact567 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic66 _ _ _ Shared03.fact496 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact568 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic61 _ _ _ fact567 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact569 : ¬(T1Space (sp1)) :=
  propLogic62 _ _ _ Shared03.fact720 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact570 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic62 _ _ _ Shared03.fact707 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact571 : ¬(T2Space (sp1)) :=
  propLogic62 _ _ _ Shared03.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact572 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic62 _ _ _ Shared03.fact700 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact573 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic62 _ _ _ Shared03.fact713 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact574 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic62 _ _ _ Shared03.fact714 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact575 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic66 _ _ _ Shared03.fact497 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact576 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic61 _ _ _ fact575 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact577 : TopologyByExample.CSpace (sp39) :=
  propLogic59 _ _ _ Shared02.fact70 Shared03.fact290 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact578 : TopologyByExample.DSpace (sp39) :=
  propLogic59 _ _ _ Shared02.fact86 Shared03.fact297 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact579 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic21 _ _ _ fact577 fact578 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp39)))
private theorem fact580 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact1033 fact579 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact581 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic72 _ _ _ Shared03.fact1032 fact580 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact582 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic66 _ _ _ Shared03.fact501 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact583 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic61 _ _ _ fact582 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact584 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic66 _ _ _ Shared03.fact500 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact585 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic61 _ _ _ fact584 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact586 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic59 _ _ _ Shared02.fact83 Shared03.fact295 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact587 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact515 fact586 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact588 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic72 _ _ _ Shared03.fact693 fact587 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact589 : CompactSpace (sp39) :=
  propLogic59 _ _ _ Shared02.fact74 Shared03.fact292 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact590 : CompactSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact512 fact589 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact591 : CompactSpace (sp1) :=
  propLogic72 _ _ _ Shared03.fact686 fact590 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact592 : LocallyCompactSpace (sp39) :=
  propLogic59 _ _ _ Shared02.fact99 Shared03.fact294 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact593 : LocallyCompactSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact505 fact592 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact594 : LocallyCompactSpace (sp1) :=
  propLogic72 _ _ _ Shared03.fact692 fact593 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact595 : PrespectralSpace (sp39) :=
  propLogic59 _ _ _ Shared02.fact78 Shared03.fact293 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact596 : PrespectralSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact504 fact595 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact597 : PrespectralSpace (sp1) :=
  propLogic72 _ _ _ Shared03.fact890 fact596 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition598 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1190 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1190
private theorem fact599 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  have _h1189 : Nonempty (sp61) := condition474
  have _h1191 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic79 _ _ _ _ _ Shared03.fact291 («conditional_rule.product-coherent-transfers» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact600 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic71 _ _ _ fact599 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact601 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic61 _ _ _ fact600 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact602 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have _h1198 : Nonempty (sp61) := condition474
  have _h1199 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic62 _ _ _ Shared02.fact87 («conditional_rule.product-noetherian» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact603 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic71 _ _ _ fact602 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact604 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic61 _ _ _ fact603 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact605 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic62 _ _ _ Shared01.fact738 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact606 : ¬(Finite (sp1)) :=
  propLogic62 _ _ _ Shared03.fact706 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact607 : ¬(Countable (sp39)) :=
  have _h1210 : Nonempty (sp61) := condition474
  have _h1211 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic62 _ _ _ Shared02.fact85 («conditional_rule.product-countable» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact608 : ¬(Countable (sp10)) :=
  propLogic71 _ _ _ fact607 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact609 : ¬(Countable (sp1)) :=
  propLogic61 _ _ _ fact608 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact610 : FirstCountableTopology (sp39) :=
  propLogic59 _ _ _ Shared02.fact93 Shared03.fact299 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact611 : FirstCountableTopology (sp10) :=
  propLogic67 _ _ _ Shared03.fact519 fact610 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact612 : FirstCountableTopology (sp1) :=
  propLogic72 _ _ _ Shared03.fact704 fact611 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact613 : ¬(SecondCountableTopology (sp39)) :=
  have _h1224 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic32 _ _ Shared02.fact105 («conditional_rule.product-second-countable-first-factor» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact614 : ¬(SecondCountableTopology (sp10)) :=
  propLogic71 _ _ _ fact613 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact615 : ¬(SecondCountableTopology (sp1)) :=
  propLogic61 _ _ _ fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact616 : ¬(BaireSpace (sp1)) :=
  propLogic62 _ _ _ Shared03.fact676 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact617 : T0Space (sp39) :=
  propLogic59 _ _ _ Shared02.fact117 Shared03.fact304 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact618 : T0Space (sp10) :=
  propLogic67 _ _ _ Shared03.fact495 fact617 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact619 : T0Space (sp1) :=
  propLogic72 _ _ _ Shared03.fact712 fact618 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp10)))
private theorem fact620 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic71 _ _ _ Shared01.fact989 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact621 : ¬(T1Space (sp3)) :=
  propLogic66 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact622 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic66 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact623 : ¬(T2Space (sp3)) :=
  propLogic66 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact624 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic71 _ _ _ Shared01.fact982 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact625 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic71 _ _ _ Shared01.fact993 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact626 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic71 _ _ _ Shared01.fact988 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact627 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic71 _ _ _ Shared01.fact971 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact628 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact103 Shared01.fact986 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact629 : TopologyByExample.BSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact60 Shared01.fact973 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact630 : TopologyByExample.CSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact70 Shared01.fact976 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact631 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact83 Shared01.fact980 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact632 : CompactSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact74 Shared01.fact978 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact633 : LocallyCompactSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact99 Shared01.fact985 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact634 : PrespectralSpace (sp3) :=
  propLogic67 _ _ _ Shared02.fact78 Shared01.fact979 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact635 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic71 _ _ _ Shared01.fact977 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact636 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic66 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact637 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic66 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact638 : ¬(Finite (sp3)) :=
  propLogic66 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact639 : ¬(Countable (sp3)) :=
  propLogic66 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact640 : FirstCountableTopology (sp3) :=
  propLogic67 _ _ _ Shared02.fact93 Shared01.fact983 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact641 : ¬(SecondCountableTopology (sp3)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact642 : ¬(BaireSpace (sp3)) :=
  propLogic71 _ _ _ Shared01.fact974 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact643 : T0Space (sp3) :=
  propLogic67 _ _ _ Shared02.fact117 Shared01.fact990 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact644 : TopologyByExample.TDSpace (sp39) :=
  propLogic59 _ _ _ Shared02.fact116 Shared03.fact305 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact645 : TopologyByExample.TDSpace (sp16) :=
  propLogic72 _ _ _ Shared03.fact716 fact644 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact646 : ¬(T1Space (sp16)) :=
  propLogic62 _ _ _ Shared03.fact720 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact647 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic62 _ _ _ Shared03.fact707 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact648 : ¬(T2Space (sp16)) :=
  propLogic62 _ _ _ Shared03.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact649 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic62 _ _ _ Shared03.fact700 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact650 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic62 _ _ _ Shared03.fact713 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact651 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic62 _ _ _ Shared03.fact714 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact652 : AlexandrovDiscrete (sp61) :=
  propLogic85 _ _ _ Shared03.fact132 Shared02.fact58 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact653 : AlexandrovDiscrete (sp39) :=
  propLogic59 _ _ _ fact652 Shared03.fact288 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact654 : AlexandrovDiscrete (sp16) :=
  propLogic72 _ _ _ Shared03.fact691 fact653 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact655 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic72 _ _ _ Shared03.fact1032 fact579 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact656 : TopologyByExample.BSpace (sp39) :=
  propLogic59 _ _ _ Shared02.fact60 Shared03.fact289 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact657 : TopologyByExample.BSpace (sp16) :=
  propLogic72 _ _ _ Shared02.fact454 fact656 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact658 : TopologyByExample.CSpace (sp16) :=
  propLogic72 _ _ _ Shared02.fact458 fact577 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact659 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic72 _ _ _ Shared03.fact693 fact586 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact660 : CompactSpace (sp16) :=
  propLogic72 _ _ _ Shared03.fact686 fact589 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact661 : LocallyCompactSpace (sp16) :=
  propLogic72 _ _ _ Shared03.fact692 fact592 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact662 : PrespectralSpace (sp16) :=
  propLogic72 _ _ _ Shared03.fact890 fact595 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact663 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic61 _ _ _ fact599 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact664 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic61 _ _ _ fact602 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact665 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic62 _ _ _ Shared01.fact738 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact666 : ¬(Finite (sp16)) :=
  propLogic62 _ _ _ Shared03.fact706 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact667 : ¬(Countable (sp16)) :=
  propLogic61 _ _ _ fact607 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact668 : FirstCountableTopology (sp16) :=
  propLogic72 _ _ _ Shared03.fact704 fact610 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact669 : ¬(SecondCountableTopology (sp16)) :=
  propLogic61 _ _ _ fact613 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact670 : ¬(BaireSpace (sp16)) :=
  propLogic62 _ _ _ Shared03.fact676 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact671 : T0Space (sp16) :=
  propLogic72 _ _ _ Shared03.fact712 fact617 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp39)))
private theorem fact672 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic61 _ _ _ Shared01.fact1049 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact673 : ¬(T1Space (sp18)) :=
  propLogic62 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact674 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic62 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact675 : ¬(T2Space (sp18)) :=
  propLogic62 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact676 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic61 _ _ _ Shared01.fact1043 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact677 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic61 _ _ _ Shared01.fact1051 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact678 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic61 _ _ _ Shared01.fact1048 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact679 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic61 _ _ _ Shared01.fact1030 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact680 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic72 _ _ _ Shared02.fact103 Shared01.fact1047 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact681 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic61 _ _ _ Shared01.fact1033 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact682 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic61 _ _ _ Shared01.fact1035 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact683 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic72 _ _ _ Shared02.fact83 Shared01.fact1042 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact684 : ¬(CompactSpace (sp18)) :=
  propLogic61 _ _ _ Shared01.fact1040 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact685 : LocallyCompactSpace (sp18) :=
  propLogic72 _ _ _ Shared02.fact99 Shared01.fact1045 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact686 : ¬(PrespectralSpace (sp18)) :=
  propLogic61 _ _ _ Shared01.fact1041 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact687 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic72 _ _ _ Shared02.fact71 Shared01.fact1038 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact688 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic62 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact689 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic62 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact690 : ¬(Finite (sp18)) :=
  propLogic62 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact691 : ¬(Countable (sp18)) :=
  propLogic62 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact692 : FirstCountableTopology (sp18) :=
  propLogic72 _ _ _ Shared02.fact93 Shared01.fact1044 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact693 : ¬(SecondCountableTopology (sp18)) :=
  propLogic62 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact694 : ¬(BaireSpace (sp18)) :=
  propLogic61 _ _ _ Shared01.fact1034 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact695 : T0Space (sp18) :=
  propLogic72 _ _ _ Shared02.fact117 Shared01.fact1050 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact696 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic40 _ _ _ Shared03.fact1072 («conditional_rule.sum-t-d» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact697 : ¬(T1Space (sp46)) :=
  propLogic41 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact698 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic41 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact699 : ¬(T2Space (sp46)) :=
  propLogic41 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact700 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic40 _ _ _ Shared03.fact1058 («conditional_rule.sum-d-space» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact701 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic40 _ _ _ Shared03.fact1069 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact702 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic40 _ _ _ Shared03.fact1070 («conditional_rule.sum-sober» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact703 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic40 _ _ _ Shared03.fact1043 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact704 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic42 _ _ _ Shared02.fact103 Shared03.fact1066 («conditional_rule.sum-scott» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact705 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic40 _ _ _ Shared03.fact1046 («conditional_rule.sum-b-space» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact706 : TopologyByExample.CSpace (sp46) :=
  propLogic42 _ _ _ Shared02.fact70 Shared03.fact1050 («conditional_rule.sum-c-space» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact707 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic42 _ _ _ Shared02.fact83 Shared03.fact1055 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact708 : ¬(CompactSpace (sp46)) :=
  propLogic40 _ _ _ Shared02.fact791 («conditional_rule.sum-compact» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact709 : LocallyCompactSpace (sp46) :=
  propLogic42 _ _ _ Shared02.fact99 Shared03.fact1054 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact710 : ¬(PrespectralSpace (sp46)) :=
  propLogic40 _ _ _ Shared03.fact1045 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact711 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic42 _ _ _ Shared02.fact71 Shared02.fact790 («conditional_rule.sum-coherent» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact712 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic41 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact713 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic41 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact714 : ¬(Finite (sp46)) :=
  propLogic41 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact715 : ¬(Countable (sp46)) :=
  propLogic41 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact716 : FirstCountableTopology (sp46) :=
  propLogic42 _ _ _ Shared02.fact93 Shared03.fact1062 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact717 : ¬(SecondCountableTopology (sp46)) :=
  propLogic41 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact718 : ¬(BaireSpace (sp46)) :=
  propLogic40 _ _ _ Shared03.fact1048 («conditional_rule.sum-baire» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact719 : T0Space (sp46) :=
  propLogic42 _ _ _ Shared02.fact117 Shared03.fact1040 («conditional_rule.sum-t0» (X := (sp61)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact720 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic35 _ _ fact672 («conditional_rule.open-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition721 : Nonempty (sp18) := by
  have h1440 : Nonempty (sp61) := condition474
  let : Nonempty (sp61) := h1440
  have h1439 : Nonempty (sp18) := inferInstance
  exact h1439
private theorem fact722 : ¬(T1Space (sp2)) :=
  have _h1441 : Nonempty (sp18) := condition721
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp18)))
private theorem fact723 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h1444 : Nonempty (sp18) := condition721
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp18)))
private theorem fact724 : ¬(T2Space (sp2)) :=
  have _h1447 : Nonempty (sp18) := condition721
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp18)))
private theorem fact725 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic35 _ _ fact676 («conditional_rule.open-extension-d-space» (X := (sp18)))
private theorem fact726 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic35 _ _ fact677 («conditional_rule.open-extension-well-filtered» (X := (sp18)))
private theorem fact727 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic35 _ _ fact678 («conditional_rule.open-extension-sober» (X := (sp18)))
private theorem fact728 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic35 _ _ fact679 («conditional_rule.open-extension-alexandrov» (X := (sp18)))
private theorem fact729 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic36 _ _ fact680 («conditional_rule.open-extension-scott» (X := (sp18)))
private theorem fact730 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic35 _ _ fact681 («conditional_rule.open-extension-b-space» (X := (sp18)))
private theorem fact731 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic35 _ _ fact682 («conditional_rule.open-extension-c-space» (X := (sp18)))
private theorem fact732 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic36 _ _ fact683 («conditional_rule.open-extension-core-compact» (X := (sp18)))
private theorem fact733 : CompactSpace (sp2) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp18)))
private theorem fact734 : LocallyCompactSpace (sp2) :=
  propLogic36 _ _ fact685 («conditional_rule.open-extension-locally-compact» (X := (sp18)))
private theorem fact735 : ¬(PrespectralSpace (sp2)) :=
  propLogic35 _ _ fact686 («conditional_rule.open-extension-compact-open-basis» (X := (sp18)))
private theorem fact736 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic36 _ _ fact687 («conditional_rule.open-extension-coherent» (X := (sp18)))
private theorem fact737 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic35 _ _ fact688 («conditional_rule.open-extension-noetherian» (X := (sp18)))
private theorem fact738 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h1476 : Nonempty (sp18) := condition721
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact739 : ¬(Finite (sp2)) :=
  propLogic35 _ _ fact690 («conditional_rule.open-extension-finite» (X := (sp18)))
private theorem fact740 : ¬(Countable (sp2)) :=
  propLogic35 _ _ fact691 («conditional_rule.open-extension-countable» (X := (sp18)))
private theorem fact741 : FirstCountableTopology (sp2) :=
  propLogic36 _ _ fact692 («conditional_rule.open-extension-first-countable» (X := (sp18)))
private theorem fact742 : ¬(SecondCountableTopology (sp2)) :=
  propLogic35 _ _ fact693 («conditional_rule.open-extension-second-countable» (X := (sp18)))
private theorem fact743 : ¬(BaireSpace (sp2)) :=
  propLogic35 _ _ fact694 («conditional_rule.open-extension-baire» (X := (sp18)))
private theorem fact744 : T0Space (sp2) :=
  propLogic36 _ _ fact695 («conditional_rule.open-extension-t0» (X := (sp18)))
private theorem fact745 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic35 _ _ fact696 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition746 : Nonempty (sp46) := by
  have h1494 : Nonempty (sp61) := condition474
  let : Nonempty (sp61) := h1494
  have h1493 : Nonempty (sp46) := inferInstance
  exact h1493
private theorem fact747 : ¬(T1Space (sp26)) :=
  have _h1495 : Nonempty (sp46) := condition746
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact748 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h1498 : Nonempty (sp46) := condition746
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact749 : ¬(T2Space (sp26)) :=
  have _h1501 : Nonempty (sp46) := condition746
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact750 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic35 _ _ fact700 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact751 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic35 _ _ fact701 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact752 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic35 _ _ fact702 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact753 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic35 _ _ fact703 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact754 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic36 _ _ fact704 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact755 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic35 _ _ fact705 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact756 : TopologyByExample.CSpace (sp26) :=
  propLogic36 _ _ fact706 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact757 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic36 _ _ fact707 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact758 : CompactSpace (sp26) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact759 : LocallyCompactSpace (sp26) :=
  propLogic36 _ _ fact709 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact760 : ¬(PrespectralSpace (sp26)) :=
  propLogic35 _ _ fact710 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact761 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic36 _ _ fact711 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact762 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic35 _ _ fact712 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact763 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h1530 : Nonempty (sp46) := condition746
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact764 : ¬(Finite (sp26)) :=
  propLogic35 _ _ fact714 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact765 : ¬(Countable (sp26)) :=
  propLogic35 _ _ fact715 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact766 : FirstCountableTopology (sp26) :=
  propLogic36 _ _ fact716 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact767 : ¬(SecondCountableTopology (sp26)) :=
  propLogic35 _ _ fact717 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact768 : ¬(BaireSpace (sp26)) :=
  propLogic35 _ _ fact718 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact769 : T0Space (sp26) :=
  propLogic36 _ _ fact719 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact770 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic71 _ _ _ Shared02.fact514 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact771 : ¬(T1Space (sp32)) :=
  propLogic66 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact772 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic66 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact773 : ¬(T2Space (sp32)) :=
  propLogic66 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact774 : TopologyByExample.DSpace (sp32) :=
  propLogic67 _ _ _ Shared02.fact86 Shared02.fact501 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact775 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic71 _ _ _ Shared02.fact520 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact776 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic71 _ _ _ Shared02.fact513 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact777 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic71 _ _ _ Shared02.fact484 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact778 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic71 _ _ _ Shared02.fact511 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact779 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic71 _ _ _ Shared02.fact487 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact780 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic71 _ _ _ Shared02.fact489 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact781 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic67 _ _ _ Shared02.fact83 Shared02.fact499 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : CompactSpace (sp32) :=
  propLogic67 _ _ _ Shared02.fact74 Shared02.fact494 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact783 : LocallyCompactSpace (sp32) :=
  propLogic67 _ _ _ Shared02.fact99 Shared02.fact509 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : PrespectralSpace (sp32) :=
  propLogic67 _ _ _ Shared02.fact78 Shared02.fact496 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact785 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic67 _ _ _ Shared02.fact71 Shared02.fact492 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact786 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic66 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact787 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic66 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact788 : ¬(Finite (sp32)) :=
  propLogic66 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact789 : ¬(Countable (sp32)) :=
  propLogic66 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact790 : FirstCountableTopology (sp32) :=
  propLogic67 _ _ _ Shared02.fact93 Shared02.fact506 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact791 : ¬(SecondCountableTopology (sp32)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact792 : ¬(BaireSpace (sp32)) :=
  propLogic71 _ _ _ Shared02.fact488 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact793 : T0Space (sp32) :=
  propLogic67 _ _ _ Shared02.fact117 Shared02.fact515 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact794 : TopologyByExample.TDSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact116 Shared03.fact568 («conditional_rule.sum-t-d» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact795 : ¬(T1Space (sp54)) :=
  propLogic62 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact796 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic61 _ _ _ Shared03.fact564 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact797 : ¬(T2Space (sp54)) :=
  propLogic61 _ _ _ Shared03.fact577 («conditional_rule.sum-t2» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact798 : TopologyByExample.DSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact86 Shared03.fact534 («conditional_rule.sum-d-space» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact799 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic61 _ _ _ Shared03.fact535 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact800 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic61 _ _ _ Shared03.fact536 («conditional_rule.sum-sober» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact801 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic61 _ _ _ Shared03.fact530 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact802 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic61 _ _ _ Shared03.fact569 («conditional_rule.sum-scott» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact803 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic61 _ _ _ Shared03.fact538 («conditional_rule.sum-b-space» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact804 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic61 _ _ _ Shared03.fact537 («conditional_rule.sum-c-space» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact805 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact83 Shared03.fact553 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact806 : CompactSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact74 Shared03.fact547 («conditional_rule.sum-compact» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact807 : LocallyCompactSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact99 Shared03.fact552 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact808 : PrespectralSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact78 Shared03.fact550 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact809 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact71 Shared01.fact133 («conditional_rule.sum-coherent» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact810 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic62 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact811 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic61 _ _ _ Shared03.fact581 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact812 : ¬(Finite (sp54)) :=
  propLogic61 _ _ _ Shared03.fact559 («conditional_rule.sum-finite» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact813 : ¬(Countable (sp54)) :=
  propLogic62 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact814 : FirstCountableTopology (sp54) :=
  propLogic72 _ _ _ Shared02.fact93 Shared03.fact562 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact815 : ¬(SecondCountableTopology (sp54)) :=
  propLogic62 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact816 : ¬(BaireSpace (sp54)) :=
  propLogic61 _ _ _ Shared03.fact543 («conditional_rule.sum-baire» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact817 : T0Space (sp54) :=
  propLogic72 _ _ _ Shared02.fact117 Shared03.fact574 («conditional_rule.sum-t0» (X := (sp61)) (Y := (CofiniteTopology ℕ)))
private theorem fact818 : TopologyByExample.TDSpace (sp65) :=
  propLogic72 _ _ _ fact518 Shared03.fact568 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact819 : T1Space (sp65) :=
  propLogic72 _ _ _ fact517 Shared03.fact533 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact820 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact564 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact821 : ¬(T2Space (sp65)) :=
  propLogic61 _ _ _ Shared03.fact577 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact822 : TopologyByExample.DSpace (sp65) :=
  propLogic72 _ _ _ fact523 Shared03.fact534 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact823 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact535 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact824 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact536 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact825 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic61 _ _ _ Shared03.fact530 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact826 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact569 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact827 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact538 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact828 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact537 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact829 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic72 _ _ _ fact544 Shared03.fact553 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact830 : CompactSpace (sp65) :=
  propLogic72 _ _ _ fact540 Shared03.fact547 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact831 : LocallyCompactSpace (sp65) :=
  propLogic72 _ _ _ fact543 Shared03.fact552 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact832 : PrespectralSpace (sp65) :=
  propLogic72 _ _ _ fact550 Shared03.fact550 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact833 : TopologyByExample.KCSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact516 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleArrow)))
private theorem fact834 : TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact833 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleArrow)))
private theorem fact835 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic72 _ _ _ fact834 Shared01.fact133 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact836 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic62 _ _ _ fact556 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact837 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact581 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact838 : ¬(Finite (sp65)) :=
  propLogic61 _ _ _ Shared03.fact559 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact839 : ¬(Countable (sp65)) :=
  propLogic62 _ _ _ fact555 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact840 : FirstCountableTopology (sp65) :=
  propLogic72 _ _ _ fact554 Shared03.fact562 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact841 : ¬(SecondCountableTopology (sp65)) :=
  propLogic62 _ _ _ fact528 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact842 : ¬(BaireSpace (sp65)) :=
  propLogic61 _ _ _ Shared03.fact543 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact843 : T0Space (sp65) :=
  propLogic72 _ _ _ fact565 Shared03.fact574 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact844 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic71 _ _ _ Shared03.fact1037 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact845 : ¬(T1Space (sp19)) :=
  propLogic66 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact846 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic66 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact847 : ¬(T2Space (sp19)) :=
  propLogic66 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact848 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic71 _ _ _ Shared03.fact1029 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact849 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic71 _ _ _ Shared03.fact1039 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact850 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic71 _ _ _ Shared03.fact1036 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact851 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic71 _ _ _ Shared03.fact1019 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact852 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic67 _ _ _ Shared02.fact103 Shared03.fact1034 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact853 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic71 _ _ _ Shared03.fact1020 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact854 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic71 _ _ _ Shared03.fact1022 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact855 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic67 _ _ _ Shared02.fact83 Shared03.fact1028 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact856 : CompactSpace (sp19) :=
  propLogic67 _ _ _ Shared02.fact74 Shared03.fact1026 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact857 : LocallyCompactSpace (sp19) :=
  propLogic67 _ _ _ Shared02.fact99 Shared03.fact1031 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact858 : PrespectralSpace (sp19) :=
  propLogic67 _ _ _ Shared02.fact78 Shared03.fact1027 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact859 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic67 _ _ _ Shared02.fact71 Shared03.fact1025 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact860 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic66 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact861 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic66 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact862 : ¬(Finite (sp19)) :=
  propLogic66 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact863 : ¬(Countable (sp19)) :=
  propLogic66 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact864 : FirstCountableTopology (sp19) :=
  propLogic67 _ _ _ Shared02.fact93 Shared03.fact1030 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact865 : ¬(SecondCountableTopology (sp19)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact866 : ¬(BaireSpace (sp19)) :=
  propLogic71 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact867 : T0Space (sp19) :=
  propLogic67 _ _ _ Shared02.fact117 Shared03.fact1038 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact868 : TopologyByExample.TDSpace (sp13) :=
  propLogic67 _ _ _ Shared02.fact116 Shared02.fact474 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact869 : ¬(T1Space (sp13)) :=
  propLogic66 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact870 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic66 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact871 : ¬(T2Space (sp13)) :=
  propLogic66 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact872 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic71 _ _ _ Shared02.fact466 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact873 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic71 _ _ _ Shared02.fact478 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact874 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic71 _ _ _ Shared02.fact473 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact875 : AlexandrovDiscrete (sp13) :=
  propLogic67 _ _ _ fact652 Shared02.fact453 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact876 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic71 _ _ _ Shared02.fact471 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact877 : TopologyByExample.BSpace (sp13) :=
  propLogic67 _ _ _ Shared02.fact60 Shared02.fact455 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact878 : TopologyByExample.CSpace (sp13) :=
  propLogic67 _ _ _ Shared02.fact70 Shared02.fact459 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact879 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic67 _ _ _ Shared02.fact83 Shared02.fact464 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact880 : CompactSpace (sp13) :=
  propLogic67 _ _ _ Shared02.fact74 Shared02.fact462 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact881 : LocallyCompactSpace (sp13) :=
  propLogic67 _ _ _ Shared02.fact99 Shared02.fact470 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact882 : PrespectralSpace (sp13) :=
  propLogic67 _ _ _ Shared02.fact78 Shared02.fact463 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact883 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic67 _ _ _ Shared02.fact71 Shared02.fact461 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact884 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic66 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact885 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic66 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact886 : ¬(Finite (sp13)) :=
  propLogic66 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact887 : ¬(Countable (sp13)) :=
  propLogic66 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact888 : FirstCountableTopology (sp13) :=
  propLogic67 _ _ _ Shared02.fact93 Shared02.fact468 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact889 : ¬(SecondCountableTopology (sp13)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact890 : ¬(BaireSpace (sp13)) :=
  propLogic71 _ _ _ Shared02.fact457 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact891 : T0Space (sp13) :=
  propLogic67 _ _ _ Shared02.fact117 Shared02.fact475 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact892 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic71 _ _ _ Shared02.fact845 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact893 : ¬(T1Space (sp21)) :=
  propLogic66 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact894 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic66 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact895 : ¬(T2Space (sp21)) :=
  propLogic66 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact896 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic71 _ _ _ Shared02.fact836 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact897 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic71 _ _ _ Shared02.fact849 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact898 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic71 _ _ _ Shared02.fact844 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact899 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic71 _ _ _ Shared02.fact825 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact900 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic67 _ _ _ Shared02.fact103 Shared02.fact842 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact901 : TopologyByExample.BSpace (sp21) :=
  propLogic67 _ _ _ Shared02.fact60 Shared02.fact826 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact902 : TopologyByExample.CSpace (sp21) :=
  propLogic67 _ _ _ Shared02.fact70 Shared02.fact828 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact903 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic67 _ _ _ Shared02.fact83 Shared02.fact834 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact904 : CompactSpace (sp21) :=
  propLogic67 _ _ _ Shared02.fact74 Shared02.fact832 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact905 : LocallyCompactSpace (sp21) :=
  propLogic67 _ _ _ Shared02.fact99 Shared02.fact839 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact906 : PrespectralSpace (sp21) :=
  propLogic67 _ _ _ Shared02.fact78 Shared02.fact833 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact907 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic67 _ _ _ Shared02.fact71 Shared02.fact831 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact908 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic66 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact909 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic66 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact910 : ¬(Finite (sp21)) :=
  propLogic66 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact911 : ¬(Countable (sp21)) :=
  propLogic66 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact912 : FirstCountableTopology (sp21) :=
  propLogic67 _ _ _ Shared02.fact93 Shared02.fact837 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact913 : ¬(SecondCountableTopology (sp21)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact914 : ¬(BaireSpace (sp21)) :=
  propLogic71 _ _ _ Shared02.fact827 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact915 : T0Space (sp21) :=
  propLogic67 _ _ _ Shared02.fact117 Shared02.fact846 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact916 : TopologyByExample.TDSpace (sp48) :=
  propLogic72 _ _ _ Shared02.fact116 Shared03.fact716 («conditional_rule.sum-t-d» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact917 : ¬(T1Space (sp48)) :=
  propLogic62 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact918 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic62 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact919 : ¬(T2Space (sp48)) :=
  propLogic62 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact920 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic61 _ _ _ Shared03.fact700 («conditional_rule.sum-d-space» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact921 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic61 _ _ _ Shared03.fact713 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact922 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic61 _ _ _ Shared03.fact714 («conditional_rule.sum-sober» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact923 : AlexandrovDiscrete (sp48) :=
  propLogic72 _ _ _ fact652 Shared03.fact691 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact924 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic72 _ _ _ Shared02.fact103 Shared03.fact1032 («conditional_rule.sum-scott» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact925 : TopologyByExample.BSpace (sp48) :=
  propLogic72 _ _ _ Shared02.fact60 Shared02.fact454 («conditional_rule.sum-b-space» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact926 : TopologyByExample.CSpace (sp48) :=
  propLogic72 _ _ _ Shared02.fact70 Shared02.fact458 («conditional_rule.sum-c-space» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact927 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic72 _ _ _ Shared02.fact83 Shared03.fact693 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact928 : CompactSpace (sp48) :=
  propLogic72 _ _ _ Shared02.fact74 Shared03.fact686 («conditional_rule.sum-compact» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact929 : LocallyCompactSpace (sp48) :=
  propLogic72 _ _ _ Shared02.fact99 Shared03.fact692 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact930 : PrespectralSpace (sp48) :=
  propLogic72 _ _ _ Shared02.fact78 Shared03.fact890 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact931 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic72 _ _ _ Shared02.fact71 Shared03.fact1023 («conditional_rule.sum-coherent» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact932 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic62 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact933 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic62 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact934 : ¬(Finite (sp48)) :=
  propLogic62 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact935 : ¬(Countable (sp48)) :=
  propLogic62 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact936 : FirstCountableTopology (sp48) :=
  propLogic72 _ _ _ Shared02.fact93 Shared03.fact704 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact937 : ¬(SecondCountableTopology (sp48)) :=
  propLogic62 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact938 : ¬(BaireSpace (sp48)) :=
  propLogic61 _ _ _ Shared03.fact676 («conditional_rule.sum-baire» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact939 : T0Space (sp48) :=
  propLogic72 _ _ _ Shared02.fact117 Shared03.fact712 («conditional_rule.sum-t0» (X := (sp61)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact940 : TopologyByExample.TDSpace (sp57) :=
  propLogic49 _ _ _ Shared00.fact124 Shared03.fact305 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition941 : Nonempty TopologyByExample.ErdosSpace := by
  have h1887 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1887
private theorem fact942 : ¬(T1Space (sp57)) :=
  have _h1888 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1889 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic40 _ _ _ Shared03.fact306 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact943 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h1892 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1893 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic53 _ _ _ Shared03.fact300 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact944 : ¬(T2Space (sp57)) :=
  have _h1896 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1897 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic40 _ _ _ Shared03.fact307 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact945 : TopologyByExample.DSpace (sp57) :=
  propLogic49 _ _ _ Shared00.fact120 Shared03.fact297 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact946 : TopologyByExample.SoberSpace (sp57) :=
  propLogic49 _ _ _ Shared00.fact117 Shared03.fact303 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact947 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic2 _ _ fact946 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp57)))
private theorem fact948 : ¬(AlexandrovDiscrete (sp57)) :=
  have _h1906 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1907 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic41 _ _ _ Shared00.fact102 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact949 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have _h1910 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1911 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic52 _ _ _ _ _ Shared00.fact125 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact950 : ¬(TopologyByExample.BSpace (sp57)) :=
  have _h1914 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1915 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic41 _ _ _ Shared00.fact105 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact951 : ¬(TopologyByExample.CSpace (sp57)) :=
  have _h1918 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1919 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic41 _ _ _ Shared00.fact114 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact952 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  have _h1922 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1923 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic41 _ _ _ Shared00.fact118 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact953 : ¬(CompactSpace (sp57)) :=
  have _h1926 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1927 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic41 _ _ _ Shared00.fact116 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact954 : ¬(LocallyCompactSpace (sp57)) :=
  have _h1930 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1931 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic51 _ _ _ Shared00.fact113 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact955 : ¬(PrespectralSpace (sp57)) :=
  have _h1934 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1935 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic41 _ _ _ Shared00.fact104 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact956 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  have _h1938 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1939 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic48 _ _ _ _ _ Shared03.fact291 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact957 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  have _h1942 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1943 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic41 _ _ _ Shared00.fact123 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact958 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h1946 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1947 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic41 _ _ _ Shared00.fact100 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact959 : ¬(Finite (sp57)) :=
  have _h1950 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1951 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic41 _ _ _ Shared00.fact121 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact960 : ¬(Countable (sp57)) :=
  have _h1954 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1955 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic41 _ _ _ Shared00.fact119 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact961 : FirstCountableTopology (sp57) :=
  propLogic49 _ _ _ Shared00.fact122 Shared03.fact299 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact962 : SecondCountableTopology (sp57) :=
  propLogic49 _ _ _ Shared00.fact109 Shared03.fact302 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact963 : ¬(BaireSpace (sp57)) :=
  have _h1962 : Nonempty TopologyByExample.ErdosSpace := condition941
  have _h1963 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic55 _ _ _ _ _ _ _ Shared00.fact108 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact964 : T0Space (sp57) :=
  propLogic49 _ _ _ Shared00.fact126 Shared03.fact304 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact965 : TopologyByExample.TDSpace (sp62) :=
  propLogic36 _ _ Shared00.fact124 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ErdosSpace)))
private theorem fact966 : ¬(T1Space (sp62)) :=
  have _h1970 : Nonempty TopologyByExample.ErdosSpace := condition941
  propLogic37 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact967 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1973 : Nonempty TopologyByExample.ErdosSpace := condition941
  propLogic37 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact968 : ¬(T2Space (sp62)) :=
  have _h1976 : Nonempty TopologyByExample.ErdosSpace := condition941
  propLogic37 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact969 : TopologyByExample.DSpace (sp62) :=
  propLogic36 _ _ Shared00.fact120 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact970 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic36 _ _ Shared00.fact127 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ErdosSpace)))
private theorem fact971 : TopologyByExample.SoberSpace (sp62) :=
  propLogic36 _ _ Shared00.fact117 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ErdosSpace)))
private theorem fact972 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic35 _ _ Shared00.fact102 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ErdosSpace)))
private theorem fact973 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic35 _ _ Shared00.fact125 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ErdosSpace)))
private theorem fact974 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic35 _ _ Shared00.fact105 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact975 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic35 _ _ Shared00.fact114 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact976 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic35 _ _ Shared00.fact118 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact977 : CompactSpace (sp62) :=
  propLogic26 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact978 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic35 _ _ Shared00.fact113 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact979 : ¬(PrespectralSpace (sp62)) :=
  propLogic35 _ _ Shared00.fact104 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
private theorem fact980 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic36 _ _ Shared00.fact115 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ErdosSpace)))
private theorem fact981 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic35 _ _ Shared00.fact123 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ErdosSpace)))
private theorem fact982 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2005 : Nonempty TopologyByExample.ErdosSpace := condition941
  propLogic37 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact983 : ¬(Finite (sp62)) :=
  propLogic35 _ _ Shared00.fact121 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact984 : ¬(Countable (sp62)) :=
  propLogic35 _ _ Shared00.fact119 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact985 : FirstCountableTopology (sp62) :=
  propLogic36 _ _ Shared00.fact122 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact986 : SecondCountableTopology (sp62) :=
  propLogic36 _ _ Shared00.fact109 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact987 : ¬(BaireSpace (sp62)) :=
  propLogic35 _ _ Shared00.fact108 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ErdosSpace)))
private theorem fact988 : T0Space (sp62) :=
  propLogic36 _ _ Shared00.fact126 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact989 : TopologyByExample.TDSpace (sp27) :=
  propLogic67 _ _ _ fact4 Shared00.fact578 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact990 : ¬(T1Space (sp27)) :=
  propLogic71 _ _ _ Shared00.fact582 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact991 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact563 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact992 : ¬(T2Space (sp27)) :=
  propLogic71 _ _ _ Shared00.fact584 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact993 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact555 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact994 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact585 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact995 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact575 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact996 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic66 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact997 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic66 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact998 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic66 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact999 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic66 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1000 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic67 _ _ _ fact28 Shared00.fact551 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1001 : CompactSpace (sp27) :=
  propLogic67 _ _ _ fact12 Shared00.fact543 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1002 : LocallyCompactSpace (sp27) :=
  propLogic67 _ _ _ fact27 Shared00.fact564 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1003 : PrespectralSpace (sp27) :=
  propLogic67 _ _ _ fact36 Shared00.fact546 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1004 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact540 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1005 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic66 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1006 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic71 _ _ _ Shared00.fact586 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1007 : ¬(Finite (sp27)) :=
  propLogic66 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1008 : ¬(Countable (sp27)) :=
  propLogic66 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1009 : ¬(FirstCountableTopology (sp27)) :=
  propLogic66 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1010 : ¬(SecondCountableTopology (sp27)) :=
  propLogic66 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1011 : BaireSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1012 : BaireSpace (sp27) :=
  propLogic67 _ _ _ fact1011 Shared00.fact537 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1013 : T0Space (sp27) :=
  propLogic67 _ _ _ fact54 Shared00.fact580 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1014 : TopologyByExample.TDSpace (sp56) :=
  propLogic59 _ _ _ fact4 Shared02.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1015 : T1Space (sp56) :=
  propLogic59 _ _ _ fact3 Shared02.fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1016 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h2074 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h2074
private theorem fact1017 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2075 : Nonempty TopologyByExample.FortTwoToC.Space := condition1016
  have _h2076 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic60 _ _ _ Shared02.fact19 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1018 : ¬(T2Space (sp56)) :=
  have _h2079 : Nonempty TopologyByExample.FortTwoToC.Space := condition1016
  have _h2080 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact24 («conditional_rule.product-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1019 : TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1020 : TopologyByExample.DSpace (sp56) :=
  propLogic59 _ _ _ fact1019 Shared02.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1021 : TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1022 : TopologyByExample.SoberSpace (sp56) :=
  propLogic59 _ _ _ fact1021 Shared02.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1023 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic2 _ _ fact1022 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp56)))
private theorem fact1024 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h2093 : Nonempty TopologyByExample.FortTwoToC.Space := condition1016
  have _h2094 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact3 («conditional_rule.product-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1025 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h2097 : Nonempty TopologyByExample.FortTwoToC.Space := condition1016
  have _h2098 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic63 _ _ _ _ _ Shared02.fact21 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1026 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h2101 : Nonempty TopologyByExample.FortTwoToC.Space := condition1016
  have _h2102 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact5 («conditional_rule.product-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1027 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h2105 : Nonempty TopologyByExample.FortTwoToC.Space := condition1016
  have _h2106 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact4 («conditional_rule.product-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1028 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic59 _ _ _ fact28 Shared02.fact13 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1029 : CompactSpace (sp56) :=
  propLogic59 _ _ _ fact12 Shared02.fact12 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1030 : LocallyCompactSpace (sp56) :=
  propLogic59 _ _ _ fact27 Shared02.fact7 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1031 : PrespectralSpace (sp56) :=
  propLogic59 _ _ _ fact36 Shared02.fact6 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1032 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  have _h2117 : Nonempty TopologyByExample.FortTwoToC.Space := condition1016
  have _h2118 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic79 _ _ _ _ _ Shared02.fact11 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1033 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  have _h2121 : Nonempty TopologyByExample.FortTwoToC.Space := condition1016
  have _h2122 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact20 («conditional_rule.product-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1034 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2125 : Nonempty TopologyByExample.FortTwoToC.Space := condition1016
  have _h2126 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact1 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1035 : ¬(Finite (sp56)) :=
  have _h2129 : Nonempty TopologyByExample.FortTwoToC.Space := condition1016
  have _h2130 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact16 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1036 : ¬(Countable (sp56)) :=
  have _h2133 : Nonempty TopologyByExample.FortTwoToC.Space := condition1016
  have _h2134 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact14 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1037 : ¬(FirstCountableTopology (sp56)) :=
  have _h2137 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic32 _ _ fact50 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1038 : ¬(SecondCountableTopology (sp56)) :=
  have _h2140 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic32 _ _ fact14 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1039 : BaireSpace (sp56) :=
  have _h2143 : Nonempty TopologyByExample.FortTwoToC.Space := condition1016
  have _h2144 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic64 _ _ _ _ _ _ _ fact1011 Shared02.fact7 Shared02.fact9 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1040 : T0Space (sp56) :=
  propLogic59 _ _ _ fact54 Shared02.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1041 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic71 _ _ _ Shared00.fact622 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1042 : ¬(T1Space (sp14)) :=
  propLogic66 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1043 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic66 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1044 : ¬(T2Space (sp14)) :=
  propLogic66 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1045 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic71 _ _ _ Shared00.fact610 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1046 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic71 _ _ _ Shared00.fact628 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1047 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic71 _ _ _ Shared00.fact620 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1048 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic71 _ _ _ Shared00.fact590 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1049 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic71 _ _ _ Shared00.fact618 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1050 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic71 _ _ _ Shared00.fact593 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1051 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic71 _ _ _ Shared00.fact600 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1052 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic67 _ _ _ Shared02.fact83 Shared00.fact607 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1053 : CompactSpace (sp14) :=
  propLogic67 _ _ _ Shared02.fact74 Shared00.fact604 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1054 : LocallyCompactSpace (sp14) :=
  propLogic67 _ _ _ Shared02.fact99 Shared00.fact617 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1055 : PrespectralSpace (sp14) :=
  propLogic67 _ _ _ Shared02.fact78 Shared00.fact605 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1056 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic67 _ _ _ Shared02.fact71 Shared00.fact602 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1057 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic66 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1058 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic66 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1059 : ¬(Finite (sp14)) :=
  propLogic66 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1060 : ¬(Countable (sp14)) :=
  propLogic66 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1061 : ¬(FirstCountableTopology (sp14)) :=
  propLogic71 _ _ _ Shared00.fact614 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1062 : ¬(SecondCountableTopology (sp14)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1063 : BaireSpace (sp14) :=
  propLogic67 _ _ _ Shared02.fact67 Shared00.fact599 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1064 : T0Space (sp14) :=
  propLogic67 _ _ _ Shared02.fact117 Shared00.fact624 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1065 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic40 _ _ _ Shared03.fact613 («conditional_rule.sum-t-d» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1066 : ¬(T1Space (sp49)) :=
  propLogic41 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1067 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic41 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1068 : ¬(T2Space (sp49)) :=
  propLogic41 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1069 : TopologyByExample.DSpace (sp49) :=
  propLogic42 _ _ _ Shared02.fact86 Shared03.fact603 («conditional_rule.sum-d-space» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1070 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic42 _ _ _ Shared02.fact124 Shared03.fact590 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1071 : TopologyByExample.SoberSpace (sp49) :=
  propLogic42 _ _ _ Shared02.fact110 Shared03.fact589 («conditional_rule.sum-sober» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1072 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic40 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1073 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic40 _ _ _ Shared03.fact851 («conditional_rule.sum-scott» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1074 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic40 _ _ _ Shared03.fact848 («conditional_rule.sum-b-space» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1075 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic40 _ _ _ Shared03.fact847 («conditional_rule.sum-c-space» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1076 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic42 _ _ _ Shared02.fact83 Shared03.fact599 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1077 : CompactSpace (sp49) :=
  propLogic42 _ _ _ Shared02.fact74 Shared03.fact596 («conditional_rule.sum-compact» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1078 : LocallyCompactSpace (sp49) :=
  propLogic42 _ _ _ Shared02.fact99 Shared03.fact588 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1079 : PrespectralSpace (sp49) :=
  propLogic42 _ _ _ Shared02.fact78 Shared03.fact587 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1080 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic42 _ _ _ Shared02.fact71 Shared03.fact850 («conditional_rule.sum-coherent» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1081 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic41 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1082 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic41 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1083 : ¬(Finite (sp49)) :=
  propLogic41 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1084 : ¬(Countable (sp49)) :=
  propLogic41 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1085 : ¬(FirstCountableTopology (sp49)) :=
  propLogic40 _ _ _ Shared03.fact845 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1086 : ¬(SecondCountableTopology (sp49)) :=
  propLogic41 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1087 : BaireSpace (sp49) :=
  propLogic42 _ _ _ Shared02.fact67 Shared03.fact849 («conditional_rule.sum-baire» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1088 : T0Space (sp49) :=
  propLogic42 _ _ _ Shared02.fact117 Shared03.fact602 («conditional_rule.sum-t0» (X := (sp61)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1089 : TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1090 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1091 : TopologyByExample.TDSpace (sp7) :=
  propLogic30 _ _ Shared00.fact410 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1092 : Countable (sp7) :=
  propLogic30 _ _ Shared00.fact387 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1093 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63))) :=
  propLogic26 _ («conditional_rule.open-extension-ultraconnected» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp63))))
private theorem fact1094 : TopologyByExample.UltraconnectedSpace (sp7) :=
  propLogic30 _ _ fact1093 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1095 : NormalSpace (sp7) :=
  propLogic1 _ _ fact1094 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp7)))
private theorem fact1096 : CountablyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63))) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp63))))
private theorem fact1097 : CountablyCompactSpace (sp7) :=
  propLogic30 _ _ fact1096 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1098 : ¬(FirstCountableTopology (sp7)) :=
  propLogic31 _ _ Shared00.fact394 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1099 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic16 _ _ _ fact1097 fact1098 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp7)))
private theorem fact1100 : ¬(T1Space (sp7)) :=
  propLogic4 _ _ _ _ fact1092 fact1095 fact1099 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp7)))
private theorem fact1101 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic31 _ _ Shared00.fact379 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1102 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic3 _ _ fact1101 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp7)))
private theorem fact1103 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1104 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2278 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1105 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)) := by
  have h2279 : Nonempty TopologyByExample.PosetTwoZeros := condition1104
  let : Nonempty TopologyByExample.PosetTwoZeros := h2279
  have h2277 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)) := inferInstance
  exact h2277
private theorem fact1106 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))) :=
  have _h2280 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)) := condition1105
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.PosetTwoZeros) ⊕ (sp63))))
private theorem fact1107 : ¬(TopologyByExample.ArcConnectedSpace (sp7)) :=
  propLogic32 _ _ fact1106 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1108 : ¬(T2Space (sp7)) :=
  propLogic20 _ _ _ fact1103 fact1107 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp7)))
private theorem fact1109 : TopologyByExample.DSpace (sp7) :=
  propLogic30 _ _ Shared00.fact390 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1110 : TopologyByExample.WellFilteredSpace (sp7) :=
  propLogic30 _ _ Shared00.fact418 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1111 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic31 _ _ Shared00.fact404 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1112 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic32 _ _ Shared00.fact372 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1113 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic100 _ _ _ Shared00.fact400 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1114 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic31 _ _ Shared00.fact374 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1115 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic31 _ _ Shared00.fact376 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1116 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic31 _ _ Shared00.fact384 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1117 : CompactSpace (sp7) :=
  propLogic30 _ _ Shared00.fact380 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1118 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic31 _ _ Shared00.fact396 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1119 : ¬(PrespectralSpace (sp7)) :=
  propLogic31 _ _ Shared00.fact382 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1120 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic31 _ _ Shared00.fact398 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1121 : LocallyPathConnectedSpace (sp7) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1122 : LocallyConnectedSpace (sp7) :=
  propLogic1 _ _ fact1121 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp7)))
private theorem fact1123 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic16 _ _ _ fact1122 fact1099 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp7)))
private theorem fact1124 : ¬(Finite (sp7)) :=
  propLogic31 _ _ Shared00.fact392 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1125 : ¬(SecondCountableTopology (sp7)) :=
  propLogic31 _ _ Shared00.fact402 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1126 : BaireSpace (sp7) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1127 : T0Space (sp7) :=
  propLogic30 _ _ Shared00.fact412 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (sp63)))))
private theorem fact1128 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic35 _ _ fact313 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1129 : ¬(T1Space (sp25)) :=
  have _h2325 : Nonempty (sp47) := condition339
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1130 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h2328 : Nonempty (sp47) := condition339
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1131 : ¬(T2Space (sp25)) :=
  have _h2331 : Nonempty (sp47) := condition339
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1132 : TopologyByExample.DSpace (sp25) :=
  propLogic36 _ _ fact317 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1133 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic36 _ _ fact318 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1134 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic35 _ _ fact319 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1135 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic74 _ _ fact320 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1136 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic99 _ _ _ fact321 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1137 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic35 _ _ fact322 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1138 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic35 _ _ fact323 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1139 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic35 _ _ fact324 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1140 : ¬(CompactSpace (sp25)) :=
  propLogic35 _ _ fact325 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1141 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic35 _ _ fact326 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1142 : ¬(PrespectralSpace (sp25)) :=
  propLogic35 _ _ fact327 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1143 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic36 _ _ fact328 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1144 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic35 _ _ fact329 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1145 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h2360 : Nonempty (sp47) := condition339
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1146 : ¬(Finite (sp25)) :=
  propLogic35 _ _ fact331 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1147 : Countable (sp25) :=
  propLogic36 _ _ fact332 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1148 : ¬(FirstCountableTopology (sp25)) :=
  propLogic35 _ _ fact333 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1149 : ¬(SecondCountableTopology (sp25)) :=
  propLogic35 _ _ fact334 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1150 : BaireSpace (sp25) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1151 : T0Space (sp25) :=
  propLogic36 _ _ fact336 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1152 : TopologyByExample.TDSpace (sp52) :=
  propLogic30 _ _ Shared02.fact952 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1153 : TopologyByExample.PathPreconnectedSpace (sp52) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp63)))
private theorem fact1154 : PreconnectedSpace (sp52) :=
  propLogic1 _ _ fact1153 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp52)))
private theorem fact1155 : TopologyByExample.HasIsolatedPoint (sp52) :=
  propLogic26 _ («conditional_rule.closed-extension-isolated-point» (X := (sp63)))
private theorem fact1156 : ¬(Finite (sp52)) :=
  propLogic31 _ _ Shared02.fact943 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1157 : ¬(Subsingleton (sp52)) :=
  propLogic3 _ _ fact1156 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp52)))
private theorem fact1158 : ¬(T1Space (sp52)) :=
  propLogic4 _ _ _ _ fact1154 fact1155 fact1157 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp52)))
private theorem fact1159 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp52)) :=
  propLogic3 _ _ fact1158 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp52)))
private theorem fact1160 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic0 _ _ fact1159 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp52)))
private theorem fact1161 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic31 _ _ Shared02.fact957 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1162 : ¬(T2Space (sp52)) :=
  propLogic3 _ _ fact1161 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp52)))
private theorem fact1163 : TopologyByExample.DSpace (sp52) :=
  propLogic30 _ _ Shared02.fact940 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1164 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic30 _ _ Shared02.fact935 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1165 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic32 _ _ Shared02.fact923 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1166 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic100 _ _ _ Shared02.fact953 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1167 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic31 _ _ Shared02.fact927 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1168 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic31 _ _ Shared02.fact926 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1169 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic31 _ _ Shared02.fact936 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1170 : ¬(CompactSpace (sp52)) :=
  propLogic31 _ _ Shared02.fact942 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1171 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic31 _ _ Shared02.fact925 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1172 : ¬(PrespectralSpace (sp52)) :=
  propLogic31 _ _ Shared02.fact931 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1173 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic30 _ _ Shared01.fact272 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1174 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic31 _ _ Shared02.fact950 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1175 : ¬(SecondCountableTopology (sp52)) :=
  propLogic31 _ _ Shared02.fact955 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1176 : ¬(IndiscreteTopology (sp52)) :=
  propLogic0 _ _ fact1175 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp52)))
private theorem fact1177 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic16 _ _ _ fact1154 fact1176 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp52)))
private theorem fact1178 : Countable (sp52) :=
  propLogic30 _ _ Shared02.fact938 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1179 : ¬(FirstCountableTopology (sp52)) :=
  propLogic31 _ _ Shared02.fact947 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1180 : BaireSpace (sp52) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1181 : T0Space (sp52) :=
  propLogic30 _ _ Shared02.fact960 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1182 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic31 _ _ fact337 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact1183 : ¬(T1Space (sp5)) :=
  propLogic3 _ _ fact1182 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp5)))
private theorem fact1184 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic3 _ _ fact1183 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp5)))
private theorem fact1185 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic0 _ _ fact1184 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp5)))
private theorem fact1186 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp29)))
private theorem fact1187 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp29)) :=
  have _h2447 : Nonempty (sp47) := condition339
  propLogic37 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp47)))
private theorem fact1188 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic32 _ _ fact1187 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp29)))
private theorem fact1189 : ¬(T2Space (sp5)) :=
  propLogic20 _ _ _ fact1186 fact1188 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1190 : TopologyByExample.DSpace (sp5) :=
  propLogic30 _ _ fact343 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1191 : TopologyByExample.WellFilteredSpace (sp5) :=
  propLogic30 _ _ fact344 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1192 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic31 _ _ fact345 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1193 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic32 _ _ fact346 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1194 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic100 _ _ _ fact347 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1195 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic31 _ _ fact348 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1196 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic31 _ _ fact349 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1197 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic31 _ _ fact350 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1198 : CompactSpace (sp5) :=
  propLogic30 _ _ fact351 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1199 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic31 _ _ fact352 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1200 : ¬(PrespectralSpace (sp5)) :=
  propLogic31 _ _ fact353 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1201 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic30 _ _ fact354 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1202 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic31 _ _ fact355 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1203 : LocallyPathConnectedSpace (sp5) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp29)))
private theorem fact1204 : LocallyConnectedSpace (sp5) :=
  propLogic1 _ _ fact1203 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp5)))
private theorem fact1205 : CountablyCompactSpace (sp29) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (sp47)))
private theorem fact1206 : CountablyCompactSpace (sp5) :=
  propLogic30 _ _ fact1205 («conditional_rule.closed-extension-countably-compact» (X := (sp29)))
private theorem fact1207 : ¬(FirstCountableTopology (sp5)) :=
  propLogic31 _ _ fact359 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1208 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic16 _ _ _ fact1206 fact1207 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp5)))
private theorem fact1209 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic16 _ _ _ fact1204 fact1208 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp5)))
private theorem fact1210 : ¬(Finite (sp5)) :=
  propLogic31 _ _ fact357 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1211 : Countable (sp5) :=
  propLogic30 _ _ fact358 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1212 : ¬(SecondCountableTopology (sp5)) :=
  propLogic31 _ _ fact360 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1213 : BaireSpace (sp5) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1214 : T0Space (sp5) :=
  propLogic30 _ _ fact362 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1215 : TopologyByExample.TDSpace (sp31) :=
  propLogic30 _ _ Shared01.fact319 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact1216 : Countable (sp31) :=
  propLogic30 _ _ Shared01.fact285 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1217 : TopologyByExample.UltraconnectedSpace (sp53) :=
  propLogic26 _ («conditional_rule.open-extension-ultraconnected» (X := (sp63)))
private theorem fact1218 : TopologyByExample.UltraconnectedSpace (sp31) :=
  propLogic30 _ _ fact1217 («conditional_rule.closed-extension-ultraconnected» (X := (sp53)))
private theorem fact1219 : NormalSpace (sp31) :=
  propLogic1 _ _ fact1218 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp31)))
private theorem fact1220 : CountablyCompactSpace (sp53) :=
  propLogic26 _ («conditional_rule.open-extension-countably-compact» (X := (sp63)))
private theorem fact1221 : CountablyCompactSpace (sp31) :=
  propLogic30 _ _ fact1220 («conditional_rule.closed-extension-countably-compact» (X := (sp53)))
private theorem fact1222 : ¬(FirstCountableTopology (sp31)) :=
  propLogic31 _ _ Shared01.fact293 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1223 : ¬(PerfectlyNormalSpace (sp31)) :=
  propLogic16 _ _ _ fact1221 fact1222 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp31)))
private theorem fact1224 : ¬(T1Space (sp31)) :=
  propLogic4 _ _ _ _ fact1216 fact1219 fact1223 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp31)))
private theorem fact1225 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp31)) :=
  propLogic3 _ _ fact1224 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp31)))
private theorem fact1226 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic0 _ _ fact1225 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp31)))
private theorem fact1227 : TopologyByExample.PathPreconnectedSpace (sp31) :=
  propLogic26 _ («conditional_rule.closed-extension-path-connected» (X := (sp53)))
private theorem fact1228 : TopologyByExample.PathPreconnectedSpace (sp53) :=
  propLogic26 _ («conditional_rule.open-extension-path-connected» (X := (sp63)))
private theorem fact1229 : ¬(Subsingleton (sp53)) :=
  propLogic3 _ _ Shared01.fact289 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp53)))
private theorem fact1230 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp53)) :=
  propLogic5 _ _ _ fact1228 fact1229 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp53)))
private theorem fact1231 : ¬(TopologyByExample.ArcConnectedSpace (sp31)) :=
  propLogic32 _ _ fact1230 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp53)))
private theorem fact1232 : ¬(T2Space (sp31)) :=
  propLogic20 _ _ _ fact1227 fact1231 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp31)))
private theorem fact1233 : TopologyByExample.DSpace (sp31) :=
  propLogic30 _ _ Shared01.fact287 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1234 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic30 _ _ Shared01.fact323 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1235 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact318 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1236 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic32 _ _ Shared01.fact253 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1237 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic100 _ _ _ Shared01.fact314 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1238 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact257 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1239 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact269 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1240 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact284 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1241 : CompactSpace (sp31) :=
  propLogic30 _ _ Shared01.fact274 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1242 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact299 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1243 : ¬(PrespectralSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact276 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1244 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic30 _ _ Shared01.fact273 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1245 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact306 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1246 : LocallyPathConnectedSpace (sp31) :=
  propLogic26 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp53)))
private theorem fact1247 : LocallyConnectedSpace (sp31) :=
  propLogic1 _ _ fact1246 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp31)))
private theorem fact1248 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic16 _ _ _ fact1247 fact1223 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp31)))
private theorem fact1249 : ¬(Finite (sp31)) :=
  propLogic31 _ _ Shared01.fact289 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1250 : ¬(SecondCountableTopology (sp31)) :=
  propLogic31 _ _ Shared01.fact316 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1251 : BaireSpace (sp31) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1252 : T0Space (sp31) :=
  propLogic30 _ _ Shared01.fact321 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1253 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic35 _ _ fact363 («conditional_rule.closed-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1254 : Nonempty (sp64) := by
  have h2582 : Nonempty TopologyByExample.Telophase := condition377
  let : Nonempty TopologyByExample.Telophase := h2582
  have h2583 : Nonempty (WithDiscreteTopology ℝ) := condition378
  let : Nonempty (WithDiscreteTopology ℝ) := h2583
  have h2581 : Nonempty (sp64) := inferInstance
  exact h2581
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1255 : Nonempty (sp35) := by
  have h2584 : Nonempty (sp64) := condition1254
  let : Nonempty (sp64) := h2584
  have h2580 : Nonempty (sp35) := inferInstance
  exact h2580
private theorem fact1256 : ¬(T1Space (sp12)) :=
  have _h2585 : Nonempty (sp35) := condition1255
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1257 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2588 : Nonempty (sp35) := condition1255
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1258 : ¬(T2Space (sp12)) :=
  have _h2591 : Nonempty (sp35) := condition1255
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1259 : TopologyByExample.DSpace (sp12) :=
  propLogic36 _ _ fact368 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1260 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic35 _ _ fact369 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1261 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic35 _ _ fact370 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1262 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic74 _ _ fact371 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1263 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic99 _ _ _ fact372 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1264 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic35 _ _ fact373 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1265 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic35 _ _ fact374 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1266 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic36 _ _ fact376 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1267 : ¬(CompactSpace (sp12)) :=
  propLogic35 _ _ fact380 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1268 : LocallyCompactSpace (sp12) :=
  propLogic36 _ _ fact382 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1269 : ¬(PrespectralSpace (sp12)) :=
  propLogic35 _ _ fact384 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1270 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic35 _ _ fact386 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1271 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic35 _ _ fact388 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1272 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2620 : Nonempty (sp35) := condition1255
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1273 : ¬(Finite (sp12)) :=
  propLogic35 _ _ fact390 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1274 : ¬(Countable (sp12)) :=
  propLogic35 _ _ fact392 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1275 : FirstCountableTopology (sp12) :=
  propLogic36 _ _ fact394 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1276 : ¬(SecondCountableTopology (sp12)) :=
  propLogic35 _ _ fact396 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1277 : BaireSpace (sp12) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1278 : T0Space (sp12) :=
  propLogic36 _ _ fact399 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1279 : TopologyByExample.TDSpace (sp64) :=
  propLogic49 _ _ _ Shared03.fact679 Shared03.fact130 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1280 : T1Space (sp64) :=
  propLogic49 _ _ _ Shared03.fact678 Shared03.fact121 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1281 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2639 : Nonempty TopologyByExample.Telophase := condition377
  have _h2640 : Nonempty (WithDiscreteTopology ℝ) := condition378
  propLogic51 _ _ _ Shared01.fact1071 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1282 : ¬(T2Space (sp64)) :=
  have _h2643 : Nonempty TopologyByExample.Telophase := condition377
  have _h2644 : Nonempty (WithDiscreteTopology ℝ) := condition378
  propLogic41 _ _ _ Shared01.fact1076 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1283 : TopologyByExample.SoberSpace (sp64) :=
  propLogic49 _ _ _ Shared03.fact735 Shared03.fact128 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1284 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic2 _ _ fact1283 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp64)))
private theorem fact1285 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h2651 : Nonempty TopologyByExample.Telophase := condition377
  have _h2652 : Nonempty (WithDiscreteTopology ℝ) := condition378
  propLogic41 _ _ _ Shared03.fact671 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1286 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h2655 : Nonempty TopologyByExample.Telophase := condition377
  have _h2656 : Nonempty (WithDiscreteTopology ℝ) := condition378
  propLogic52 _ _ _ _ _ Shared03.fact710 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1287 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h2659 : Nonempty TopologyByExample.Telophase := condition377
  have _h2660 : Nonempty (WithDiscreteTopology ℝ) := condition378
  propLogic41 _ _ _ Shared03.fact670 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1288 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h2663 : Nonempty TopologyByExample.Telophase := condition377
  have _h2664 : Nonempty (WithDiscreteTopology ℝ) := condition378
  propLogic41 _ _ _ Shared03.fact680 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1289 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2667 : Nonempty TopologyByExample.Telophase := condition377
  have _h2668 : Nonempty (WithDiscreteTopology ℝ) := condition378
  propLogic41 _ _ _ Shared01.fact1078 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1290 : ¬(Finite (sp64)) :=
  have _h2671 : Nonempty TopologyByExample.Telophase := condition377
  have _h2672 : Nonempty (WithDiscreteTopology ℝ) := condition378
  propLogic40 _ _ _ Shared03.fact113 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1291 : BaireSpace (sp64) :=
  have _h2675 : Nonempty TopologyByExample.Telophase := condition377
  have _h2676 : Nonempty (WithDiscreteTopology ℝ) := condition378
  propLogic47 _ _ _ _ _ _ _ Shared03.fact725 Shared03.fact118 Shared03.fact131 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1292 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic61 _ _ _ Shared02.fact737 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1293 : ¬(T1Space (sp24)) :=
  propLogic62 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1294 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic62 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1295 : ¬(T2Space (sp24)) :=
  propLogic62 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1296 : TopologyByExample.DSpace (sp24) :=
  propLogic72 _ _ _ Shared02.fact86 Shared02.fact724 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1297 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic72 _ _ _ Shared02.fact124 Shared02.fact743 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1298 : TopologyByExample.SoberSpace (sp24) :=
  propLogic72 _ _ _ Shared02.fact110 Shared02.fact736 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1299 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic61 _ _ _ Shared02.fact704 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1300 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic61 _ _ _ Shared02.fact733 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1301 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic61 _ _ _ Shared02.fact707 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1302 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic61 _ _ _ Shared02.fact714 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1303 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic72 _ _ _ Shared02.fact83 Shared02.fact722 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1304 : CompactSpace (sp24) :=
  propLogic72 _ _ _ Shared02.fact74 Shared02.fact718 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1305 : LocallyCompactSpace (sp24) :=
  propLogic72 _ _ _ Shared02.fact99 Shared02.fact731 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1306 : ¬(PrespectralSpace (sp24)) :=
  propLogic61 _ _ _ Shared02.fact719 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1307 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic61 _ _ _ Shared02.fact716 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1308 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic62 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1309 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic62 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1310 : ¬(Finite (sp24)) :=
  propLogic62 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1311 : ¬(Countable (sp24)) :=
  propLogic62 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1312 : FirstCountableTopology (sp24) :=
  propLogic72 _ _ _ Shared02.fact93 Shared02.fact727 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1313 : ¬(SecondCountableTopology (sp24)) :=
  propLogic62 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1314 : BaireSpace (sp24) :=
  propLogic72 _ _ _ Shared02.fact67 Shared02.fact709 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1315 : T0Space (sp24) :=
  propLogic72 _ _ _ Shared02.fact117 Shared02.fact739 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1316 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic35 _ _ fact453 («conditional_rule.closed-extension-t-d» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1317 : Nonempty (sp41) := by
  have h2731 : Nonempty (sp61) := condition474
  let : Nonempty (sp61) := h2731
  have h2732 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2732
  have h2730 : Nonempty (sp41) := inferInstance
  exact h2730
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1318 : Nonempty (sp4) := by
  have h2733 : Nonempty (sp41) := condition1317
  let : Nonempty (sp41) := h2733
  have h2729 : Nonempty (sp4) := inferInstance
  exact h2729
private theorem fact1319 : ¬(T1Space (sp0)) :=
  have _h2734 : Nonempty (sp4) := condition1318
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp4)))
private theorem fact1320 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2737 : Nonempty (sp4) := condition1318
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp4)))
private theorem fact1321 : ¬(T2Space (sp0)) :=
  have _h2740 : Nonempty (sp4) := condition1318
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp4)))
private theorem fact1322 : TopologyByExample.DSpace (sp0) :=
  propLogic36 _ _ fact458 («conditional_rule.closed-extension-d-space» (X := (sp4)))
private theorem fact1323 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic35 _ _ fact459 («conditional_rule.closed-extension-well-filtered» (X := (sp4)))
private theorem fact1324 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic35 _ _ fact460 («conditional_rule.closed-extension-sober» (X := (sp4)))
private theorem fact1325 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic74 _ _ fact461 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp4)))
private theorem fact1326 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic99 _ _ _ fact462 («conditional_rule.closed-extension-scott» (X := (sp4)))
private theorem fact1327 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic35 _ _ fact463 («conditional_rule.closed-extension-b-space» (X := (sp4)))
private theorem fact1328 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic35 _ _ fact464 («conditional_rule.closed-extension-c-space» (X := (sp4)))
private theorem fact1329 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic36 _ _ fact466 («conditional_rule.closed-extension-core-compact» (X := (sp4)))
private theorem fact1330 : CompactSpace (sp0) :=
  propLogic36 _ _ fact468 («conditional_rule.closed-extension-compact» (X := (sp4)))
private theorem fact1331 : LocallyCompactSpace (sp0) :=
  propLogic36 _ _ fact470 («conditional_rule.closed-extension-locally-compact» (X := (sp4)))
private theorem fact1332 : PrespectralSpace (sp0) :=
  propLogic36 _ _ fact472 («conditional_rule.closed-extension-compact-open-basis» (X := (sp4)))
private theorem fact1333 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic35 _ _ fact477 («conditional_rule.closed-extension-coherent» (X := (sp4)))
private theorem fact1334 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic35 _ _ fact479 («conditional_rule.closed-extension-noetherian» (X := (sp4)))
private theorem fact1335 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2769 : Nonempty (sp4) := condition1318
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp4)))
private theorem fact1336 : ¬(Finite (sp0)) :=
  propLogic35 _ _ fact481 («conditional_rule.closed-extension-finite» (X := (sp4)))
private theorem fact1337 : ¬(Countable (sp0)) :=
  propLogic35 _ _ fact483 («conditional_rule.closed-extension-countable» (X := (sp4)))
private theorem fact1338 : FirstCountableTopology (sp0) :=
  propLogic36 _ _ fact485 («conditional_rule.closed-extension-first-countable» (X := (sp4)))
private theorem fact1339 : ¬(SecondCountableTopology (sp0)) :=
  propLogic35 _ _ fact487 («conditional_rule.closed-extension-second-countable» (X := (sp4)))
private theorem fact1340 : BaireSpace (sp0) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp4)))
private theorem fact1341 : T0Space (sp0) :=
  propLogic36 _ _ fact490 («conditional_rule.closed-extension-t0» (X := (sp4)))
private theorem fact1342 : TopologyByExample.TDSpace (sp6) :=
  propLogic36 _ _ fact491 («conditional_rule.closed-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1343 : Nonempty (sp30) := by
  have h2787 : Nonempty (sp61) := condition474
  let : Nonempty (sp61) := h2787
  have h2786 : Nonempty (sp30) := inferInstance
  exact h2786
private theorem fact1344 : ¬(T1Space (sp6)) :=
  have _h2788 : Nonempty (sp30) := condition1343
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact1345 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2791 : Nonempty (sp30) := condition1343
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact1346 : ¬(T2Space (sp6)) :=
  have _h2794 : Nonempty (sp30) := condition1343
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact1347 : TopologyByExample.DSpace (sp6) :=
  propLogic36 _ _ fact495 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1348 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic35 _ _ fact496 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1349 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic35 _ _ fact497 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1350 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic74 _ _ fact498 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1351 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic99 _ _ _ fact499 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1352 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic35 _ _ fact500 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1353 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic35 _ _ fact501 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1354 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic36 _ _ fact502 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1355 : CompactSpace (sp6) :=
  propLogic36 _ _ fact503 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1356 : LocallyCompactSpace (sp6) :=
  propLogic36 _ _ fact504 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1357 : PrespectralSpace (sp6) :=
  propLogic36 _ _ fact505 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1358 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic35 _ _ fact506 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1359 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic35 _ _ fact507 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1360 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2823 : Nonempty (sp30) := condition1343
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1361 : ¬(Finite (sp6)) :=
  propLogic35 _ _ fact509 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1362 : ¬(Countable (sp6)) :=
  propLogic35 _ _ fact510 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1363 : FirstCountableTopology (sp6) :=
  propLogic36 _ _ fact511 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1364 : ¬(SecondCountableTopology (sp6)) :=
  propLogic35 _ _ fact512 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1365 : BaireSpace (sp6) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1366 : T0Space (sp6) :=
  propLogic36 _ _ fact514 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1367 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic71 _ _ _ Shared02.fact408 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1368 : ¬(T1Space (sp17)) :=
  propLogic66 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1369 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic66 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1370 : ¬(T2Space (sp17)) :=
  propLogic66 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1371 : TopologyByExample.DSpace (sp17) :=
  propLogic67 _ _ _ Shared02.fact86 Shared02.fact399 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1372 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic67 _ _ _ Shared02.fact124 Shared02.fact411 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1373 : TopologyByExample.SoberSpace (sp17) :=
  propLogic67 _ _ _ Shared02.fact110 Shared02.fact406 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1374 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic71 _ _ _ Shared02.fact381 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1375 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic71 _ _ _ Shared02.fact405 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1376 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic71 _ _ _ Shared02.fact382 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1377 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic71 _ _ _ Shared02.fact390 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1378 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic67 _ _ _ Shared02.fact83 Shared02.fact398 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1379 : CompactSpace (sp17) :=
  propLogic67 _ _ _ Shared02.fact74 Shared02.fact394 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1380 : LocallyCompactSpace (sp17) :=
  propLogic67 _ _ _ Shared02.fact99 Shared02.fact404 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1381 : PrespectralSpace (sp17) :=
  propLogic67 _ _ _ Shared02.fact78 Shared02.fact396 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1382 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic71 _ _ _ Shared02.fact391 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1383 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic66 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1384 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic66 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1385 : ¬(Finite (sp17)) :=
  propLogic66 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1386 : ¬(Countable (sp17)) :=
  propLogic66 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1387 : FirstCountableTopology (sp17) :=
  propLogic67 _ _ _ Shared02.fact93 Shared02.fact403 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1388 : ¬(SecondCountableTopology (sp17)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1389 : BaireSpace (sp17) :=
  propLogic67 _ _ _ Shared02.fact67 Shared02.fact389 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1390 : T0Space (sp17) :=
  propLogic67 _ _ _ Shared02.fact117 Shared02.fact410 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1391 : TopologyByExample.TDSpace (sp41) :=
  propLogic59 _ _ _ Shared02.fact116 Shared02.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1392 : ¬(T1Space (sp41)) :=
  have _h2888 : Nonempty (sp61) := condition474
  have _h2889 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic62 _ _ _ Shared02.fact118 («conditional_rule.product-t1» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1393 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h2892 : Nonempty (sp61) := condition474
  have _h2893 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic60 _ _ _ Shared02.fact19 («conditional_rule.product-kc-space-factors» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1394 : ¬(T2Space (sp41)) :=
  have _h2896 : Nonempty (sp61) := condition474
  have _h2897 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact24 («conditional_rule.product-t2» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1395 : TopologyByExample.SoberSpace (sp41) :=
  propLogic59 _ _ _ Shared02.fact110 Shared02.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1396 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic2 _ _ fact1395 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp41)))
private theorem fact1397 : ¬(AlexandrovDiscrete (sp41)) :=
  have _h2904 : Nonempty (sp61) := condition474
  have _h2905 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact3 («conditional_rule.product-alexandrov» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1398 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  have _h2908 : Nonempty (sp61) := condition474
  have _h2909 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic63 _ _ _ _ _ Shared02.fact21 («conditional_rule.product-scott-transfers» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1399 : ¬(TopologyByExample.BSpace (sp41)) :=
  have _h2912 : Nonempty (sp61) := condition474
  have _h2913 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact5 («conditional_rule.product-b-space» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1400 : ¬(TopologyByExample.CSpace (sp41)) :=
  have _h2916 : Nonempty (sp61) := condition474
  have _h2917 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact4 («conditional_rule.product-c-space» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1401 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h2920 : Nonempty (sp61) := condition474
  have _h2921 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact1 («conditional_rule.product-zero-dimensional» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1402 : ¬(Finite (sp41)) :=
  have _h2924 : Nonempty (sp61) := condition474
  have _h2925 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic61 _ _ _ Shared02.fact16 («conditional_rule.product-finite» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1403 : BaireSpace (sp41) :=
  have _h2928 : Nonempty (sp61) := condition474
  have _h2929 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition475
  propLogic64 _ _ _ _ _ _ _ Shared02.fact67 Shared02.fact7 Shared02.fact9 («conditional_rule.product-baire-transfers» (X := (sp61)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1404 : TopologyByExample.TDSpace (sp58) :=
  propLogic72 _ _ _ fact518 Shared02.fact22 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1405 : T1Space (sp58) :=
  propLogic72 _ _ _ fact517 Shared02.fact0 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1406 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact19 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1407 : ¬(T2Space (sp58)) :=
  propLogic61 _ _ _ Shared02.fact24 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1408 : TopologyByExample.DSpace (sp58) :=
  propLogic72 _ _ _ fact523 Shared02.fact15 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1409 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact833 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1410 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic72 _ _ _ fact1409 Shared02.fact9 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1411 : TopologyByExample.SoberSpace (sp58) :=
  propLogic72 _ _ _ fact553 Shared02.fact8 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1412 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic61 _ _ _ Shared02.fact3 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1413 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact21 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1414 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact5 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1415 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact4 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1416 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic72 _ _ _ fact544 Shared02.fact13 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1417 : CompactSpace (sp58) :=
  propLogic72 _ _ _ fact540 Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1418 : LocallyCompactSpace (sp58) :=
  propLogic72 _ _ _ fact543 Shared02.fact7 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1419 : PrespectralSpace (sp58) :=
  propLogic72 _ _ _ fact550 Shared02.fact6 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1420 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact11 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1421 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact20 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1422 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact1 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1423 : ¬(Finite (sp58)) :=
  propLogic61 _ _ _ Shared02.fact16 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1424 : ¬(Countable (sp58)) :=
  propLogic61 _ _ _ Shared02.fact14 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1425 : FirstCountableTopology (sp58) :=
  propLogic72 _ _ _ fact554 Shared02.fact18 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1426 : ¬(SecondCountableTopology (sp58)) :=
  propLogic62 _ _ _ fact528 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1427 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact540 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1428 : BaireSpace TopologyByExample.DoubleArrow :=
  propLogic49 _ _ _ fact1427 fact542 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1429 : BaireSpace (sp58) :=
  propLogic72 _ _ _ fact1428 Shared02.fact10 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1430 : T0Space (sp58) :=
  propLogic72 _ _ _ fact565 Shared02.fact23 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1431 : ¬(T1Space (sp39)) :=
  have _h2987 : Nonempty (sp61) := condition474
  have _h2988 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic62 _ _ _ Shared02.fact118 («conditional_rule.product-t1» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1432 : ¬(T1Space (sp10)) :=
  propLogic71 _ _ _ fact1431 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1433 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h2993 : Nonempty (sp61) := condition474
  have _h2994 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic102 _ _ _ Shared02.fact98 («conditional_rule.product-kc-space-factors» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1434 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic71 _ _ _ fact1433 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1435 : ¬(T2Space (sp39)) :=
  have _h2999 : Nonempty (sp61) := condition474
  have _h3000 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic62 _ _ _ Shared02.fact120 («conditional_rule.product-t2» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1436 : ¬(T2Space (sp10)) :=
  propLogic71 _ _ _ fact1435 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1437 : TopologyByExample.DSpace (sp10) :=
  propLogic67 _ _ _ Shared00.fact1096 fact578 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1438 : TopologyByExample.SoberSpace (sp39) :=
  propLogic59 _ _ _ Shared02.fact110 Shared03.fact303 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1439 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic2 _ _ fact1438 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp39)))
private theorem fact1440 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact507 fact1439 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1441 : TopologyByExample.SoberSpace (sp10) :=
  propLogic67 _ _ _ Shared03.fact506 fact1438 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1442 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h3015 : Nonempty (sp61) := condition474
  have _h3016 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic62 _ _ _ Shared02.fact131 («conditional_rule.product-zero-dimensional» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1443 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic71 _ _ _ fact1442 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1444 : ¬(Finite (sp39)) :=
  have _h3021 : Nonempty (sp61) := condition474
  have _h3022 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic62 _ _ _ Shared02.fact88 («conditional_rule.product-finite» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1445 : ¬(Finite (sp10)) :=
  propLogic71 _ _ _ fact1444 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1446 : BaireSpace (sp39) :=
  have _h3027 : Nonempty (sp61) := condition474
  have _h3028 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition598
  propLogic64 _ _ _ _ _ _ _ Shared02.fact67 Shared03.fact294 Shared03.fact309 («conditional_rule.product-baire-transfers» (X := (sp61)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1447 : BaireSpace (sp10) :=
  propLogic67 _ _ _ Shared02.fact989 fact1446 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp39)))
private theorem fact1448 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic61 _ _ _ Shared01.fact657 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1449 : ¬(T1Space (sp22)) :=
  propLogic62 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1450 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic62 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1451 : ¬(T2Space (sp22)) :=
  propLogic62 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1452 : TopologyByExample.DSpace (sp22) :=
  propLogic72 _ _ _ Shared02.fact86 Shared01.fact644 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1453 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic72 _ _ _ Shared02.fact124 Shared01.fact662 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1454 : TopologyByExample.SoberSpace (sp22) :=
  propLogic72 _ _ _ Shared02.fact110 Shared01.fact656 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1455 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic61 _ _ _ Shared01.fact623 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1456 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic72 _ _ _ Shared02.fact103 Shared01.fact652 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1457 : TopologyByExample.BSpace (sp22) :=
  propLogic72 _ _ _ Shared02.fact60 Shared01.fact626 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1458 : TopologyByExample.CSpace (sp22) :=
  propLogic72 _ _ _ Shared02.fact70 Shared01.fact631 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1459 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic72 _ _ _ Shared02.fact83 Shared01.fact640 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1460 : CompactSpace (sp22) :=
  propLogic72 _ _ _ Shared02.fact74 Shared01.fact635 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1461 : LocallyCompactSpace (sp22) :=
  propLogic72 _ _ _ Shared02.fact99 Shared01.fact649 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1462 : PrespectralSpace (sp22) :=
  propLogic72 _ _ _ Shared02.fact78 Shared01.fact637 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1463 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic61 _ _ _ Shared01.fact633 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1464 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic62 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1465 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic62 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1466 : ¬(Finite (sp22)) :=
  propLogic62 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1467 : ¬(Countable (sp22)) :=
  propLogic62 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1468 : FirstCountableTopology (sp22) :=
  propLogic72 _ _ _ Shared02.fact93 Shared01.fact647 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1469 : ¬(SecondCountableTopology (sp22)) :=
  propLogic62 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1470 : BaireSpace (sp22) :=
  propLogic72 _ _ _ Shared02.fact67 Shared01.fact629 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1471 : T0Space (sp22) :=
  propLogic72 _ _ _ Shared02.fact117 Shared01.fact659 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1472 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic71 _ _ _ Shared03.fact524 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1473 : ¬(T1Space (sp8)) :=
  propLogic66 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1474 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic66 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1475 : ¬(T2Space (sp8)) :=
  propLogic66 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1476 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic71 _ _ _ Shared03.fact517 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1477 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic71 _ _ _ Shared03.fact526 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1478 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic71 _ _ _ Shared03.fact523 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1479 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic71 _ _ _ Shared03.fact499 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1480 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic71 _ _ _ Shared03.fact522 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1481 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic71 _ _ _ Shared03.fact502 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1482 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic71 _ _ _ Shared03.fact509 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1483 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic67 _ _ _ Shared02.fact83 Shared03.fact516 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1484 : CompactSpace (sp8) :=
  propLogic67 _ _ _ Shared02.fact74 Shared03.fact513 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1485 : LocallyCompactSpace (sp8) :=
  propLogic67 _ _ _ Shared02.fact99 Shared03.fact521 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1486 : PrespectralSpace (sp8) :=
  propLogic67 _ _ _ Shared02.fact78 Shared03.fact514 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1487 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic67 _ _ _ Shared02.fact71 Shared03.fact511 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1488 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic66 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1489 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic66 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1490 : ¬(Finite (sp8)) :=
  propLogic66 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1491 : ¬(Countable (sp8)) :=
  propLogic66 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1492 : FirstCountableTopology (sp8) :=
  propLogic67 _ _ _ Shared02.fact93 Shared03.fact520 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1493 : ¬(SecondCountableTopology (sp8)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1494 : BaireSpace (sp8) :=
  propLogic67 _ _ _ Shared02.fact67 Shared03.fact508 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1495 : T0Space (sp8) :=
  propLogic67 _ _ _ Shared02.fact117 Shared03.fact525 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1496 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic35 _ _ fact770 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1497 : Nonempty (sp32) := by
  have h3131 : Nonempty (sp61) := condition474
  let : Nonempty (sp61) := h3131
  have h3130 : Nonempty (sp32) := inferInstance
  exact h3130
private theorem fact1498 : ¬(T1Space (sp9)) :=
  have _h3132 : Nonempty (sp32) := condition1497
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1499 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h3135 : Nonempty (sp32) := condition1497
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1500 : ¬(T2Space (sp9)) :=
  have _h3138 : Nonempty (sp32) := condition1497
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1501 : TopologyByExample.DSpace (sp9) :=
  propLogic36 _ _ fact774 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1502 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic35 _ _ fact775 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1503 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic35 _ _ fact776 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1504 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic74 _ _ fact777 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1505 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic99 _ _ _ fact778 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1506 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic35 _ _ fact779 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1507 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic35 _ _ fact780 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1508 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic36 _ _ fact781 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1509 : CompactSpace (sp9) :=
  propLogic36 _ _ fact782 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1510 : LocallyCompactSpace (sp9) :=
  propLogic36 _ _ fact783 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1511 : PrespectralSpace (sp9) :=
  propLogic36 _ _ fact784 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1512 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic36 _ _ fact785 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1513 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic35 _ _ fact786 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1514 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h3167 : Nonempty (sp32) := condition1497
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1515 : ¬(Finite (sp9)) :=
  propLogic35 _ _ fact788 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1516 : ¬(Countable (sp9)) :=
  propLogic35 _ _ fact789 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1517 : FirstCountableTopology (sp9) :=
  propLogic36 _ _ fact790 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1518 : ¬(SecondCountableTopology (sp9)) :=
  propLogic35 _ _ fact791 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1519 : BaireSpace (sp9) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1520 : T0Space (sp9) :=
  propLogic36 _ _ fact793 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1521 : TopologyByExample.TDSpace (sp34) :=
  propLogic36 _ _ fact794 («conditional_rule.closed-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1522 : Nonempty (sp54) := by
  have h3185 : Nonempty (sp61) := condition474
  let : Nonempty (sp61) := h3185
  have h3184 : Nonempty (sp54) := inferInstance
  exact h3184
private theorem fact1523 : ¬(T1Space (sp34)) :=
  have _h3186 : Nonempty (sp54) := condition1522
  propLogic37 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1524 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h3189 : Nonempty (sp54) := condition1522
  propLogic37 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1525 : ¬(T2Space (sp34)) :=
  have _h3192 : Nonempty (sp54) := condition1522
  propLogic37 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1526 : TopologyByExample.DSpace (sp34) :=
  propLogic36 _ _ fact798 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1527 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic35 _ _ fact799 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1528 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic35 _ _ fact800 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1529 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic74 _ _ fact801 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1530 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic99 _ _ _ fact802 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1531 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic35 _ _ fact803 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1532 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic35 _ _ fact804 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1533 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic36 _ _ fact805 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1534 : CompactSpace (sp34) :=
  propLogic36 _ _ fact806 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1535 : LocallyCompactSpace (sp34) :=
  propLogic36 _ _ fact807 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1536 : PrespectralSpace (sp34) :=
  propLogic36 _ _ fact808 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1537 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic36 _ _ fact809 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1538 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic35 _ _ fact810 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1539 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h3221 : Nonempty (sp54) := condition1522
  propLogic37 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1540 : ¬(Finite (sp34)) :=
  propLogic35 _ _ fact812 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1541 : ¬(Countable (sp34)) :=
  propLogic35 _ _ fact813 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1542 : FirstCountableTopology (sp34) :=
  propLogic36 _ _ fact814 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1543 : ¬(SecondCountableTopology (sp34)) :=
  propLogic35 _ _ fact815 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1544 : BaireSpace (sp34) :=
  propLogic26 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1545 : T0Space (sp34) :=
  propLogic36 _ _ fact817 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1546 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic61 _ _ _ Shared02.fact1013 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1547 : ¬(T1Space (sp15)) :=
  propLogic62 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1548 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic62 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1549 : ¬(T2Space (sp15)) :=
  propLogic62 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1550 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic61 _ _ _ Shared02.fact1002 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1551 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic61 _ _ _ Shared02.fact1017 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1552 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic61 _ _ _ Shared02.fact1012 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1553 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic61 _ _ _ Shared02.fact985 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1554 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic72 _ _ _ Shared02.fact103 Shared02.fact1010 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1555 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic61 _ _ _ Shared02.fact988 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1556 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic61 _ _ _ Shared02.fact991 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1557 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic72 _ _ _ Shared02.fact83 Shared02.fact1001 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1558 : CompactSpace (sp15) :=
  propLogic72 _ _ _ Shared02.fact74 Shared02.fact996 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1559 : LocallyCompactSpace (sp15) :=
  propLogic72 _ _ _ Shared02.fact99 Shared02.fact1008 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1560 : PrespectralSpace (sp15) :=
  propLogic72 _ _ _ Shared02.fact78 Shared02.fact998 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1561 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic72 _ _ _ Shared02.fact71 Shared02.fact994 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1562 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic62 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1563 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic62 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1564 : ¬(Finite (sp15)) :=
  propLogic62 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1565 : ¬(Countable (sp15)) :=
  propLogic62 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1566 : FirstCountableTopology (sp15) :=
  propLogic72 _ _ _ Shared02.fact93 Shared02.fact1006 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1567 : ¬(SecondCountableTopology (sp15)) :=
  propLogic62 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1568 : BaireSpace (sp15) :=
  propLogic72 _ _ _ Shared02.fact67 Shared02.fact990 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1569 : T0Space (sp15) :=
  propLogic72 _ _ _ Shared02.fact117 Shared02.fact1014 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1570 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic40 _ _ _ Shared03.fact496 («conditional_rule.sum-t-d» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1571 : ¬(T1Space (sp40)) :=
  propLogic41 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1572 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic41 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1573 : ¬(T2Space (sp40)) :=
  propLogic41 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1574 : TopologyByExample.DSpace (sp40) :=
  propLogic42 _ _ _ Shared02.fact86 Shared00.fact1096 («conditional_rule.sum-d-space» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1575 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic42 _ _ _ Shared02.fact124 Shared03.fact507 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1576 : TopologyByExample.SoberSpace (sp40) :=
  propLogic42 _ _ _ Shared02.fact110 Shared03.fact506 («conditional_rule.sum-sober» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1577 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic40 _ _ _ Shared03.fact497 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1578 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic42 _ _ _ Shared02.fact103 Shared03.fact1033 («conditional_rule.sum-scott» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1579 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic40 _ _ _ Shared03.fact501 («conditional_rule.sum-b-space» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1580 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic40 _ _ _ Shared03.fact500 («conditional_rule.sum-c-space» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1581 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic42 _ _ _ Shared02.fact83 Shared03.fact515 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1582 : CompactSpace (sp40) :=
  propLogic42 _ _ _ Shared02.fact74 Shared03.fact512 («conditional_rule.sum-compact» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1583 : LocallyCompactSpace (sp40) :=
  propLogic42 _ _ _ Shared02.fact99 Shared03.fact505 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1584 : PrespectralSpace (sp40) :=
  propLogic42 _ _ _ Shared02.fact78 Shared03.fact504 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1585 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic42 _ _ _ Shared02.fact71 Shared03.fact1024 («conditional_rule.sum-coherent» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1586 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic41 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1587 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic41 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1588 : ¬(Finite (sp40)) :=
  propLogic41 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1589 : ¬(Countable (sp40)) :=
  propLogic41 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1590 : FirstCountableTopology (sp40) :=
  propLogic42 _ _ _ Shared02.fact93 Shared03.fact519 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1591 : ¬(SecondCountableTopology (sp40)) :=
  propLogic41 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1592 : BaireSpace (sp40) :=
  propLogic42 _ _ _ Shared02.fact67 Shared02.fact989 («conditional_rule.sum-baire» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1593 : T0Space (sp40) :=
  propLogic42 _ _ _ Shared02.fact117 Shared03.fact495 («conditional_rule.sum-t0» (X := (sp61)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1594 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic71 _ _ _ Shared01.fact365 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1595 : ¬(T1Space (sp11)) :=
  propLogic66 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1596 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic66 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1597 : ¬(T2Space (sp11)) :=
  propLogic66 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1598 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic71 _ _ _ Shared01.fact349 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1599 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic71 _ _ _ Shared01.fact371 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1600 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic71 _ _ _ Shared01.fact364 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1601 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic71 _ _ _ Shared01.fact327 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1602 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic71 _ _ _ Shared01.fact360 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1603 : TopologyByExample.BSpace (sp11) :=
  propLogic67 _ _ _ Shared02.fact60 Shared01.fact330 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1604 : TopologyByExample.CSpace (sp11) :=
  propLogic67 _ _ _ Shared02.fact70 Shared01.fact334 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1605 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic67 _ _ _ Shared02.fact83 Shared01.fact344 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1606 : CompactSpace (sp11) :=
  propLogic67 _ _ _ Shared02.fact74 Shared01.fact339 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1607 : LocallyCompactSpace (sp11) :=
  propLogic67 _ _ _ Shared02.fact99 Shared01.fact359 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1608 : PrespectralSpace (sp11) :=
  propLogic67 _ _ _ Shared02.fact78 Shared01.fact341 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1609 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic67 _ _ _ Shared02.fact71 Shared01.fact337 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1610 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic66 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1611 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic66 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1612 : ¬(Finite (sp11)) :=
  propLogic66 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1613 : ¬(Countable (sp11)) :=
  propLogic66 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1614 : FirstCountableTopology (sp11) :=
  propLogic67 _ _ _ Shared02.fact93 Shared01.fact354 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1615 : ¬(SecondCountableTopology (sp11)) :=
  propLogic66 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1616 : BaireSpace (sp11) :=
  propLogic67 _ _ _ Shared02.fact67 Shared01.fact332 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1617 : T0Space (sp11) :=
  propLogic67 _ _ _ Shared02.fact117 Shared01.fact366 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1618 : TopologyByExample.TDSpace (sp37) :=
  propLogic72 _ _ _ Shared02.fact116 Shared03.fact480 («conditional_rule.sum-t-d» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1619 : ¬(T1Space (sp37)) :=
  propLogic61 _ _ _ Shared03.fact483 («conditional_rule.sum-t1» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1620 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic61 _ _ _ Shared03.fact471 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1621 : ¬(T2Space (sp37)) :=
  propLogic61 _ _ _ Shared03.fact485 («conditional_rule.sum-t2» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1622 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic61 _ _ _ Shared03.fact462 («conditional_rule.sum-d-space» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1623 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic61 _ _ _ Shared03.fact470 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1624 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic61 _ _ _ Shared03.fact478 («conditional_rule.sum-sober» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1625 : AlexandrovDiscrete (sp37) :=
  propLogic72 _ _ _ fact652 Shared03.fact440 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1626 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic61 _ _ _ Shared03.fact464 («conditional_rule.sum-scott» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1627 : TopologyByExample.BSpace (sp37) :=
  propLogic72 _ _ _ Shared02.fact60 Shared03.fact442 («conditional_rule.sum-b-space» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1628 : TopologyByExample.CSpace (sp37) :=
  propLogic72 _ _ _ Shared02.fact70 Shared03.fact448 («conditional_rule.sum-c-space» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1629 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic72 _ _ _ Shared02.fact83 Shared03.fact457 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1630 : CompactSpace (sp37) :=
  propLogic72 _ _ _ Shared02.fact74 Shared03.fact451 («conditional_rule.sum-compact» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1631 : LocallyCompactSpace (sp37) :=
  propLogic72 _ _ _ Shared02.fact99 Shared03.fact456 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1632 : PrespectralSpace (sp37) :=
  propLogic72 _ _ _ Shared02.fact78 Shared03.fact454 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1633 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic72 _ _ _ Shared02.fact71 Shared02.fact30 («conditional_rule.sum-coherent» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1634 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic62 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1635 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic61 _ _ _ Shared03.fact493 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1636 : ¬(Finite (sp37)) :=
  propLogic61 _ _ _ Shared03.fact465 («conditional_rule.sum-finite» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1637 : ¬(Countable (sp37)) :=
  propLogic61 _ _ _ Shared03.fact460 («conditional_rule.sum-countable» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1638 : FirstCountableTopology (sp37) :=
  propLogic72 _ _ _ Shared02.fact93 Shared03.fact467 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1639 : ¬(SecondCountableTopology (sp37)) :=
  propLogic61 _ _ _ Shared03.fact476 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1640 : BaireSpace (sp37) :=
  propLogic72 _ _ _ Shared02.fact67 Shared03.fact444 («conditional_rule.sum-baire» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1641 : T0Space (sp37) :=
  propLogic72 _ _ _ Shared02.fact117 Shared03.fact469 («conditional_rule.sum-t0» (X := (sp61)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1642 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic61 _ _ _ Shared03.fact434 («conditional_rule.sum-t-d» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1643 : ¬(T1Space (sp45)) :=
  propLogic62 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1644 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic62 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1645 : ¬(T2Space (sp45)) :=
  propLogic62 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1646 : TopologyByExample.DSpace (sp45) :=
  propLogic72 _ _ _ Shared02.fact86 Shared02.fact386 («conditional_rule.sum-d-space» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1647 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic72 _ _ _ Shared02.fact124 Shared02.fact388 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1648 : TopologyByExample.SoberSpace (sp45) :=
  propLogic72 _ _ _ Shared02.fact110 Shared02.fact387 («conditional_rule.sum-sober» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1649 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic61 _ _ _ Shared02.fact702 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1650 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic72 _ _ _ Shared02.fact103 Shared02.fact840 («conditional_rule.sum-scott» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1651 : TopologyByExample.BSpace (sp45) :=
  propLogic72 _ _ _ Shared02.fact60 Shared03.fact418 («conditional_rule.sum-b-space» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1652 : TopologyByExample.CSpace (sp45) :=
  propLogic72 _ _ _ Shared02.fact70 Shared03.fact423 («conditional_rule.sum-c-space» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1653 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic72 _ _ _ Shared02.fact83 Shared03.fact425 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1654 : CompactSpace (sp45) :=
  propLogic72 _ _ _ Shared02.fact74 Shared03.fact415 («conditional_rule.sum-compact» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1655 : LocallyCompactSpace (sp45) :=
  propLogic72 _ _ _ Shared02.fact99 Shared03.fact424 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1656 : PrespectralSpace (sp45) :=
  propLogic72 _ _ _ Shared02.fact78 Shared03.fact419 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1657 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic72 _ _ _ Shared02.fact71 Shared02.fact829 («conditional_rule.sum-coherent» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1658 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic62 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1659 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic62 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1660 : ¬(Finite (sp45)) :=
  propLogic62 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1661 : ¬(Countable (sp45)) :=
  propLogic62 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1662 : FirstCountableTopology (sp45) :=
  propLogic72 _ _ _ Shared02.fact93 Shared02.fact402 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1663 : ¬(SecondCountableTopology (sp45)) :=
  propLogic62 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1664 : BaireSpace (sp45) :=
  propLogic72 _ _ _ Shared02.fact67 Shared01.fact179 («conditional_rule.sum-baire» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1665 : T0Space (sp45) :=
  propLogic72 _ _ _ Shared02.fact117 Shared03.fact438 («conditional_rule.sum-t0» (X := (sp61)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1666 : TopologyByExample.TDSpace (sp42) :=
  propLogic72 _ _ _ Shared02.fact116 Shared02.fact225 («conditional_rule.sum-t-d» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1667 : ¬(T1Space (sp42)) :=
  propLogic62 _ _ _ Shared02.fact118 («conditional_rule.sum-t1» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1668 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic62 _ _ _ Shared02.fact98 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1669 : ¬(T2Space (sp42)) :=
  propLogic62 _ _ _ Shared02.fact120 («conditional_rule.sum-t2» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1670 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact941 («conditional_rule.sum-d-space» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1671 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact962 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1672 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact963 («conditional_rule.sum-sober» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1673 : AlexandrovDiscrete (sp42) :=
  propLogic72 _ _ _ fact652 Shared03.fact934 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1674 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic72 _ _ _ Shared02.fact103 Shared03.fact954 («conditional_rule.sum-scott» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1675 : TopologyByExample.BSpace (sp42) :=
  propLogic72 _ _ _ Shared02.fact60 Shared02.fact206 («conditional_rule.sum-b-space» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1676 : TopologyByExample.CSpace (sp42) :=
  propLogic72 _ _ _ Shared02.fact70 Shared02.fact208 («conditional_rule.sum-c-space» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1677 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic72 _ _ _ Shared02.fact83 Shared03.fact936 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1678 : CompactSpace (sp42) :=
  propLogic72 _ _ _ Shared02.fact74 Shared03.fact982 («conditional_rule.sum-compact» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1679 : LocallyCompactSpace (sp42) :=
  propLogic72 _ _ _ Shared02.fact99 Shared03.fact935 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1680 : PrespectralSpace (sp42) :=
  propLogic72 _ _ _ Shared02.fact78 Shared03.fact930 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1681 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic72 _ _ _ Shared02.fact71 Shared02.fact210 («conditional_rule.sum-coherent» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1682 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic62 _ _ _ Shared02.fact87 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1683 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic62 _ _ _ Shared02.fact131 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1684 : ¬(Finite (sp42)) :=
  propLogic62 _ _ _ Shared02.fact88 («conditional_rule.sum-finite» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1685 : ¬(Countable (sp42)) :=
  propLogic62 _ _ _ Shared02.fact85 («conditional_rule.sum-countable» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1686 : FirstCountableTopology (sp42) :=
  propLogic72 _ _ _ Shared02.fact93 Shared03.fact945 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1687 : ¬(SecondCountableTopology (sp42)) :=
  propLogic62 _ _ _ Shared02.fact105 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1688 : BaireSpace (sp42) :=
  propLogic72 _ _ _ Shared02.fact67 Shared03.fact921 («conditional_rule.sum-baire» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1689 : T0Space (sp42) :=
  propLogic72 _ _ _ Shared02.fact117 Shared03.fact961 («conditional_rule.sum-t0» (X := (sp61)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1690 : TopologyByExample.DSpace Bool :=
  propLogic1 _ _ Shared01.fact8 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Bool)))
private theorem fact1691 : TopologyByExample.CoherentSpace Bool :=
  propLogic1 _ _ Shared02.fact76 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Bool)))
private theorem fact1692 : Countable Bool :=
  propLogic1 _ _ Shared02.fact57 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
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
-- 10001100000000010000000: sum(plane, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32817 : Nat).testBit i.val) :=
  Core.mk_realises 32817 (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32817 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact79, realises65⟩
-- 11101100000000010000000: sum(plane, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32823 : Nat).testBit i.val) :=
  Core.mk_realises 32823 (dec_true fact80) (dec_true fact81) (dec_true fact82) (dec_false fact83) (dec_true fact84) (dec_true fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_true fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32823 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact103, realises67⟩
-- 11001110000000010000000: sum(erdos-space, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (32883 : Nat).testBit i.val) :=
  Core.mk_realises 32883 (dec_true fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_true fact108) (dec_true fact109) (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_true fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32883 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact127, realises70⟩
-- 10001100000010010000000: open-extension(sum(plane, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact128, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36913 : Nat).testBit i.val) :=
  Core.mk_realises 36913 (dec_true fact128) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_true fact135) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_true fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact154, realises82⟩
-- 11001110000010010000000: sum(opc-arens-fort, one-point-compactification(erdos-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) := ⟨fact157, fact158, fact159, fact161, fact163, fact165, fact167, fact174, fact176, fact180, fact181, fact183, fact185, fact186, fact188, fact190, fact192, fact194, fact196, fact198, fact202, fact204, fact206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) = (fun i ↦ (36979 : Nat).testBit i.val) :=
  Core.mk_realises 36979 (dec_true fact157) (dec_true fact158) (dec_false fact159) (dec_false fact161) (dec_true fact163) (dec_true fact165) (dec_true fact167) (dec_false fact174) (dec_false fact176) (dec_false fact180) (dec_false fact181) (dec_false fact183) (dec_true fact185) (dec_false fact186) (dec_false fact188) (dec_true fact190) (dec_false fact192) (dec_false fact194) (dec_false fact196) (dec_false fact198) (dec_false fact202) (dec_false fact204) (dec_false fact206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36979 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))), inferInstance, fact208, realises85⟩
-- 11101110000010010000000: one-point-compactification(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (TopologyByExample.TDSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (T1Space (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.KCSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(T2Space (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(FirstCountableTopology (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(SecondCountableTopology (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(BaireSpace (OnePoint (TopologyByExample.ErdosSpace)))) := ⟨fact156, fact155, fact199, fact160, fact162, fact164, fact166, fact173, fact175, fact179, fact178, fact182, fact184, fact177, fact187, fact189, fact191, fact193, fact195, fact197, fact201, fact203, fact205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow (OnePoint (TopologyByExample.ErdosSpace)) = (fun i ↦ (36983 : Nat).testBit i.val) :=
  Core.mk_realises 36983 (dec_true fact156) (dec_true fact155) (dec_true fact199) (dec_false fact160) (dec_true fact162) (dec_true fact164) (dec_true fact166) (dec_false fact173) (dec_false fact175) (dec_false fact179) (dec_false fact178) (dec_false fact182) (dec_true fact184) (dec_false fact177) (dec_false fact187) (dec_true fact189) (dec_false fact191) (dec_false fact193) (dec_false fact195) (dec_false fact197) (dec_false fact201) (dec_false fact203) (dec_false fact205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36983 : Nat).testBit i.val) :=
  ⟨(OnePoint (TopologyByExample.ErdosSpace)), inferInstance, fact207, realises86⟩
-- 00000000000111110000000: sum(either-or, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (63488 : Nat).testBit i.val) :=
  Core.mk_realises 63488 (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_true fact221) (dec_true fact222) (dec_true fact223) (dec_true fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63488 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact232, realises114⟩
-- 00001000000111110000000: sum(either-or, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (63504 : Nat).testBit i.val) :=
  Core.mk_realises 63504 (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_true fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_true fact245) (dec_true fact246) (dec_true fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact256, realises116⟩
-- 10001000000111110000000: sum(either-or, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (63505 : Nat).testBit i.val) :=
  Core.mk_realises 63505 (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_true fact269) (dec_true fact270) (dec_true fact271) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63505 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact280, realises117⟩
-- 11111110000000010100000: finite-support-ordinal-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T1Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T2Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) := ⟨fact283, fact282, fact284, fact281, fact285, fact286, fact287, fact290, fact291, fact293, fact292, fact298, fact299, fact297, fact300, fact301, fact302, fact303, fact304, fact307, fact310, fact311, fact296⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow (TopologyByExample.FiniteSupportOrdinalPower.Space) = (fun i ↦ (163967 : Nat).testBit i.val) :=
  Core.mk_realises 163967 (dec_true fact283) (dec_true fact282) (dec_true fact284) (dec_true fact281) (dec_true fact285) (dec_true fact286) (dec_true fact287) (dec_false fact290) (dec_false fact291) (dec_false fact293) (dec_false fact292) (dec_false fact298) (dec_false fact299) (dec_false fact297) (dec_false fact300) (dec_true fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact307) (dec_false fact310) (dec_false fact311) (dec_false fact296)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (163967 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FiniteSupportOrdinalPower.Space), inferInstance, fact312, realises130⟩
-- 00001100000000010001000: sum(nat-top-scott, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557104 : Nat).testBit i.val) :=
  Core.mk_realises 557104 (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557104 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact336, realises171⟩
-- 11101100000000010001000: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨Shared02.fact952, Shared02.fact920, Shared02.fact934, Shared00.fact173, Shared02.fact940, Shared02.fact935, Shared02.fact957, Shared02.fact923, Shared02.fact953, Shared02.fact927, Shared02.fact926, Shared02.fact936, Shared02.fact942, Shared02.fact925, Shared02.fact931, Shared01.fact272, Shared02.fact950, Shared00.fact175, Shared02.fact943, Shared02.fact938, Shared02.fact947, Shared02.fact955, Shared01.fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (557111 : Nat).testBit i.val) :=
  Core.mk_realises 557111 (dec_true Shared02.fact952) (dec_true Shared02.fact920) (dec_true Shared02.fact934) (dec_false Shared00.fact173) (dec_true Shared02.fact940) (dec_true Shared02.fact935) (dec_false Shared02.fact957) (dec_false Shared02.fact923) (dec_false Shared02.fact953) (dec_false Shared02.fact927) (dec_false Shared02.fact926) (dec_false Shared02.fact936) (dec_false Shared02.fact942) (dec_false Shared02.fact925) (dec_false Shared02.fact931) (dec_true Shared01.fact272) (dec_false Shared02.fact950) (dec_false Shared00.fact175) (dec_false Shared02.fact943) (dec_true Shared02.fact938) (dec_false Shared02.fact947) (dec_false Shared02.fact955) (dec_false Shared01.fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, Shared02.fact960, realises174⟩
-- 00001100000010010001000: open-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact337, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (561200 : Nat).testBit i.val) :=
  Core.mk_realises 561200 (dec_false fact337) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_true fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact362, realises187⟩
-- 10001100000010010001000: open-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared01.fact319, Shared01.fact296, Shared01.fact298, Shared01.fact322, Shared01.fact287, Shared01.fact323, Shared01.fact318, Shared01.fact253, Shared01.fact314, Shared01.fact257, Shared01.fact269, Shared01.fact284, Shared01.fact274, Shared01.fact299, Shared01.fact276, Shared01.fact273, Shared01.fact306, Shared01.fact324, Shared01.fact289, Shared01.fact285, Shared01.fact293, Shared01.fact316, Shared01.fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (561201 : Nat).testBit i.val) :=
  Core.mk_realises 561201 (dec_true Shared01.fact319) (dec_false Shared01.fact296) (dec_false Shared01.fact298) (dec_false Shared01.fact322) (dec_true Shared01.fact287) (dec_true Shared01.fact323) (dec_false Shared01.fact318) (dec_false Shared01.fact253) (dec_false Shared01.fact314) (dec_false Shared01.fact257) (dec_false Shared01.fact269) (dec_false Shared01.fact284) (dec_true Shared01.fact274) (dec_false Shared01.fact299) (dec_false Shared01.fact276) (dec_true Shared01.fact273) (dec_false Shared01.fact306) (dec_false Shared01.fact324) (dec_false Shared01.fact289) (dec_true Shared01.fact285) (dec_false Shared01.fact293) (dec_false Shared01.fact316) (dec_false Shared01.fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared01.fact321, realises188⟩
-- 00001000000101000000100: sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness229 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact363, fact364, fact365, fact366, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact376, fact380, fact382, fact384, fact386, fact388, fact389, fact390, fact392, fact394, fact396, fact397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises229 : Core.studyRow (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  Core.mk_realises 1058832 (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_true fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_true fact376) (dec_false fact380) (dec_true fact382) (dec_false fact384) (dec_false fact386) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact392) (dec_true fact394) (dec_false fact396) (dec_false fact397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact399, realises229⟩
-- 00000000101101000000100: sum(real-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness234 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨Shared03.fact1073, fact400, fact401, fact402, Shared03.fact1059, Shared03.fact1075, Shared03.fact1071, Shared03.fact1044, Shared03.fact1067, Shared03.fact1047, Shared03.fact1051, Shared03.fact1056, fact403, Shared03.fact1064, Shared03.fact1053, Shared03.fact1052, Shared03.fact1065, fact404, Shared03.fact1061, Shared03.fact1057, Shared03.fact1063, Shared03.fact1068, Shared03.fact1049⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises234 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  Core.mk_realises 1060096 (dec_false Shared03.fact1073) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false Shared03.fact1059) (dec_false Shared03.fact1075) (dec_false Shared03.fact1071) (dec_false Shared03.fact1044) (dec_true Shared03.fact1067) (dec_false Shared03.fact1047) (dec_true Shared03.fact1051) (dec_true Shared03.fact1056) (dec_false fact403) (dec_true Shared03.fact1064) (dec_false Shared03.fact1053) (dec_false Shared03.fact1052) (dec_false Shared03.fact1065) (dec_false fact404) (dec_false Shared03.fact1061) (dec_false Shared03.fact1057) (dec_true Shared03.fact1063) (dec_false Shared03.fact1068) (dec_false Shared03.fact1049)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow234 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, Shared03.fact1074, realises234⟩
-- 10000000000111000000100: sum(either-or, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  Core.mk_realises 1062913 (dec_true fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact416) (dec_true fact417) (dec_true fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact428, realises236⟩
-- 10000000000111100000100: sum(either-or, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness254 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises254 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  Core.mk_realises 1079297 (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_true fact440) (dec_true fact441) (dec_true fact442) (dec_true fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_true fact449) (dec_false fact450) (dec_false fact451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow254 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact452, realises254⟩
-- 00001000000111100000100: sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness255 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact453, fact454, fact455, fact456, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact466, fact468, fact470, fact472, fact477, fact479, fact480, fact481, fact483, fact485, fact487, fact488⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises255 : Core.studyRow (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  Core.mk_realises 1079312 (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_true fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_true fact466) (dec_true fact468) (dec_true fact470) (dec_true fact472) (dec_false fact477) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact483) (dec_true fact485) (dec_false fact487) (dec_false fact488)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow255 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact490, realises255⟩
-- 10001000000111100000100: sum(either-or, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness256 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises256 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  Core.mk_realises 1079313 (dec_true fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_true fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_true fact502) (dec_true fact503) (dec_true fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_true fact511) (dec_false fact512) (dec_false fact513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow256 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact514, realises256⟩
-- 11001000000111100000100: sum(double-arrow, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness257 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact519, fact520, fact521, fact522, fact524, fact525, fact526, fact532, fact534, fact537, fact538, fact545, fact546, fact547, fact551, fact552, fact557, fact558, fact560, fact561, fact562, fact563, fact564⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises257 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  Core.mk_realises 1079315 (dec_true fact519) (dec_true fact520) (dec_false fact521) (dec_false fact522) (dec_true fact524) (dec_false fact525) (dec_false fact526) (dec_false fact532) (dec_false fact534) (dec_false fact537) (dec_false fact538) (dec_true fact545) (dec_true fact546) (dec_true fact547) (dec_true fact551) (dec_false fact552) (dec_false fact557) (dec_false fact558) (dec_false fact560) (dec_false fact561) (dec_true fact562) (dec_false fact563) (dec_false fact564)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact566, realises257⟩
-- 00000000100111100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness258 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact576, fact581, fact583, fact585, fact588, fact591, fact594, fact597, fact601, fact604, fact605, fact606, fact609, fact612, fact615, fact616⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises258 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  Core.mk_realises 1079552 (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact576) (dec_true fact581) (dec_false fact583) (dec_false fact585) (dec_true fact588) (dec_true fact591) (dec_true fact594) (dec_true fact597) (dec_false fact601) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact609) (dec_true fact612) (dec_false fact615) (dec_false fact616)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact619, realises258⟩
-- 00000000111111100000100: sum(either-or, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  Core.mk_realises 1081088 (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_true fact628) (dec_true fact629) (dec_true fact630) (dec_true fact631) (dec_true fact632) (dec_true fact633) (dec_true fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_true fact640) (dec_false fact641) (dec_false fact642)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact643, realises261⟩
-- 10000001111111100000100: sum(nat-upper-alexandrov, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness262 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact654, fact655, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises262 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  Core.mk_realises 1081217 (dec_true fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_true fact654) (dec_true fact655) (dec_true fact657) (dec_true fact658) (dec_true fact659) (dec_true fact660) (dec_true fact661) (dec_true fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_true fact668) (dec_false fact669) (dec_false fact670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact671, realises262⟩
-- 00000000100101010000100: sum(either-or, sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness284 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises284 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  Core.mk_realises 1091840 (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_true fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_false fact684) (dec_true fact685) (dec_false fact686) (dec_true fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_true fact692) (dec_false fact693) (dec_false fact694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow284 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact695, realises284⟩
-- 00000000101101010000100: sum(either-or, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness286 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises286 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  Core.mk_realises 1092864 (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_true fact704) (dec_false fact705) (dec_true fact706) (dec_true fact707) (dec_false fact708) (dec_true fact709) (dec_false fact710) (dec_true fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_true fact716) (dec_false fact717) (dec_false fact718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow286 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact719, realises286⟩
-- 00000000100111010000100: open-extension(sum(either-or, sum(real-scott, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness292 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact720, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises292 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  Core.mk_realises 1095936 (dec_false fact720) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731) (dec_true fact732) (dec_true fact733) (dec_true fact734) (dec_false fact735) (dec_true fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_true fact741) (dec_false fact742) (dec_false fact743)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow292 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, fact744, realises292⟩
-- 00000000101111010000100: open-extension(sum(either-or, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness294 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact745, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises294 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  Core.mk_realises 1096960 (dec_false fact745) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_true fact754) (dec_false fact755) (dec_true fact756) (dec_true fact757) (dec_true fact758) (dec_true fact759) (dec_false fact760) (dec_true fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_false fact767) (dec_false fact768)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow294 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact769, realises294⟩
-- 00001000000111110000100: sum(either-or, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness307 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises307 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  Core.mk_realises 1112080 (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_true fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781) (dec_true fact782) (dec_true fact783) (dec_true fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow307 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact793, realises307⟩
-- 10001000000111110000100: sum(either-or, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness308 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises308 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  Core.mk_realises 1112081 (dec_true fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805) (dec_true fact806) (dec_true fact807) (dec_true fact808) (dec_true fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_true fact814) (dec_false fact815) (dec_false fact816)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow308 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact817, realises308⟩
-- 11001000000111110000100: sum(double-arrow, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness309 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) := ⟨fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises309 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  Core.mk_realises 1112083 (dec_true fact818) (dec_true fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_true fact829) (dec_true fact830) (dec_true fact831) (dec_true fact832) (dec_true fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_true fact840) (dec_false fact841) (dec_false fact842)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow309 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)), inferInstance, fact843, realises309⟩
-- 00000000100111110000100: sum(either-or, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness310 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises310 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  Core.mk_realises 1112320 (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_true fact852) (dec_false fact853) (dec_false fact854) (dec_true fact855) (dec_true fact856) (dec_true fact857) (dec_true fact858) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864) (dec_false fact865) (dec_false fact866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow310 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact867, realises310⟩
-- 10000001011111110000100: sum(either-or, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness312 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises312 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  Core.mk_realises 1113729 (dec_true fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_true fact875) (dec_false fact876) (dec_true fact877) (dec_true fact878) (dec_true fact879) (dec_true fact880) (dec_true fact881) (dec_true fact882) (dec_true fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact888) (dec_false fact889) (dec_false fact890)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow312 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact891, realises312⟩
-- 00000000111111110000100: sum(either-or, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness313 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises313 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  Core.mk_realises 1113856 (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_true fact900) (dec_true fact901) (dec_true fact902) (dec_true fact903) (dec_true fact904) (dec_true fact905) (dec_true fact906) (dec_true fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_true fact912) (dec_false fact913) (dec_false fact914)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow313 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact915, realises313⟩
-- 10000001111111110000100: sum(either-or, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness314 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises314 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  Core.mk_realises 1113985 (dec_true fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_true fact923) (dec_true fact924) (dec_true fact925) (dec_true fact926) (dec_true fact927) (dec_true fact928) (dec_true fact929) (dec_true fact930) (dec_true fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_true fact936) (dec_false fact937) (dec_false fact938)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow314 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact939, realises314⟩
-- 10001110000000000000110: product(erdos-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness329 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact940, fact942, fact943, fact944, fact945, fact947, fact946, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises329 : Core.studyRow ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  Core.mk_realises 3145841 (dec_true fact940) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_true fact945) (dec_true fact947) (dec_true fact946) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_true fact961) (dec_true fact962) (dec_false fact963)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow329 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact964, realises329⟩
-- 11111110000000010000110: erdos-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness378 : (TopologyByExample.TDSpace TopologyByExample.ErdosSpace) ∧ (T1Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ErdosSpace) ∧ (T2Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ErdosSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(CompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ErdosSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace)) ∧ (¬(Finite TopologyByExample.ErdosSpace)) ∧ (¬(Countable TopologyByExample.ErdosSpace)) ∧ (FirstCountableTopology TopologyByExample.ErdosSpace) ∧ (SecondCountableTopology TopologyByExample.ErdosSpace) ∧ (¬(BaireSpace TopologyByExample.ErdosSpace)) := ⟨Shared00.fact124, Shared00.fact99, Shared00.fact103, Shared00.fact98, Shared00.fact120, Shared00.fact127, Shared00.fact117, Shared00.fact102, Shared00.fact125, Shared00.fact105, Shared00.fact114, Shared00.fact118, Shared00.fact116, Shared00.fact113, Shared00.fact104, Shared00.fact115, Shared00.fact123, Shared00.fact100, Shared00.fact121, Shared00.fact119, Shared00.fact122, Shared00.fact109, Shared00.fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises378 : Core.studyRow (TopologyByExample.ErdosSpace) = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  Core.mk_realises 3178623 (dec_true Shared00.fact124) (dec_true Shared00.fact99) (dec_true Shared00.fact103) (dec_true Shared00.fact98) (dec_true Shared00.fact120) (dec_true Shared00.fact127) (dec_true Shared00.fact117) (dec_false Shared00.fact102) (dec_false Shared00.fact125) (dec_false Shared00.fact105) (dec_false Shared00.fact114) (dec_false Shared00.fact118) (dec_false Shared00.fact116) (dec_false Shared00.fact113) (dec_false Shared00.fact104) (dec_true Shared00.fact115) (dec_false Shared00.fact123) (dec_false Shared00.fact100) (dec_false Shared00.fact121) (dec_false Shared00.fact119) (dec_true Shared00.fact122) (dec_true Shared00.fact109) (dec_false Shared00.fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow378 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosSpace), inferInstance, Shared00.fact126, realises378⟩
-- 10001110000010010000110: open-extension(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness385 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) := ⟨fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises385 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)) = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  Core.mk_realises 3182705 (dec_true fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_true fact969) (dec_true fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_true fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_true fact985) (dec_true fact986) (dec_false fact987)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow385 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)), inferInstance, fact988, realises385⟩
-- 10000000000111100000001: sum(fort-two-to-c, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness566 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1012⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises566 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  Core.mk_realises 4225025 (dec_true fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_true fact1000) (dec_true fact1001) (dec_true fact1002) (dec_true fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_true fact1012)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow566 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1013, realises566⟩
-- 11001110000111100000001: product(fort-two-to-c, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness572 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1014, fact1015, fact1017, fact1018, fact1020, fact1023, fact1022, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises572 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  Core.mk_realises 4225139 (dec_true fact1014) (dec_true fact1015) (dec_false fact1017) (dec_false fact1018) (dec_true fact1020) (dec_true fact1023) (dec_true fact1022) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028) (dec_true fact1029) (dec_true fact1030) (dec_true fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow572 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1040, realises572⟩
-- 00000000000111110000001: sum(either-or, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness647 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises647 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  Core.mk_realises 4257792 (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_true fact1052) (dec_true fact1053) (dec_true fact1054) (dec_true fact1055) (dec_true fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow647 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1064, realises647⟩
-- 00001110000111110000001: sum(either-or, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness652 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises652 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  Core.mk_realises 4257904 (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_true fact1069) (dec_true fact1070) (dec_true fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_true fact1076) (dec_true fact1077) (dec_true fact1078) (dec_true fact1079) (dec_true fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow652 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1088, realises652⟩
-- 11111110000111110100001: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness672 : (TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (LocallyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (PrespectralSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (BaireSpace TopologyByExample.FortTwoToC.Space) := ⟨fact4, fact3, fact39, fact2, fact1019, fact1089, fact1021, fact17, fact19, fact22, fact21, fact28, fact12, fact27, fact36, fact1090, fact40, fact35, fact15, fact48, fact50, fact14, fact1011⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises672 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  Core.mk_realises 4388991 (dec_true fact4) (dec_true fact3) (dec_true fact39) (dec_true fact2) (dec_true fact1019) (dec_true fact1089) (dec_true fact1021) (dec_false fact17) (dec_false fact19) (dec_false fact22) (dec_false fact21) (dec_true fact28) (dec_true fact12) (dec_true fact27) (dec_true fact36) (dec_true fact1090) (dec_false fact40) (dec_true fact35) (dec_false fact15) (dec_false fact48) (dec_false fact50) (dec_false fact14) (dec_true fact1011)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow672 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact54, realises672⟩
-- 10001100000010000001001: closed-extension(open-extension(sum(poset-two-zeros, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness689 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1091, fact1100, fact1102, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1101, fact1120, fact1123, fact1124, fact1092, fact1098, fact1125, fact1126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises689 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  Core.mk_realises 4722737 (dec_true fact1091) (dec_false fact1100) (dec_false fact1102) (dec_false fact1108) (dec_true fact1109) (dec_true fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_true fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1101) (dec_false fact1120) (dec_false fact1123) (dec_false fact1124) (dec_true fact1092) (dec_false fact1098) (dec_false fact1125) (dec_true fact1126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow689 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1127, realises689⟩
-- 00001100000000010001001: closed-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness707 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises707 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  Core.mk_realises 4751408 (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_true fact1132) (dec_true fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_true fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_true fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow707 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1151, realises707⟩
-- 10001100000000010001001: closed-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness708 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact1152, fact1158, fact1160, fact1162, fact1163, fact1164, fact1161, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1177, fact1156, fact1178, fact1179, fact1175, fact1180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises708 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  Core.mk_realises 4751409 (dec_true fact1152) (dec_false fact1158) (dec_false fact1160) (dec_false fact1162) (dec_true fact1163) (dec_true fact1164) (dec_false fact1161) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_true fact1173) (dec_false fact1174) (dec_false fact1177) (dec_false fact1156) (dec_true fact1178) (dec_false fact1179) (dec_false fact1175) (dec_true fact1180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow708 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact1181, realises708⟩
-- 00001100000010010001001: closed-extension(open-extension(sum(nat-top-scott, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness720 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1182, fact1183, fact1185, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1209, fact1210, fact1211, fact1207, fact1212, fact1213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises720 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  Core.mk_realises 4755504 (dec_false fact1182) (dec_false fact1183) (dec_false fact1185) (dec_false fact1189) (dec_true fact1190) (dec_true fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_true fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_false fact1207) (dec_false fact1212) (dec_true fact1213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow720 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1214, realises720⟩
-- 10001100000010010001001: closed-extension(open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness721 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1215, fact1224, fact1226, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1248, fact1249, fact1216, fact1222, fact1250, fact1251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises721 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  Core.mk_realises 4755505 (dec_true fact1215) (dec_false fact1224) (dec_false fact1226) (dec_false fact1232) (dec_true fact1233) (dec_true fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_true fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_false fact1248) (dec_false fact1249) (dec_true fact1216) (dec_false fact1222) (dec_false fact1250) (dec_true fact1251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow721 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1252, realises721⟩
-- 00001000000101000000101: closed-extension(sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness758 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1253, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises758 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  Core.mk_realises 5253136 (dec_false fact1253) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_false fact1267) (dec_true fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_true fact1275) (dec_false fact1276) (dec_true fact1277)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow758 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1278, realises758⟩
-- 11001110000101000000101: product(telophase, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness762 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) := ⟨fact1279, fact1280, fact1281, fact1282, fact367, fact1284, fact1283, fact1285, fact1286, fact1287, fact1288, fact375, fact379, fact381, fact383, fact385, fact387, fact1289, fact1290, fact391, fact393, fact395, fact1291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises762 : Core.studyRow ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  Core.mk_realises 5253235 (dec_true fact1279) (dec_true fact1280) (dec_false fact1281) (dec_false fact1282) (dec_true fact367) (dec_true fact1284) (dec_true fact1283) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact375) (dec_false fact379) (dec_true fact381) (dec_false fact383) (dec_false fact385) (dec_false fact387) (dec_false fact1289) (dec_false fact1290) (dec_false fact391) (dec_true fact393) (dec_false fact395) (dec_true fact1291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow762 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)), inferInstance, fact398, realises762⟩
-- 00001110000111000000101: sum(either-or, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness772 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises772 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  Core.mk_realises 5257328 (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1296) (dec_true fact1297) (dec_true fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_true fact1303) (dec_true fact1304) (dec_true fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_true fact1312) (dec_false fact1313) (dec_true fact1314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow772 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1315, realises772⟩
-- 00001000000111100000101: closed-extension(sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness797 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1316, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises797 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  Core.mk_realises 5273616 (dec_false fact1316) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_true fact1330) (dec_true fact1331) (dec_true fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_true fact1338) (dec_false fact1339) (dec_true fact1340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow797 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1341, realises797⟩
-- 10001000000111100000101: closed-extension(sum(either-or, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness798 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1342, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises798 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  Core.mk_realises 5273617 (dec_true fact1342) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_true fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_true fact1354) (dec_true fact1355) (dec_true fact1356) (dec_true fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_true fact1363) (dec_false fact1364) (dec_true fact1365)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow798 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1366, realises798⟩
-- 00001110000111100000101: sum(either-or, product(cantor-two-origins, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness799 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises799 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  Core.mk_realises 5273712 (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_true fact1371) (dec_true fact1372) (dec_true fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_true fact1378) (dec_true fact1379) (dec_true fact1380) (dec_true fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_true fact1387) (dec_false fact1388) (dec_true fact1389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow799 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1390, realises799⟩
-- 10001110000111100000101: product(either-or, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness800 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1391, fact1392, fact1393, fact1394, fact457, fact1396, fact1395, fact1397, fact1398, fact1399, fact1400, fact465, fact467, fact469, fact471, fact476, fact478, fact1401, fact1402, fact482, fact484, fact486, fact1403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises800 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  Core.mk_realises 5273713 (dec_true fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_true fact457) (dec_true fact1396) (dec_true fact1395) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_true fact465) (dec_true fact467) (dec_true fact469) (dec_true fact471) (dec_false fact476) (dec_false fact478) (dec_false fact1401) (dec_false fact1402) (dec_false fact482) (dec_true fact484) (dec_false fact486) (dec_true fact1403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow800 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact489, realises800⟩
-- 11001110000111100000101: sum(double-arrow, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness801 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1404, fact1405, fact1406, fact1407, fact1408, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises801 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  Core.mk_realises 5273715 (dec_true fact1404) (dec_true fact1405) (dec_false fact1406) (dec_false fact1407) (dec_true fact1408) (dec_true fact1410) (dec_true fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_true fact1417) (dec_true fact1418) (dec_true fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_true fact1425) (dec_false fact1426) (dec_true fact1429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow801 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1430, realises801⟩
-- 00001110100111100000101: sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness803 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact567, fact1432, fact1434, fact1436, fact1437, fact1440, fact1441, fact575, fact580, fact582, fact584, fact587, fact590, fact593, fact596, fact600, fact603, fact1443, fact1445, fact608, fact611, fact614, fact1447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises803 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  Core.mk_realises 5273968 (dec_false fact567) (dec_false fact1432) (dec_false fact1434) (dec_false fact1436) (dec_true fact1437) (dec_true fact1440) (dec_true fact1441) (dec_false fact575) (dec_true fact580) (dec_false fact582) (dec_false fact584) (dec_true fact587) (dec_true fact590) (dec_true fact593) (dec_true fact596) (dec_false fact600) (dec_false fact603) (dec_false fact1443) (dec_false fact1445) (dec_false fact608) (dec_true fact611) (dec_false fact614) (dec_true fact1447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow803 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact618, realises803⟩
-- 00001110111111100000101: sum(either-or, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness807 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises807 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  Core.mk_realises 5275504 (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452) (dec_true fact1453) (dec_true fact1454) (dec_false fact1455) (dec_true fact1456) (dec_true fact1457) (dec_true fact1458) (dec_true fact1459) (dec_true fact1460) (dec_true fact1461) (dec_true fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_true fact1468) (dec_false fact1469) (dec_true fact1470)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow807 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1471, realises807⟩
-- 10001111111111100000101: product(either-or, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness809 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact644, fact1431, fact1433, fact1435, fact578, fact1439, fact1438, fact653, fact579, fact656, fact577, fact586, fact589, fact592, fact595, fact599, fact602, fact1442, fact1444, fact607, fact610, fact613, fact1446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises809 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  Core.mk_realises 5275633 (dec_true fact644) (dec_false fact1431) (dec_false fact1433) (dec_false fact1435) (dec_true fact578) (dec_true fact1439) (dec_true fact1438) (dec_true fact653) (dec_true fact579) (dec_true fact656) (dec_true fact577) (dec_true fact586) (dec_true fact589) (dec_true fact592) (dec_true fact595) (dec_false fact599) (dec_false fact602) (dec_false fact1442) (dec_false fact1444) (dec_false fact607) (dec_true fact610) (dec_false fact613) (dec_true fact1446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow809 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact617, realises809⟩
-- 00000000000111110000101: sum(either-or, product(closed-ray-omega-one, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness863 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises863 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  Core.mk_realises 5306368 (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_true fact1483) (dec_true fact1484) (dec_true fact1485) (dec_true fact1486) (dec_true fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_true fact1492) (dec_false fact1493) (dec_true fact1494)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow863 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1495, realises863⟩
-- 00001000000111110000101: closed-extension(sum(either-or, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness865 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1496, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises865 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  Core.mk_realises 5306384 (dec_false fact1496) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_true fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_true fact1508) (dec_true fact1509) (dec_true fact1510) (dec_true fact1511) (dec_true fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_true fact1517) (dec_false fact1518) (dec_true fact1519)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow865 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1520, realises865⟩
-- 10001000000111110000101: closed-extension(sum(either-or, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness866 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1521, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises866 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  Core.mk_realises 5306385 (dec_true fact1521) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_true fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_true fact1533) (dec_true fact1534) (dec_true fact1535) (dec_true fact1536) (dec_true fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_true fact1542) (dec_false fact1543) (dec_true fact1544)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow866 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1545, realises866⟩
-- 00000000100111110000101: sum(either-or, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness869 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises869 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  Core.mk_realises 5306624 (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_true fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_true fact1558) (dec_true fact1559) (dec_true fact1560) (dec_true fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_true fact1566) (dec_false fact1567) (dec_true fact1568)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow869 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1569, realises869⟩
-- 00001110100111110000101: sum(either-or, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness870 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises870 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  Core.mk_realises 5306736 (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_true fact1575) (dec_true fact1576) (dec_false fact1577) (dec_true fact1578) (dec_false fact1579) (dec_false fact1580) (dec_true fact1581) (dec_true fact1582) (dec_true fact1583) (dec_true fact1584) (dec_true fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_true fact1590) (dec_false fact1591) (dec_true fact1592)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow870 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1593, realises870⟩
-- 00000000011111110000101: sum(either-or, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness871 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises871 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  Core.mk_realises 5307904 (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_true fact1603) (dec_true fact1604) (dec_true fact1605) (dec_true fact1606) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_true fact1614) (dec_false fact1615) (dec_true fact1616)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow871 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1617, realises871⟩
-- 10000001011111110000101: sum(either-or, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness872 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises872 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  Core.mk_realises 5308033 (dec_true fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_true fact1625) (dec_false fact1626) (dec_true fact1627) (dec_true fact1628) (dec_true fact1629) (dec_true fact1630) (dec_true fact1631) (dec_true fact1632) (dec_true fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_true fact1638) (dec_false fact1639) (dec_true fact1640)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow872 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1641, realises872⟩
-- 00001110111111110000101: sum(either-or, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness874 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises874 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  Core.mk_realises 5308272 (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_true fact1646) (dec_true fact1647) (dec_true fact1648) (dec_false fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652) (dec_true fact1653) (dec_true fact1654) (dec_true fact1655) (dec_true fact1656) (dec_true fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_true fact1662) (dec_false fact1663) (dec_true fact1664)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow874 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1665, realises874⟩
-- 10000001111111110000101: sum(either-or, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness875 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises875 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  Core.mk_realises 5308289 (dec_true fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_true fact1673) (dec_true fact1674) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677) (dec_true fact1678) (dec_true fact1679) (dec_true fact1680) (dec_true fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_true fact1686) (dec_false fact1687) (dec_true fact1688)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow875 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1689, realises875⟩
-- 10001111111111110000101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness876 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared02.fact116, Shared02.fact118, Shared02.fact98, Shared02.fact120, Shared02.fact86, Shared02.fact124, Shared02.fact110, fact652, Shared02.fact103, Shared02.fact60, Shared02.fact70, Shared02.fact83, Shared02.fact74, Shared02.fact99, Shared02.fact78, Shared02.fact71, Shared02.fact87, Shared02.fact131, Shared02.fact88, Shared02.fact85, Shared02.fact93, Shared02.fact105, Shared02.fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises876 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  Core.mk_realises 5308401 (dec_true Shared02.fact116) (dec_false Shared02.fact118) (dec_false Shared02.fact98) (dec_false Shared02.fact120) (dec_true Shared02.fact86) (dec_true Shared02.fact124) (dec_true Shared02.fact110) (dec_true fact652) (dec_true Shared02.fact103) (dec_true Shared02.fact60) (dec_true Shared02.fact70) (dec_true Shared02.fact83) (dec_true Shared02.fact74) (dec_true Shared02.fact99) (dec_true Shared02.fact78) (dec_true Shared02.fact71) (dec_false Shared02.fact87) (dec_false Shared02.fact131) (dec_false Shared02.fact88) (dec_false Shared02.fact85) (dec_true Shared02.fact93) (dec_false Shared02.fact105) (dec_true Shared02.fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow876 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, Shared02.fact117, realises876⟩
-- 11111110000111110100101: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness887 : (TopologyByExample.TDSpace TopologyByExample.DoubleArrow) ∧ (T1Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleArrow) ∧ (T2Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.DSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.SoberSpace TopologyByExample.DoubleArrow) ∧ (¬(AlexandrovDiscrete TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow) ∧ (CompactSpace TopologyByExample.DoubleArrow) ∧ (LocallyCompactSpace TopologyByExample.DoubleArrow) ∧ (PrespectralSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (¬(SecondCountableTopology TopologyByExample.DoubleArrow)) ∧ (BaireSpace TopologyByExample.DoubleArrow) := ⟨fact518, fact517, fact833, fact516, fact523, fact1409, fact553, fact531, fact533, fact536, fact535, fact544, fact540, fact543, fact550, fact834, fact556, fact549, fact559, fact555, fact554, fact528, fact1428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises887 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  Core.mk_realises 5437567 (dec_true fact518) (dec_true fact517) (dec_true fact833) (dec_true fact516) (dec_true fact523) (dec_true fact1409) (dec_true fact553) (dec_false fact531) (dec_false fact533) (dec_false fact536) (dec_false fact535) (dec_true fact544) (dec_true fact540) (dec_true fact543) (dec_true fact550) (dec_true fact834) (dec_false fact556) (dec_true fact549) (dec_false fact559) (dec_false fact555) (dec_true fact554) (dec_false fact528) (dec_true fact1428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow887 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, fact565, realises887⟩
-- 11111111111111111111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1116 : (TopologyByExample.TDSpace Bool) ∧ (T1Space Bool) ∧ (TopologyByExample.KCSpace Bool) ∧ (T2Space Bool) ∧ (TopologyByExample.DSpace Bool) ∧ (TopologyByExample.WellFilteredSpace Bool) ∧ (TopologyByExample.SoberSpace Bool) ∧ (AlexandrovDiscrete Bool) ∧ (TopologyByExample.ScottTopologySpace Bool) ∧ (TopologyByExample.BSpace Bool) ∧ (TopologyByExample.CSpace Bool) ∧ (TopologyByExample.CoreCompactSpace Bool) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (PrespectralSpace Bool) ∧ (TopologyByExample.CoherentSpace Bool) ∧ (TopologicalSpace.NoetherianSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (Finite Bool) ∧ (Countable Bool) ∧ (FirstCountableTopology Bool) ∧ (SecondCountableTopology Bool) ∧ (BaireSpace Bool) := ⟨Shared02.fact115, Shared01.fact8, Shared02.fact122, Shared02.fact108, fact1690, Shared02.fact123, Shared02.fact109, Shared02.fact58, Shared02.fact102, Shared02.fact59, Shared02.fact69, Shared02.fact82, Shared02.fact73, Shared02.fact81, Shared02.fact77, fact1691, Shared02.fact76, Shared01.fact22, Shared02.fact57, fact1692, Shared02.fact92, Shared02.fact91, Shared02.fact66⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1116 : Core.studyRow (Bool) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared02.fact115) (dec_true Shared01.fact8) (dec_true Shared02.fact122) (dec_true Shared02.fact108) (dec_true fact1690) (dec_true Shared02.fact123) (dec_true Shared02.fact109) (dec_true Shared02.fact58) (dec_true Shared02.fact102) (dec_true Shared02.fact59) (dec_true Shared02.fact69) (dec_true Shared02.fact82) (dec_true Shared02.fact73) (dec_true Shared02.fact81) (dec_true Shared02.fact77) (dec_true fact1691) (dec_true Shared02.fact76) (dec_true Shared01.fact22) (dec_true Shared02.fact57) (dec_true fact1692) (dec_true Shared02.fact92) (dec_true Shared02.fact91) (dec_true Shared02.fact66)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared02.fact114, realises1116⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
