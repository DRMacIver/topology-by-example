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
private noncomputable abbrev sp22 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp23 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp26 := (TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp27 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp29 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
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
private noncomputable abbrev sp42 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp43 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp44 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp45 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp46 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp47 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp48 := (TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp49 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp50 := TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp52 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp53 := (OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))
private noncomputable abbrev sp54 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp55 := (TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp56 := (TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp57 := (ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp58 := (TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp61 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev sp62 := (TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)
private noncomputable abbrev sp63 := (TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp64 := OnePoint (TopologyByExample.ErdosSpace)
private theorem fact0 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
private theorem fact1 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4 : TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5 : TopologyByExample.TDSpace (sp35) :=
  propLogic73 _ _ _ fact4 Shared02.fact367 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(T1Space (sp35)) :=
  propLogic74 _ _ _ Shared02.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic74 _ _ _ Shared02.fact359 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(T2Space (sp35)) :=
  propLogic74 _ _ _ Shared02.fact371 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic74 _ _ _ Shared02.fact354 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic74 _ _ _ Shared02.fact372 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic74 _ _ _ Shared02.fact365 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact13 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
private theorem fact14 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact15 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact16 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic25 _ _ _ fact12 fact15 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact17 : ¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space) :=
  propLogic14 _ _ _ fact3 fact16 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact18 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic75 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact20 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic75 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact22 : ¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact23 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic75 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic75 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact26 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic46 _ _ _ fact2 fact25 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact27 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic46 _ _ _ fact26 fact25 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact28 : TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact29 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic73 _ _ _ fact28 Shared02.fact351 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : CompactSpace (sp35) :=
  propLogic73 _ _ _ fact12 Shared02.fact349 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : LocallyCompactSpace (sp35) :=
  propLogic73 _ _ _ fact27 Shared02.fact360 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact33 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
private theorem fact35 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic109 _ _ _ _ fact33 fact2 fact34 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact36 : PrespectralSpace TopologyByExample.FortTwoToC.Space :=
  propLogic62 _ _ _ fact35 fact27 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact37 : PrespectralSpace (sp35) :=
  propLogic73 _ _ _ fact36 Shared02.fact350 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic74 _ _ _ Shared02.fact348 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic20 _ _ _ fact39 fact15 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic75 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic74 _ _ _ Shared02.fact373 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : ¬(Finite (sp35)) :=
  propLogic75 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact45 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact46 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic110 _ _ _ _ fact12 fact2 fact13 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
private theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic111 _ _ _ _ fact2 fact45 fact46 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact48 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact49 : ¬(Countable (sp35)) :=
  propLogic75 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic112 _ _ _ _ fact12 fact3 fact46 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact51 : ¬(FirstCountableTopology (sp35)) :=
  propLogic75 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(SecondCountableTopology (sp35)) :=
  propLogic75 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : ¬(BaireSpace (sp35)) :=
  propLogic74 _ _ _ Shared02.fact346 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact55 : T0Space (sp35) :=
  propLogic73 _ _ _ fact54 Shared02.fact368 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : TopologyByExample.TDSpace (sp57) :=
  propLogic76 _ _ _ Shared00.fact425 Shared01.fact350 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact57 : T1Space (sp57) :=
  propLogic76 _ _ _ Shared00.fact428 Shared01.fact287 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact58 : TopologyByExample.KCSpace (sp57) :=
  propLogic76 _ _ _ Shared00.fact408 Shared01.fact309 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact59 : ¬(T2Space (sp57)) :=
  propLogic64 _ _ _ Shared00.fact187 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact60 : TopologyByExample.DSpace (sp57) :=
  propLogic76 _ _ _ Shared00.fact416 Shared01.fact324 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact61 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic76 _ _ _ Shared00.fact429 Shared01.fact320 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact62 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic64 _ _ _ Shared01.fact355 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact63 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic64 _ _ _ Shared01.fact290 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic64 _ _ _ Shared01.fact351 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact65 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic64 _ _ _ Shared01.fact294 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact66 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic64 _ _ _ Shared01.fact293 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact67 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic64 _ _ _ Shared01.fact321 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact68 : ¬(CompactSpace (sp57)) :=
  propLogic64 _ _ _ Shared01.fact301 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact69 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic64 _ _ _ Shared01.fact292 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact70 : ¬(PrespectralSpace (sp57)) :=
  propLogic64 _ _ _ Shared01.fact313 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic76 _ _ _ Shared00.fact409 Shared01.fact310 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact72 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic64 _ _ _ Shared01.fact343 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic64 _ _ _ Shared00.fact189 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact74 : ¬(Finite (sp57)) :=
  propLogic64 _ _ _ Shared01.fact326 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact75 : ¬(Countable (sp57)) :=
  propLogic61 _ _ _ Shared00.fact414 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact76 : ¬(FirstCountableTopology (sp57)) :=
  propLogic64 _ _ _ Shared01.fact330 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact77 : ¬(SecondCountableTopology (sp57)) :=
  propLogic64 _ _ _ Shared01.fact353 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact78 : ¬(BaireSpace (sp57)) :=
  propLogic64 _ _ _ Shared01.fact305 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact79 : T0Space (sp57) :=
  propLogic76 _ _ _ Shared00.fact427 Shared01.fact358 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp61)))
private theorem fact80 : TopologyByExample.TDSpace (sp58) :=
  propLogic76 _ _ _ Shared02.fact27 Shared02.fact235 («conditional_rule.sum-t-d» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact81 : T1Space (sp58) :=
  propLogic76 _ _ _ Shared02.fact2 Shared02.fact225 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact82 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic64 _ _ _ Shared02.fact231 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact83 : ¬(T2Space (sp58)) :=
  propLogic64 _ _ _ Shared02.fact238 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact84 : TopologyByExample.DSpace (sp58) :=
  propLogic76 _ _ _ Shared02.fact23 Shared02.fact226 («conditional_rule.sum-d-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact85 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic76 _ _ _ Shared02.fact30 Shared02.fact239 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact86 : TopologyByExample.SoberSpace (sp58) :=
  propLogic76 _ _ _ Shared02.fact20 Shared02.fact234 («conditional_rule.sum-sober» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact87 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic61 _ _ _ Shared02.fact5 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact88 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact89 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact8 («conditional_rule.sum-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact90 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact17 («conditional_rule.sum-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact91 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact21 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact92 : ¬(CompactSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact19 («conditional_rule.sum-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact93 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact16 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact94 : ¬(PrespectralSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact7 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact95 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic76 _ _ _ Shared02.fact18 Shared02.fact215 («conditional_rule.sum-coherent» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact96 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact97 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact3 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact98 : ¬(Finite (sp58)) :=
  propLogic61 _ _ _ Shared02.fact24 («conditional_rule.sum-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact99 : ¬(Countable (sp58)) :=
  propLogic61 _ _ _ Shared02.fact22 («conditional_rule.sum-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact100 : ¬(FirstCountableTopology (sp58)) :=
  propLogic64 _ _ _ Shared02.fact230 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact101 : ¬(SecondCountableTopology (sp58)) :=
  propLogic64 _ _ _ Shared02.fact233 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact102 : ¬(BaireSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact11 («conditional_rule.sum-baire» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact103 : T0Space (sp58) :=
  propLogic76 _ _ _ Shared02.fact29 Shared02.fact237 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact104 : TopologyByExample.TDSpace (sp42) :=
  propLogic40 _ _ fact56 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition105 : Nonempty ℝ := by
  have h206 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition106 : Nonempty (ℝ × ℝ) := by
  have h207 : Nonempty ℝ := condition105
  let : Nonempty ℝ := h207
  have h208 : Nonempty ℝ := condition105
  let : Nonempty ℝ := h208
  have h205 : Nonempty (ℝ × ℝ) := inferInstance
  exact h205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition107 : Nonempty (sp57) := by
  have h209 : Nonempty (ℝ × ℝ) := condition106
  let : Nonempty (ℝ × ℝ) := h209
  have h204 : Nonempty (sp57) := inferInstance
  exact h204
private theorem fact108 : ¬(T1Space (sp42)) :=
  have _h210 : Nonempty (sp57) := condition107
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact109 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h213 : Nonempty (sp57) := condition107
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact110 : ¬(T2Space (sp42)) :=
  have _h216 : Nonempty (sp57) := condition107
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact111 : TopologyByExample.DSpace (sp42) :=
  propLogic40 _ _ fact60 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact112 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic40 _ _ fact61 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact113 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic39 _ _ fact62 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact114 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic39 _ _ fact63 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact115 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic39 _ _ fact64 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact116 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic39 _ _ fact65 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact117 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic39 _ _ fact66 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact118 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic39 _ _ fact67 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact119 : CompactSpace (sp42) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact120 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic39 _ _ fact69 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact121 : ¬(PrespectralSpace (sp42)) :=
  propLogic39 _ _ fact70 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact122 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic40 _ _ fact71 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact123 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic39 _ _ fact72 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact124 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h245 : Nonempty (sp57) := condition107
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact125 : ¬(Finite (sp42)) :=
  propLogic39 _ _ fact74 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact126 : ¬(Countable (sp42)) :=
  propLogic39 _ _ fact75 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact127 : ¬(FirstCountableTopology (sp42)) :=
  propLogic39 _ _ fact76 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact128 : ¬(SecondCountableTopology (sp42)) :=
  propLogic39 _ _ fact77 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact129 : ¬(BaireSpace (sp42)) :=
  propLogic39 _ _ fact78 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact130 : T0Space (sp42) :=
  propLogic40 _ _ fact79 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact131 : T1Space (sp64) :=
  propLogic33 _ _ Shared02.fact2 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact132 : TopologyByExample.TDSpace (sp64) :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp64)))
private theorem fact133 : TopologyByExample.TDSpace (sp53) :=
  propLogic76 _ _ _ Shared02.fact235 fact132 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact134 : T1Space (sp53) :=
  propLogic76 _ _ _ Shared02.fact225 fact131 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact135 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic61 _ _ _ Shared02.fact231 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact136 : ¬(T2Space (sp64)) :=
  propLogic37 _ _ _ Shared02.fact15 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact137 : ¬(T2Space (sp53)) :=
  propLogic64 _ _ _ fact136 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact138 : TopologyByExample.DSpace (sp64) :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp64)))
private theorem fact139 : TopologyByExample.DSpace (sp53) :=
  propLogic76 _ _ _ Shared02.fact226 fact138 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact140 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic38 _ _ _ _ _ _ _ _ _ _ Shared02.fact1 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact141 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic76 _ _ _ Shared02.fact239 fact140 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact142 : TopologyByExample.SoberSpace (sp64) :=
  propLogic32 _ _ _ _ _ _ _ _ _ _ Shared02.fact1 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact143 : TopologyByExample.SoberSpace (sp53) :=
  propLogic76 _ _ _ Shared02.fact234 fact142 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact144 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact145 : TotallyDisconnectedSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact144 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact146 : ¬(LocallyConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic95 _ _ _ fact145 Shared02.fact4 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
private theorem fact147 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic3 _ _ fact146 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact148 : ¬(LocallyPathConnectedSpace (sp64)) :=
  propLogic36 _ _ fact147 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact149 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic0 _ _ fact148 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp64)))
private theorem fact150 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic64 _ _ _ fact149 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact151 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic11 _ _ _ fact132 fact149 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp64)))
private theorem fact152 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic64 _ _ _ fact151 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact153 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic30 _ _ _ _ _ _ _ _ _ _ Shared02.fact16 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact154 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp64)))
private theorem fact155 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp64)))
private theorem fact156 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic64 _ _ _ fact155 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact157 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic64 _ _ _ fact154 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact158 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic10 _ _ _ fact142 fact153 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp64)))
private theorem fact159 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic64 _ _ _ fact158 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact160 : CompactSpace (sp64) :=
  propLogic29 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact161 : CompactSpace (sp53) :=
  propLogic76 _ _ _ Shared02.fact216 fact160 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact162 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic64 _ _ _ fact153 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact163 : ¬(PrespectralSpace (sp64)) :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp64)))
private theorem fact164 : ¬(PrespectralSpace (sp53)) :=
  propLogic64 _ _ _ fact163 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact165 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic28 _ _ _ _ _ _ _ _ _ _ Shared02.fact1 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact166 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic76 _ _ _ Shared02.fact215 fact165 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact167 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic36 _ _ Shared02.fact26 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ErdosSpace)))
private theorem fact168 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic64 _ _ _ fact167 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact169 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic36 _ _ Shared02.fact3 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact170 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic64 _ _ _ fact169 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact171 : ¬(Finite (sp64)) :=
  propLogic34 _ _ Shared02.fact24 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact172 : ¬(Finite (sp53)) :=
  propLogic64 _ _ _ fact171 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact173 : ¬(Countable (sp64)) :=
  propLogic34 _ _ Shared02.fact22 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact174 : ¬(Countable (sp53)) :=
  propLogic64 _ _ _ fact173 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact175 : TopologyByExample.KCSpace (sp64) :=
  propLogic35 _ _ _ _ _ _ _ _ _ _ Shared02.fact1 Shared02.fact25 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact176 : TopologyByExample.UniqueSequentialLimitsSpace (sp64) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp64)))
private theorem fact177 : ¬(FirstCountableTopology (sp64)) :=
  propLogic14 _ _ _ fact176 fact136 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp64)))
private theorem fact178 : ¬(FirstCountableTopology (sp53)) :=
  propLogic64 _ _ _ fact177 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact179 : ¬(SecondCountableTopology (sp64)) :=
  propLogic3 _ _ fact177 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp64)))
private theorem fact180 : ¬(SecondCountableTopology (sp53)) :=
  propLogic64 _ _ _ fact179 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact181 : ¬(BaireSpace (sp64)) :=
  propLogic27 _ _ _ _ _ _ _ _ _ _ Shared02.fact11 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact182 : ¬(BaireSpace (sp53)) :=
  propLogic64 _ _ _ fact181 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact183 : T0Space (sp64) :=
  propLogic33 _ _ Shared02.fact29 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact184 : T0Space (sp53) :=
  propLogic76 _ _ _ Shared02.fact237 fact183 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp64)))
private theorem fact185 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic74 _ _ _ Shared00.fact704 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact186 : ¬(T1Space (sp22)) :=
  propLogic75 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact187 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic75 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact188 : ¬(T2Space (sp22)) :=
  propLogic75 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact189 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic74 _ _ _ Shared00.fact690 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact190 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic74 _ _ _ Shared00.fact710 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact191 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic74 _ _ _ Shared00.fact703 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact192 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic74 _ _ _ Shared00.fact672 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact193 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic74 _ _ _ Shared00.fact698 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact194 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic74 _ _ _ Shared00.fact673 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact195 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic74 _ _ _ Shared00.fact676 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact196 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic73 _ _ _ Shared01.fact220 Shared00.fact687 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact197 : CompactSpace (sp22) :=
  propLogic73 _ _ _ Shared01.fact211 Shared00.fact681 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact198 : LocallyCompactSpace (sp22) :=
  propLogic73 _ _ _ Shared01.fact233 Shared00.fact696 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact199 : PrespectralSpace (sp22) :=
  propLogic73 _ _ _ Shared01.fact215 Shared00.fact683 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact200 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic73 _ _ _ Shared01.fact209 Shared00.fact679 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact201 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic75 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact202 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic75 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact203 : ¬(Finite (sp22)) :=
  propLogic75 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact204 : ¬(Countable (sp22)) :=
  propLogic75 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact205 : ¬(FirstCountableTopology (sp22)) :=
  propLogic74 _ _ _ Shared00.fact693 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact206 : ¬(SecondCountableTopology (sp22)) :=
  propLogic75 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact207 : ¬(BaireSpace (sp22)) :=
  propLogic74 _ _ _ Shared00.fact675 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact208 : T0Space (sp22) :=
  propLogic73 _ _ _ Shared01.fact247 Shared00.fact705 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact209 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic74 _ _ _ Shared00.fact604 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact210 : ¬(T1Space (sp32)) :=
  propLogic75 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact211 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic75 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact212 : ¬(T2Space (sp32)) :=
  propLogic75 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact213 : TopologyByExample.DSpace (sp32) :=
  propLogic73 _ _ _ Shared01.fact223 Shared00.fact590 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact214 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic74 _ _ _ Shared00.fact610 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact215 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic74 _ _ _ Shared00.fact603 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact216 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic74 _ _ _ Shared00.fact571 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact217 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic74 _ _ _ Shared00.fact600 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact218 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic74 _ _ _ Shared00.fact574 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact219 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic74 _ _ _ Shared00.fact576 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact220 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic73 _ _ _ Shared01.fact220 Shared00.fact586 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact221 : CompactSpace (sp32) :=
  propLogic73 _ _ _ Shared01.fact211 Shared00.fact581 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact222 : LocallyCompactSpace (sp32) :=
  propLogic73 _ _ _ Shared01.fact233 Shared00.fact598 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact223 : PrespectralSpace (sp32) :=
  propLogic73 _ _ _ Shared01.fact215 Shared00.fact583 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact224 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic73 _ _ _ Shared01.fact209 Shared00.fact579 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact225 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic75 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact226 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic75 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact227 : ¬(Finite (sp32)) :=
  propLogic75 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact228 : ¬(Countable (sp32)) :=
  propLogic75 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact229 : ¬(FirstCountableTopology (sp32)) :=
  propLogic74 _ _ _ Shared00.fact595 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact230 : ¬(SecondCountableTopology (sp32)) :=
  propLogic75 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact231 : ¬(BaireSpace (sp32)) :=
  propLogic74 _ _ _ Shared00.fact575 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact232 : T0Space (sp32) :=
  propLogic73 _ _ _ Shared01.fact247 Shared00.fact605 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact233 : TopologyByExample.TDSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact246 Shared03.fact734 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact234 : ¬(T1Space (sp37)) :=
  propLogic61 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact235 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic64 _ _ _ Shared03.fact724 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact236 : ¬(T2Space (sp37)) :=
  propLogic64 _ _ _ Shared03.fact748 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact237 : TopologyByExample.DSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact223 Shared03.fact719 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact238 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic64 _ _ _ Shared03.fact723 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact239 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic64 _ _ _ Shared03.fact729 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact240 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic64 _ _ _ Shared01.fact429 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact241 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic64 _ _ _ Shared01.fact736 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact242 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic64 _ _ _ Shared01.fact433 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact243 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic64 _ _ _ Shared01.fact432 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact244 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact220 Shared03.fact715 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact245 : CompactSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact211 Shared03.fact745 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact246 : LocallyCompactSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact233 Shared03.fact714 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact247 : PrespectralSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact215 Shared03.fact710 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact248 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact209 Shared00.fact6 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact249 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic61 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact250 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic64 _ _ _ Shared03.fact752 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact251 : ¬(Finite (sp37)) :=
  propLogic64 _ _ _ Shared00.fact14 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact252 : ¬(Countable (sp37)) :=
  propLogic61 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact253 : ¬(FirstCountableTopology (sp37)) :=
  propLogic64 _ _ _ Shared03.fact721 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact254 : ¬(SecondCountableTopology (sp37)) :=
  propLogic64 _ _ _ Shared03.fact727 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact255 : ¬(BaireSpace (sp37)) :=
  propLogic64 _ _ _ Shared03.fact701 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact256 : T0Space (sp37) :=
  propLogic76 _ _ _ Shared01.fact247 Shared03.fact736 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact257 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact258 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact257 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact259 : TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact258 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact260 : TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact257 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact261 : TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact258 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact262 : TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact263 : TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact257 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact264 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
private theorem fact265 : ¬(DiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact264 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact266 : ¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic14 _ _ _ fact258 fact265 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact267 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic11 _ _ _ fact259 fact266 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact268 : ¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic11 _ _ _ fact259 fact266 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact269 : ¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact268 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact270 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition271 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := by
  have h534 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  exact h534
private theorem fact272 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h535 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := condition271
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact273 : ¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic95 _ _ _ fact262 fact272 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact274 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic10 _ _ _ fact263 fact273 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact275 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic14 _ _ _ fact257 fact264 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact276 : ¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact273 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact277 : TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact260 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact278 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact275 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact279 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact280 : ¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact264 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact281 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
private theorem fact282 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ fact281 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact283 : ¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact284 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
private theorem fact285 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact284 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact286 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact287 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact288 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact258 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact289 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic48 _ _ _ Shared03.fact461 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact290 : ¬(T1Space (sp45)) :=
  propLogic48 _ _ _ Shared03.fact811 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact291 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic48 _ _ _ Shared03.fact800 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact292 : ¬(T2Space (sp45)) :=
  propLogic42 _ _ _ Shared00.fact187 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact293 : TopologyByExample.DSpace (sp45) :=
  propLogic72 _ _ _ Shared03.fact473 Shared01.fact324 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact294 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic72 _ _ _ Shared03.fact475 Shared01.fact320 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact295 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic42 _ _ _ Shared01.fact355 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact296 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic42 _ _ _ Shared01.fact290 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact297 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic42 _ _ _ Shared01.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact298 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic42 _ _ _ Shared01.fact294 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact299 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic42 _ _ _ Shared01.fact293 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact300 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic42 _ _ _ Shared01.fact321 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact301 : ¬(CompactSpace (sp45)) :=
  propLogic42 _ _ _ Shared01.fact301 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact302 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic42 _ _ _ Shared01.fact292 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact303 : ¬(PrespectralSpace (sp45)) :=
  propLogic42 _ _ _ Shared01.fact313 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact304 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic72 _ _ _ Shared03.fact965 Shared01.fact310 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact305 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic42 _ _ _ Shared01.fact343 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact306 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic42 _ _ _ Shared00.fact189 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact307 : ¬(Finite (sp45)) :=
  propLogic42 _ _ _ Shared01.fact326 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact308 : Countable (sp45) :=
  propLogic72 _ _ _ Shared03.fact502 Shared01.fact297 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact309 : ¬(FirstCountableTopology (sp45)) :=
  propLogic42 _ _ _ Shared01.fact330 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact310 : ¬(SecondCountableTopology (sp45)) :=
  propLogic42 _ _ _ Shared01.fact353 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact311 : ¬(BaireSpace (sp45)) :=
  propLogic42 _ _ _ Shared01.fact305 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact312 : T0Space (sp45) :=
  propLogic72 _ _ _ Shared03.fact460 Shared01.fact358 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact313 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic39 _ _ fact289 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition314 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h613 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h613
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition315 : Nonempty (sp45) := by
  have h614 : Nonempty TopologyByExample.NatTopScottSpace := condition314
  let : Nonempty TopologyByExample.NatTopScottSpace := h614
  have h612 : Nonempty (sp45) := inferInstance
  exact h612
private theorem fact316 : ¬(T1Space (sp28)) :=
  have _h615 : Nonempty (sp45) := condition315
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact317 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h618 : Nonempty (sp45) := condition315
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact318 : ¬(T2Space (sp28)) :=
  have _h621 : Nonempty (sp45) := condition315
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact319 : TopologyByExample.DSpace (sp28) :=
  propLogic40 _ _ fact293 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact320 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic40 _ _ fact294 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact321 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic39 _ _ fact295 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact322 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic39 _ _ fact296 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact323 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic39 _ _ fact297 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact324 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic39 _ _ fact298 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact325 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic39 _ _ fact299 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact326 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic39 _ _ fact300 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact327 : CompactSpace (sp28) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact328 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic39 _ _ fact302 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact329 : ¬(PrespectralSpace (sp28)) :=
  propLogic39 _ _ fact303 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact330 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic40 _ _ fact304 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact331 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic39 _ _ fact305 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact332 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h650 : Nonempty (sp45) := condition315
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact333 : ¬(Finite (sp28)) :=
  propLogic39 _ _ fact307 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact334 : Countable (sp28) :=
  propLogic40 _ _ fact308 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact335 : ¬(FirstCountableTopology (sp28)) :=
  propLogic39 _ _ fact309 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact336 : ¬(SecondCountableTopology (sp28)) :=
  propLogic39 _ _ fact310 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact337 : ¬(BaireSpace (sp28)) :=
  propLogic39 _ _ fact311 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact338 : T0Space (sp28) :=
  propLogic40 _ _ fact312 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact339 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic64 _ _ _ Shared01.fact505 («conditional_rule.sum-t-d» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact340 : ¬(T1Space (sp34)) :=
  propLogic64 _ _ _ Shared01.fact507 («conditional_rule.sum-t1» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact341 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic64 _ _ _ Shared01.fact500 («conditional_rule.sum-kc-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact342 : ¬(T2Space (sp34)) :=
  propLogic64 _ _ _ Shared01.fact508 («conditional_rule.sum-t2» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact343 : TopologyByExample.DSpace (sp62) :=
  propLogic46 _ _ _ Shared02.fact648 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact344 : TopologyByExample.DSpace (sp34) :=
  propLogic76 _ _ _ fact343 Shared01.fact497 («conditional_rule.sum-d-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact345 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic64 _ _ _ Shared01.fact509 («conditional_rule.sum-well-filtered» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact346 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic64 _ _ _ Shared01.fact504 («conditional_rule.sum-sober» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact347 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic64 _ _ _ Shared01.fact487 («conditional_rule.sum-alexandrov» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact348 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic64 _ _ _ Shared01.fact502 («conditional_rule.sum-scott» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact349 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic64 _ _ _ Shared01.fact488 («conditional_rule.sum-b-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact350 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic64 _ _ _ Shared01.fact490 («conditional_rule.sum-c-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact351 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic46 _ _ _ Shared02.fact621 Shared03.fact115 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact352 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic76 _ _ _ fact351 Shared01.fact495 («conditional_rule.sum-core-compact» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition353 : Nonempty TopologyByExample.Telophase := by
  have h694 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h694
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition354 : Nonempty (WithDiscreteTopology ℝ) := by
  have h697 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h697
  have h698 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h697
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h698
  have h696 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h697
    let h_infinite := h698
    exact (inferInstance))
  exact h696
private theorem fact355 : ¬(CompactSpace (sp62)) :=
  have _h695 : Nonempty TopologyByExample.Telophase := condition353
  have _h699 : Nonempty (WithDiscreteTopology ℝ) := condition354
  propLogic42 _ _ _ Shared03.fact110 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact356 : ¬(CompactSpace (sp34)) :=
  propLogic61 _ _ _ fact355 («conditional_rule.sum-compact» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact357 : LocallyCompactSpace (sp62) :=
  propLogic46 _ _ _ Shared02.fact620 Shared03.fact114 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact358 : LocallyCompactSpace (sp34) :=
  propLogic76 _ _ _ fact357 Shared01.fact501 («conditional_rule.sum-locally-compact» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact359 : ¬(PrespectralSpace (sp62)) :=
  have _h708 : Nonempty TopologyByExample.Telophase := condition353
  have _h709 : Nonempty (WithDiscreteTopology ℝ) := condition354
  propLogic48 _ _ _ Shared02.fact604 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact360 : ¬(PrespectralSpace (sp34)) :=
  propLogic61 _ _ _ fact359 («conditional_rule.sum-compact-open-basis» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact361 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h714 : Nonempty TopologyByExample.Telophase := condition353
  have _h715 : Nonempty (WithDiscreteTopology ℝ) := condition354
  propLogic68 _ _ _ _ _ Shared02.fact615 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact362 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic61 _ _ _ fact361 («conditional_rule.sum-coherent» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact363 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h720 : Nonempty TopologyByExample.Telophase := condition353
  have _h721 : Nonempty (WithDiscreteTopology ℝ) := condition354
  propLogic42 _ _ _ Shared03.fact120 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact364 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic61 _ _ _ fact363 («conditional_rule.sum-noetherian» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact365 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic64 _ _ _ Shared01.fact510 («conditional_rule.sum-zero-dimensional» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact366 : ¬(Finite (sp34)) :=
  propLogic64 _ _ _ Shared01.fact498 («conditional_rule.sum-finite» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact367 : ¬(Countable (sp62)) :=
  have _h730 : Nonempty TopologyByExample.Telophase := condition353
  have _h731 : Nonempty (WithDiscreteTopology ℝ) := condition354
  propLogic42 _ _ _ Shared03.fact116 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact368 : ¬(Countable (sp34)) :=
  propLogic61 _ _ _ fact367 («conditional_rule.sum-countable» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact369 : FirstCountableTopology (sp62) :=
  propLogic46 _ _ _ Shared02.fact630 Shared03.fact119 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact370 : FirstCountableTopology (sp34) :=
  propLogic76 _ _ _ fact369 Shared01.fact499 («conditional_rule.sum-first-countable» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact371 : ¬(SecondCountableTopology (sp62)) :=
  have _h740 : Nonempty TopologyByExample.Telophase := condition353
  propLogic36 _ _ Shared03.fact123 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact372 : ¬(SecondCountableTopology (sp34)) :=
  propLogic61 _ _ _ fact371 («conditional_rule.sum-second-countable» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact373 : ¬(BaireSpace (sp34)) :=
  propLogic64 _ _ _ Shared01.fact489 («conditional_rule.sum-baire» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact374 : T0Space (sp62) :=
  propLogic46 _ _ _ Shared02.fact638 Shared03.fact125 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact375 : T0Space (sp34) :=
  propLogic76 _ _ _ fact374 Shared01.fact506 («conditional_rule.sum-t0» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact376 : ¬(T1Space (sp49)) :=
  propLogic74 _ _ _ Shared03.fact778 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact377 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic74 _ _ _ Shared03.fact770 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact378 : ¬(T2Space (sp49)) :=
  propLogic74 _ _ _ Shared03.fact780 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact379 : ¬(CompactSpace (sp49)) :=
  propLogic74 _ _ _ Shared03.fact761 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic74 _ _ _ Shared03.fact785 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact381 : TopologyByExample.TDSpace (sp27) :=
  propLogic76 _ _ _ Shared01.fact246 Shared02.fact637 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact382 : ¬(T1Space (sp27)) :=
  propLogic61 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact383 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic61 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact384 : ¬(T2Space (sp27)) :=
  propLogic61 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact385 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic64 _ _ _ Shared02.fact628 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic64 _ _ _ Shared02.fact642 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact387 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic64 _ _ _ Shared02.fact636 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact388 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic64 _ _ _ Shared02.fact608 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact389 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic64 _ _ _ Shared02.fact635 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact390 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic64 _ _ _ Shared02.fact609 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact391 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic64 _ _ _ Shared02.fact614 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact392 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic76 _ _ _ Shared01.fact220 Shared02.fact622 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact393 : CompactSpace (sp27) :=
  propLogic76 _ _ _ Shared01.fact211 Shared02.fact618 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact394 : LocallyCompactSpace (sp27) :=
  propLogic76 _ _ _ Shared01.fact233 Shared02.fact633 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact395 : ¬(PrespectralSpace (sp27)) :=
  propLogic64 _ _ _ Shared02.fact619 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact396 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic64 _ _ _ Shared02.fact616 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact397 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic61 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact398 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic61 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact399 : ¬(Finite (sp27)) :=
  propLogic61 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact400 : ¬(Countable (sp27)) :=
  propLogic61 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact401 : FirstCountableTopology (sp27) :=
  propLogic76 _ _ _ Shared01.fact227 Shared02.fact631 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact402 : ¬(SecondCountableTopology (sp27)) :=
  propLogic61 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact403 : ¬(BaireSpace (sp27)) :=
  propLogic64 _ _ _ Shared02.fact610 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact404 : T0Space (sp27) :=
  propLogic76 _ _ _ Shared01.fact247 Shared02.fact639 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact405 : TopologyByExample.TDSpace (sp19) :=
  propLogic73 _ _ _ Shared01.fact246 Shared02.fact367 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact406 : ¬(T1Space (sp19)) :=
  propLogic75 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic75 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact408 : ¬(T2Space (sp19)) :=
  propLogic75 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact409 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact354 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact410 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact372 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact411 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact365 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact412 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic74 _ _ _ Shared02.fact344 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact413 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact363 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact345 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact347 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact416 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic73 _ _ _ Shared01.fact220 Shared02.fact351 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact417 : CompactSpace (sp19) :=
  propLogic73 _ _ _ Shared01.fact211 Shared02.fact349 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact418 : LocallyCompactSpace (sp19) :=
  propLogic73 _ _ _ Shared01.fact233 Shared02.fact360 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact419 : PrespectralSpace (sp19) :=
  propLogic73 _ _ _ Shared01.fact215 Shared02.fact350 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact420 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact348 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact421 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic75 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact422 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic75 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact423 : ¬(Finite (sp19)) :=
  propLogic75 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact424 : ¬(Countable (sp19)) :=
  propLogic75 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact425 : FirstCountableTopology (sp19) :=
  propLogic73 _ _ _ Shared01.fact227 Shared02.fact357 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact426 : ¬(SecondCountableTopology (sp19)) :=
  propLogic75 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact427 : ¬(BaireSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact346 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact428 : T0Space (sp19) :=
  propLogic73 _ _ _ Shared01.fact247 Shared02.fact368 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact429 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact505 («conditional_rule.sum-t-d» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact430 : ¬(T1Space (sp4)) :=
  propLogic64 _ _ _ Shared01.fact507 («conditional_rule.sum-t1» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact500 («conditional_rule.sum-kc-space» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact432 : ¬(T2Space (sp4)) :=
  propLogic64 _ _ _ Shared01.fact508 («conditional_rule.sum-t2» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact433 : TopologyByExample.DSpace (sp40) :=
  propLogic62 _ _ _ Shared01.fact223 Shared03.fact592 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact434 : TopologyByExample.DSpace (sp4) :=
  propLogic76 _ _ _ fact433 Shared01.fact497 («conditional_rule.sum-d-space» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact435 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact509 («conditional_rule.sum-well-filtered» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact436 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact504 («conditional_rule.sum-sober» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact437 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic64 _ _ _ Shared01.fact487 («conditional_rule.sum-alexandrov» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact438 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact502 («conditional_rule.sum-scott» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact439 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact488 («conditional_rule.sum-b-space» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact440 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact490 («conditional_rule.sum-c-space» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact441 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic62 _ _ _ Shared01.fact220 Shared03.fact588 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact442 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic76 _ _ _ fact441 Shared01.fact495 («conditional_rule.sum-core-compact» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact443 : CompactSpace (sp40) :=
  propLogic62 _ _ _ Shared01.fact211 Shared03.fact580 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact444 : CompactSpace (sp4) :=
  propLogic76 _ _ _ fact443 Shared01.fact493 («conditional_rule.sum-compact» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact445 : LocallyCompactSpace (sp40) :=
  propLogic62 _ _ _ Shared01.fact233 Shared03.fact587 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact446 : LocallyCompactSpace (sp4) :=
  propLogic76 _ _ _ fact445 Shared01.fact501 («conditional_rule.sum-locally-compact» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact447 : PrespectralSpace (sp40) :=
  propLogic62 _ _ _ Shared01.fact215 Shared03.fact583 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact448 : PrespectralSpace (sp4) :=
  propLogic76 _ _ _ fact447 Shared01.fact494 («conditional_rule.sum-compact-open-basis» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition449 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h898 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h898
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition450 : Nonempty (sp59) := by
  have h899 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition449
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h899
  have h897 : Nonempty (sp59) := inferInstance
  exact h897
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition451 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h901 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h901
private theorem fact452 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  have _h900 : Nonempty (sp59) := condition450
  have _h902 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic60 _ _ _ _ _ Shared03.fact577 («conditional_rule.product-coherent-transfers» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact453 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic61 _ _ _ fact452 («conditional_rule.sum-coherent» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact454 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  have _h907 : Nonempty (sp59) := condition450
  have _h908 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact602 («conditional_rule.product-noetherian» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact455 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic61 _ _ _ fact454 («conditional_rule.sum-noetherian» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact456 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact510 («conditional_rule.sum-zero-dimensional» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact457 : ¬(Finite (sp4)) :=
  propLogic64 _ _ _ Shared01.fact498 («conditional_rule.sum-finite» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact458 : ¬(Countable (sp40)) :=
  have _h917 : Nonempty (sp59) := condition450
  have _h918 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact590 («conditional_rule.product-countable» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact459 : ¬(Countable (sp4)) :=
  propLogic61 _ _ _ fact458 («conditional_rule.sum-countable» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact460 : FirstCountableTopology (sp40) :=
  propLogic62 _ _ _ Shared01.fact227 Shared03.fact597 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact461 : FirstCountableTopology (sp4) :=
  propLogic76 _ _ _ fact460 Shared01.fact499 («conditional_rule.sum-first-countable» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact462 : ¬(SecondCountableTopology (sp40)) :=
  have _h927 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic36 _ _ Shared01.fact239 («conditional_rule.product-second-countable-first-factor» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact463 : ¬(SecondCountableTopology (sp4)) :=
  propLogic61 _ _ _ fact462 («conditional_rule.sum-second-countable» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact464 : ¬(BaireSpace (sp4)) :=
  propLogic64 _ _ _ Shared01.fact489 («conditional_rule.sum-baire» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact465 : T0Space (sp40) :=
  propLogic62 _ _ _ Shared01.fact247 Shared03.fact610 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact466 : T0Space (sp4) :=
  propLogic76 _ _ _ fact465 Shared01.fact506 («conditional_rule.sum-t0» (X := (sp40)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact467 : TopologyByExample.TDSpace (sp29) :=
  propLogic73 _ _ _ Shared01.fact246 Shared03.fact609 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact468 : ¬(T1Space (sp29)) :=
  propLogic75 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact469 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic75 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact470 : ¬(T2Space (sp29)) :=
  propLogic75 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact471 : TopologyByExample.DSpace (sp29) :=
  propLogic73 _ _ _ Shared01.fact223 Shared03.fact593 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact472 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic74 _ _ _ Shared03.fact615 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact473 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic74 _ _ _ Shared03.fact607 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact474 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic74 _ _ _ Shared03.fact567 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact475 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic74 _ _ _ Shared03.fact605 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact476 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic74 _ _ _ Shared03.fact570 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact477 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic74 _ _ _ Shared03.fact576 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact478 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic73 _ _ _ Shared01.fact220 Shared03.fact589 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact479 : CompactSpace (sp29) :=
  propLogic73 _ _ _ Shared01.fact211 Shared03.fact581 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact480 : LocallyCompactSpace (sp29) :=
  propLogic73 _ _ _ Shared01.fact233 Shared03.fact601 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact481 : PrespectralSpace (sp29) :=
  propLogic73 _ _ _ Shared01.fact215 Shared03.fact584 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact482 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic74 _ _ _ Shared03.fact578 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact483 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic75 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact484 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic75 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact485 : ¬(Finite (sp29)) :=
  propLogic75 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact486 : ¬(Countable (sp29)) :=
  propLogic75 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact487 : FirstCountableTopology (sp29) :=
  propLogic73 _ _ _ Shared01.fact227 Shared03.fact598 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact488 : ¬(SecondCountableTopology (sp29)) :=
  propLogic75 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact489 : ¬(BaireSpace (sp29)) :=
  propLogic74 _ _ _ Shared03.fact575 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact490 : T0Space (sp29) :=
  propLogic73 _ _ _ Shared01.fact247 Shared03.fact611 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact491 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
private theorem fact492 : T2Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact491 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact493 : T1Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
private theorem fact494 : TopologyByExample.TDSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact493 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.DoubleArrow)))
private theorem fact495 : TopologyByExample.TDSpace (sp48) :=
  propLogic73 _ _ _ fact494 Shared03.fact609 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact496 : T1Space (sp48) :=
  propLogic73 _ _ _ fact493 Shared03.fact612 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact497 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact600 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact498 : ¬(T2Space (sp48)) :=
  propLogic74 _ _ _ Shared03.fact614 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact499 : TopologyByExample.DSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact493 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact500 : TopologyByExample.DSpace (sp48) :=
  propLogic73 _ _ _ fact499 Shared03.fact593 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact501 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact615 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact502 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact607 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact503 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
private theorem fact504 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
private theorem fact505 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic14 _ _ _ fact503 fact504 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact506 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact507 : ¬(AlexandrovDiscrete TopologyByExample.DoubleArrow) :=
  propLogic14 _ _ _ fact493 fact506 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
private theorem fact508 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic75 _ _ _ fact507 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact509 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow) :=
  propLogic11 _ _ _ fact494 fact507 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact510 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic75 _ _ _ fact509 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact511 : ¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow) :=
  propLogic11 _ _ _ fact494 fact507 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact512 : ¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow) :=
  propLogic0 _ _ fact511 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact513 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic75 _ _ _ fact512 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact514 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic75 _ _ _ fact511 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact515 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact516 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1032 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h1031 : CompactSpace TopologyByExample.DoubleArrow := propLogic1 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact515 h1032
    exact h1031
private theorem fact517 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact516 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact518 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic46 _ _ _ fact492 fact517 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem fact519 : LocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic46 _ _ _ fact518 fact517 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact520 : TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact519 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact521 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic73 _ _ _ fact520 Shared03.fact589 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact522 : CompactSpace (sp48) :=
  propLogic73 _ _ _ fact516 Shared03.fact581 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact523 : LocallyCompactSpace (sp48) :=
  propLogic73 _ _ _ fact519 Shared03.fact601 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact524 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact491 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact525 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic90 _ _ _ _ fact492 fact524 fact517 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
private theorem fact526 : PrespectralSpace TopologyByExample.DoubleArrow :=
  propLogic62 _ _ _ fact525 fact519 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.DoubleArrow)))
private theorem fact527 : PrespectralSpace (sp48) :=
  propLogic73 _ _ _ fact526 Shared03.fact584 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact528 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact578 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact529 : TopologyByExample.SoberSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.DoubleArrow)))
private theorem fact530 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
private theorem fact531 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
private theorem fact532 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow) :=
  propLogic89 _ _ _ _ fact529 fact530 fact531 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact533 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic75 _ _ _ fact532 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact534 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact616 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact535 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic0 _ _ fact504 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact536 : ¬(Finite (sp48)) :=
  propLogic75 _ _ _ fact535 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact537 : ¬(Countable (sp48)) :=
  propLogic75 _ _ _ fact531 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact538 : FirstCountableTopology (sp48) :=
  propLogic73 _ _ _ fact530 Shared03.fact598 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact539 : ¬(SecondCountableTopology (sp48)) :=
  propLogic75 _ _ _ fact504 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact540 : ¬(BaireSpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact575 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact541 : T0Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact493 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
private theorem fact542 : T0Space (sp48) :=
  propLogic73 _ _ _ fact541 Shared03.fact611 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact543 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic75 _ _ _ Shared03.fact531 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact544 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic64 _ _ _ fact543 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact545 : ¬(T1Space (sp1)) :=
  propLogic61 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact546 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic61 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact547 : ¬(T2Space (sp1)) :=
  propLogic61 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact548 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic61 _ _ _ Shared03.fact635 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact549 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic61 _ _ _ Shared03.fact947 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact550 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic61 _ _ _ Shared03.fact948 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact551 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic75 _ _ _ Shared03.fact532 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact552 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic64 _ _ _ fact551 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact553 : TopologyByExample.CSpace (sp38) :=
  propLogic62 _ _ _ Shared01.fact208 Shared02.fact156 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact554 : TopologyByExample.DSpace (sp38) :=
  propLogic62 _ _ _ Shared01.fact223 Shared02.fact163 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact555 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic19 _ _ _ fact553 fact554 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp38)))
private theorem fact556 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic73 _ _ _ Shared03.fact1041 fact555 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact557 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic76 _ _ _ Shared03.fact977 fact556 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact558 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic75 _ _ _ Shared03.fact536 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact559 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic64 _ _ _ fact558 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact560 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic75 _ _ _ Shared03.fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact561 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic64 _ _ _ fact560 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact562 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic62 _ _ _ Shared01.fact220 Shared02.fact161 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact563 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic73 _ _ _ Shared03.fact550 fact562 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact564 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic76 _ _ _ Shared03.fact631 fact563 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact565 : CompactSpace (sp38) :=
  propLogic62 _ _ _ Shared01.fact211 Shared02.fact158 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact566 : CompactSpace (sp9) :=
  propLogic73 _ _ _ Shared03.fact547 fact565 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact567 : CompactSpace (sp1) :=
  propLogic76 _ _ _ Shared03.fact625 fact566 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact568 : LocallyCompactSpace (sp38) :=
  propLogic62 _ _ _ Shared01.fact233 Shared02.fact160 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact569 : LocallyCompactSpace (sp9) :=
  propLogic73 _ _ _ Shared03.fact540 fact568 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact570 : LocallyCompactSpace (sp1) :=
  propLogic76 _ _ _ Shared03.fact630 fact569 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact571 : PrespectralSpace (sp38) :=
  propLogic62 _ _ _ Shared01.fact215 Shared02.fact159 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact572 : PrespectralSpace (sp9) :=
  propLogic73 _ _ _ Shared03.fact539 fact571 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact573 : PrespectralSpace (sp1) :=
  propLogic76 _ _ _ Shared03.fact627 fact572 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition574 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1142 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1142
private theorem fact575 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  have _h1141 : Nonempty (sp59) := condition450
  have _h1143 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic60 _ _ _ _ _ Shared02.fact157 («conditional_rule.product-coherent-transfers» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact576 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic74 _ _ _ fact575 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact577 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic64 _ _ _ fact576 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact578 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  have _h1150 : Nonempty (sp59) := condition450
  have _h1151 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic61 _ _ _ Shared01.fact224 («conditional_rule.product-noetherian» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact579 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic74 _ _ _ fact578 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact580 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic64 _ _ _ fact579 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact581 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic61 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact582 : ¬(Finite (sp1)) :=
  propLogic61 _ _ _ Shared02.fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact583 : ¬(Countable (sp38)) :=
  have _h1162 : Nonempty (sp59) := condition450
  have _h1163 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic61 _ _ _ Shared01.fact222 («conditional_rule.product-countable» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact584 : ¬(Countable (sp9)) :=
  propLogic74 _ _ _ fact583 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact585 : ¬(Countable (sp1)) :=
  propLogic64 _ _ _ fact584 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact586 : FirstCountableTopology (sp38) :=
  propLogic62 _ _ _ Shared01.fact227 Shared02.fact165 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact587 : FirstCountableTopology (sp9) :=
  propLogic73 _ _ _ Shared03.fact554 fact586 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact588 : FirstCountableTopology (sp1) :=
  propLogic76 _ _ _ Shared03.fact637 fact587 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact589 : ¬(SecondCountableTopology (sp38)) :=
  have _h1176 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic36 _ _ Shared01.fact239 («conditional_rule.product-second-countable-first-factor» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact590 : ¬(SecondCountableTopology (sp9)) :=
  propLogic74 _ _ _ fact589 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact591 : ¬(SecondCountableTopology (sp1)) :=
  propLogic64 _ _ _ fact590 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact592 : ¬(BaireSpace (sp1)) :=
  propLogic61 _ _ _ Shared03.fact961 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact593 : T0Space (sp38) :=
  propLogic62 _ _ _ Shared01.fact247 Shared02.fact170 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact594 : T0Space (sp9) :=
  propLogic73 _ _ _ Shared03.fact530 fact593 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact595 : T0Space (sp1) :=
  propLogic76 _ _ _ Shared03.fact644 fact594 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp9)))
private theorem fact596 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic74 _ _ _ Shared02.fact941 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact597 : ¬(T1Space (sp3)) :=
  propLogic75 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact598 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic75 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact599 : ¬(T2Space (sp3)) :=
  propLogic75 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact600 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic74 _ _ _ Shared02.fact925 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact601 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic74 _ _ _ Shared02.fact948 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact602 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic74 _ _ _ Shared02.fact939 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact603 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic74 _ _ _ Shared02.fact900 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact604 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic73 _ _ _ Shared01.fact237 Shared02.fact935 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact605 : TopologyByExample.BSpace (sp3) :=
  propLogic73 _ _ _ Shared01.fact200 Shared02.fact904 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact606 : TopologyByExample.CSpace (sp3) :=
  propLogic73 _ _ _ Shared01.fact208 Shared02.fact908 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact607 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic73 _ _ _ Shared01.fact220 Shared02.fact921 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact608 : CompactSpace (sp3) :=
  propLogic73 _ _ _ Shared01.fact211 Shared02.fact914 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact609 : LocallyCompactSpace (sp3) :=
  propLogic73 _ _ _ Shared01.fact233 Shared02.fact931 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact610 : PrespectralSpace (sp3) :=
  propLogic73 _ _ _ Shared01.fact215 Shared02.fact917 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact611 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic74 _ _ _ Shared02.fact911 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact612 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic75 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact613 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic75 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact614 : ¬(Finite (sp3)) :=
  propLogic75 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact615 : ¬(Countable (sp3)) :=
  propLogic75 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact616 : FirstCountableTopology (sp3) :=
  propLogic73 _ _ _ Shared01.fact227 Shared02.fact928 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact617 : ¬(SecondCountableTopology (sp3)) :=
  propLogic75 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact618 : ¬(BaireSpace (sp3)) :=
  propLogic74 _ _ _ Shared02.fact905 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact619 : T0Space (sp3) :=
  propLogic73 _ _ _ Shared01.fact247 Shared02.fact945 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact620 : TopologyByExample.TDSpace (sp38) :=
  propLogic62 _ _ _ Shared01.fact246 Shared02.fact171 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact621 : TopologyByExample.TDSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact645 fact620 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact622 : ¬(T1Space (sp15)) :=
  propLogic61 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact623 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic61 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact624 : ¬(T2Space (sp15)) :=
  propLogic61 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact625 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic61 _ _ _ Shared03.fact635 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact626 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic61 _ _ _ Shared03.fact947 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact627 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic61 _ _ _ Shared03.fact948 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact628 : AlexandrovDiscrete (sp59) :=
  propLogic82 _ _ _ Shared01.fact196 Shared03.fact129 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact629 : AlexandrovDiscrete (sp38) :=
  propLogic62 _ _ _ fact628 Shared02.fact154 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact630 : AlexandrovDiscrete (sp15) :=
  propLogic76 _ _ _ Shared03.fact629 fact629 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact631 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact977 fact555 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact632 : TopologyByExample.BSpace (sp38) :=
  propLogic62 _ _ _ Shared01.fact200 Shared02.fact155 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact633 : TopologyByExample.BSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact959 fact632 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact634 : TopologyByExample.CSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact963 fact553 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact635 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact631 fact562 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact636 : CompactSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact625 fact565 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact637 : LocallyCompactSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact630 fact568 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact638 : PrespectralSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact627 fact571 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact639 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic64 _ _ _ fact575 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact640 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic64 _ _ _ fact578 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact641 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic61 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact642 : ¬(Finite (sp15)) :=
  propLogic61 _ _ _ Shared02.fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact643 : ¬(Countable (sp15)) :=
  propLogic64 _ _ _ fact583 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact644 : FirstCountableTopology (sp15) :=
  propLogic76 _ _ _ Shared03.fact637 fact586 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact645 : ¬(SecondCountableTopology (sp15)) :=
  propLogic64 _ _ _ fact589 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact646 : ¬(BaireSpace (sp15)) :=
  propLogic61 _ _ _ Shared03.fact961 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact647 : T0Space (sp15) :=
  propLogic76 _ _ _ Shared03.fact644 fact593 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp38)))
private theorem fact648 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic64 _ _ _ Shared00.fact1127 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact649 : ¬(T1Space (sp17)) :=
  propLogic61 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact650 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic61 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact651 : ¬(T2Space (sp17)) :=
  propLogic61 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact652 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic64 _ _ _ Shared00.fact1122 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact653 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic64 _ _ _ Shared00.fact1129 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact654 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic64 _ _ _ Shared00.fact1126 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact655 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic64 _ _ _ Shared00.fact1111 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact656 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic76 _ _ _ Shared01.fact237 Shared00.fact1125 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact657 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic64 _ _ _ Shared00.fact1112 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact658 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic64 _ _ _ Shared00.fact1114 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact659 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic76 _ _ _ Shared01.fact220 Shared00.fact1121 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact660 : ¬(CompactSpace (sp17)) :=
  propLogic64 _ _ _ Shared00.fact1119 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact661 : LocallyCompactSpace (sp17) :=
  propLogic76 _ _ _ Shared01.fact233 Shared00.fact1124 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact662 : ¬(PrespectralSpace (sp17)) :=
  propLogic64 _ _ _ Shared00.fact1120 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact663 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic76 _ _ _ Shared01.fact209 Shared00.fact1117 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact664 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic61 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact665 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic61 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact666 : ¬(Finite (sp17)) :=
  propLogic61 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact667 : ¬(Countable (sp17)) :=
  propLogic61 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact668 : FirstCountableTopology (sp17) :=
  propLogic76 _ _ _ Shared01.fact227 Shared00.fact1123 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact669 : ¬(SecondCountableTopology (sp17)) :=
  propLogic61 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact670 : ¬(BaireSpace (sp17)) :=
  propLogic64 _ _ _ Shared00.fact1113 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact671 : T0Space (sp17) :=
  propLogic76 _ _ _ Shared01.fact247 Shared00.fact1128 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact672 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic42 _ _ _ Shared02.fact753 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact673 : ¬(T1Space (sp44)) :=
  propLogic48 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact674 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic48 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact675 : ¬(T2Space (sp44)) :=
  propLogic48 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact676 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic42 _ _ _ Shared02.fact745 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact677 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic42 _ _ _ Shared02.fact748 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact678 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic42 _ _ _ Shared02.fact752 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact679 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic42 _ _ _ Shared02.fact736 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact680 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic72 _ _ _ Shared01.fact237 Shared02.fact751 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact681 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic42 _ _ _ Shared02.fact738 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact682 : TopologyByExample.CSpace (sp44) :=
  propLogic72 _ _ _ Shared01.fact208 Shared02.fact740 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact683 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic72 _ _ _ Shared01.fact220 Shared02.fact744 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact684 : ¬(CompactSpace (sp44)) :=
  propLogic42 _ _ _ Shared02.fact742 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact685 : LocallyCompactSpace (sp44) :=
  propLogic72 _ _ _ Shared01.fact233 Shared02.fact743 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact686 : ¬(PrespectralSpace (sp44)) :=
  propLogic42 _ _ _ Shared02.fact737 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact687 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic72 _ _ _ Shared01.fact209 Shared02.fact741 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact688 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic48 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact689 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic48 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact690 : ¬(Finite (sp44)) :=
  propLogic48 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact691 : ¬(Countable (sp44)) :=
  propLogic48 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact692 : FirstCountableTopology (sp44) :=
  propLogic72 _ _ _ Shared01.fact227 Shared02.fact747 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact693 : ¬(SecondCountableTopology (sp44)) :=
  propLogic48 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact694 : ¬(BaireSpace (sp44)) :=
  propLogic42 _ _ _ Shared02.fact739 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact695 : T0Space (sp44) :=
  propLogic72 _ _ _ Shared01.fact247 Shared02.fact733 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact696 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic39 _ _ fact648 («conditional_rule.open-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition697 : Nonempty (sp17) := by
  have h1392 : Nonempty (sp59) := condition450
  let : Nonempty (sp59) := h1392
  have h1391 : Nonempty (sp17) := inferInstance
  exact h1391
private theorem fact698 : ¬(T1Space (sp2)) :=
  have _h1393 : Nonempty (sp17) := condition697
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp17)))
private theorem fact699 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h1396 : Nonempty (sp17) := condition697
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp17)))
private theorem fact700 : ¬(T2Space (sp2)) :=
  have _h1399 : Nonempty (sp17) := condition697
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp17)))
private theorem fact701 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic39 _ _ fact652 («conditional_rule.open-extension-d-space» (X := (sp17)))
private theorem fact702 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic39 _ _ fact653 («conditional_rule.open-extension-well-filtered» (X := (sp17)))
private theorem fact703 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic39 _ _ fact654 («conditional_rule.open-extension-sober» (X := (sp17)))
private theorem fact704 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic39 _ _ fact655 («conditional_rule.open-extension-alexandrov» (X := (sp17)))
private theorem fact705 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic40 _ _ fact656 («conditional_rule.open-extension-scott» (X := (sp17)))
private theorem fact706 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic39 _ _ fact657 («conditional_rule.open-extension-b-space» (X := (sp17)))
private theorem fact707 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic39 _ _ fact658 («conditional_rule.open-extension-c-space» (X := (sp17)))
private theorem fact708 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic40 _ _ fact659 («conditional_rule.open-extension-core-compact» (X := (sp17)))
private theorem fact709 : CompactSpace (sp2) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp17)))
private theorem fact710 : LocallyCompactSpace (sp2) :=
  propLogic40 _ _ fact661 («conditional_rule.open-extension-locally-compact» (X := (sp17)))
private theorem fact711 : ¬(PrespectralSpace (sp2)) :=
  propLogic39 _ _ fact662 («conditional_rule.open-extension-compact-open-basis» (X := (sp17)))
private theorem fact712 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic40 _ _ fact663 («conditional_rule.open-extension-coherent» (X := (sp17)))
private theorem fact713 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic39 _ _ fact664 («conditional_rule.open-extension-noetherian» (X := (sp17)))
private theorem fact714 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h1428 : Nonempty (sp17) := condition697
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact715 : ¬(Finite (sp2)) :=
  propLogic39 _ _ fact666 («conditional_rule.open-extension-finite» (X := (sp17)))
private theorem fact716 : ¬(Countable (sp2)) :=
  propLogic39 _ _ fact667 («conditional_rule.open-extension-countable» (X := (sp17)))
private theorem fact717 : FirstCountableTopology (sp2) :=
  propLogic40 _ _ fact668 («conditional_rule.open-extension-first-countable» (X := (sp17)))
private theorem fact718 : ¬(SecondCountableTopology (sp2)) :=
  propLogic39 _ _ fact669 («conditional_rule.open-extension-second-countable» (X := (sp17)))
private theorem fact719 : ¬(BaireSpace (sp2)) :=
  propLogic39 _ _ fact670 («conditional_rule.open-extension-baire» (X := (sp17)))
private theorem fact720 : T0Space (sp2) :=
  propLogic40 _ _ fact671 («conditional_rule.open-extension-t0» (X := (sp17)))
private theorem fact721 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic39 _ _ fact672 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition722 : Nonempty (sp44) := by
  have h1446 : Nonempty (sp59) := condition450
  let : Nonempty (sp59) := h1446
  have h1445 : Nonempty (sp44) := inferInstance
  exact h1445
private theorem fact723 : ¬(T1Space (sp25)) :=
  have _h1447 : Nonempty (sp44) := condition722
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact724 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h1450 : Nonempty (sp44) := condition722
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact725 : ¬(T2Space (sp25)) :=
  have _h1453 : Nonempty (sp44) := condition722
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact726 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic39 _ _ fact676 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact727 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic39 _ _ fact677 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact728 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic39 _ _ fact678 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact729 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic39 _ _ fact679 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact730 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic40 _ _ fact680 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact731 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic39 _ _ fact681 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact732 : TopologyByExample.CSpace (sp25) :=
  propLogic40 _ _ fact682 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact733 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic40 _ _ fact683 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact734 : CompactSpace (sp25) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact735 : LocallyCompactSpace (sp25) :=
  propLogic40 _ _ fact685 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact736 : ¬(PrespectralSpace (sp25)) :=
  propLogic39 _ _ fact686 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact737 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic40 _ _ fact687 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact738 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic39 _ _ fact688 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact739 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h1482 : Nonempty (sp44) := condition722
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact740 : ¬(Finite (sp25)) :=
  propLogic39 _ _ fact690 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact741 : ¬(Countable (sp25)) :=
  propLogic39 _ _ fact691 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact742 : FirstCountableTopology (sp25) :=
  propLogic40 _ _ fact692 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact743 : ¬(SecondCountableTopology (sp25)) :=
  propLogic39 _ _ fact693 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact744 : ¬(BaireSpace (sp25)) :=
  propLogic39 _ _ fact694 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact745 : T0Space (sp25) :=
  propLogic40 _ _ fact695 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact746 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic74 _ _ _ Shared01.fact505 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact747 : ¬(T1Space (sp31)) :=
  propLogic75 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact748 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic75 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact749 : ¬(T2Space (sp31)) :=
  propLogic75 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact750 : TopologyByExample.DSpace (sp31) :=
  propLogic73 _ _ _ Shared01.fact223 Shared01.fact497 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact751 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic74 _ _ _ Shared01.fact509 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact752 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic74 _ _ _ Shared01.fact504 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact753 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic74 _ _ _ Shared01.fact487 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact754 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic74 _ _ _ Shared01.fact502 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact755 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic74 _ _ _ Shared01.fact488 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact756 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic74 _ _ _ Shared01.fact490 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact757 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic73 _ _ _ Shared01.fact220 Shared01.fact495 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact758 : CompactSpace (sp31) :=
  propLogic73 _ _ _ Shared01.fact211 Shared01.fact493 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact759 : LocallyCompactSpace (sp31) :=
  propLogic73 _ _ _ Shared01.fact233 Shared01.fact501 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact760 : PrespectralSpace (sp31) :=
  propLogic73 _ _ _ Shared01.fact215 Shared01.fact494 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact761 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic73 _ _ _ Shared01.fact209 Shared01.fact492 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact762 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic75 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact763 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic75 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact764 : ¬(Finite (sp31)) :=
  propLogic75 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact765 : ¬(Countable (sp31)) :=
  propLogic75 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact766 : FirstCountableTopology (sp31) :=
  propLogic73 _ _ _ Shared01.fact227 Shared01.fact499 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact767 : ¬(SecondCountableTopology (sp31)) :=
  propLogic75 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact768 : ¬(BaireSpace (sp31)) :=
  propLogic74 _ _ _ Shared01.fact489 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact769 : T0Space (sp31) :=
  propLogic73 _ _ _ Shared01.fact247 Shared01.fact506 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact770 : TopologyByExample.TDSpace (sp52) :=
  propLogic76 _ _ _ Shared01.fact246 Shared03.fact414 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact771 : ¬(T1Space (sp52)) :=
  propLogic61 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact772 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic64 _ _ _ Shared02.fact479 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact773 : ¬(T2Space (sp52)) :=
  propLogic64 _ _ _ Shared02.fact489 («conditional_rule.sum-t2» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact774 : TopologyByExample.DSpace (sp52) :=
  propLogic76 _ _ _ Shared01.fact223 Shared03.fact360 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact775 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic64 _ _ _ Shared03.fact361 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact776 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic64 _ _ _ Shared03.fact362 («conditional_rule.sum-sober» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact777 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic64 _ _ _ Shared03.fact356 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact778 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic64 _ _ _ Shared03.fact415 («conditional_rule.sum-scott» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact779 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic64 _ _ _ Shared03.fact364 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact780 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic64 _ _ _ Shared03.fact363 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact781 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic76 _ _ _ Shared01.fact220 Shared03.fact586 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact782 : CompactSpace (sp52) :=
  propLogic76 _ _ _ Shared01.fact211 Shared03.fact579 («conditional_rule.sum-compact» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact783 : LocallyCompactSpace (sp52) :=
  propLogic76 _ _ _ Shared01.fact233 Shared03.fact585 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact784 : PrespectralSpace (sp52) :=
  propLogic76 _ _ _ Shared01.fact215 Shared03.fact582 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact785 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic76 _ _ _ Shared01.fact209 Shared03.fact373 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact786 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic61 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact787 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic64 _ _ _ Shared02.fact493 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact788 : ¬(Finite (sp52)) :=
  propLogic64 _ _ _ Shared03.fact397 («conditional_rule.sum-finite» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact789 : ¬(Countable (sp52)) :=
  propLogic61 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact790 : FirstCountableTopology (sp52) :=
  propLogic76 _ _ _ Shared01.fact227 Shared03.fact403 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact791 : ¬(SecondCountableTopology (sp52)) :=
  propLogic61 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact792 : ¬(BaireSpace (sp52)) :=
  propLogic64 _ _ _ Shared03.fact574 («conditional_rule.sum-baire» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact793 : T0Space (sp52) :=
  propLogic76 _ _ _ Shared01.fact247 Shared03.fact426 («conditional_rule.sum-t0» (X := (sp59)) (Y := (CofiniteTopology ℕ)))
private theorem fact794 : TopologyByExample.TDSpace (sp63) :=
  propLogic76 _ _ _ fact494 Shared03.fact414 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact795 : T1Space (sp63) :=
  propLogic76 _ _ _ fact493 Shared03.fact359 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact796 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic64 _ _ _ Shared02.fact479 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact797 : ¬(T2Space (sp63)) :=
  propLogic64 _ _ _ Shared02.fact489 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact798 : TopologyByExample.DSpace (sp63) :=
  propLogic76 _ _ _ fact499 Shared03.fact360 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact799 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic64 _ _ _ Shared03.fact361 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact800 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic64 _ _ _ Shared03.fact362 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact801 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic64 _ _ _ Shared03.fact356 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact802 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic64 _ _ _ Shared03.fact415 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact803 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic64 _ _ _ Shared03.fact364 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact804 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic64 _ _ _ Shared03.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact805 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic76 _ _ _ fact520 Shared03.fact586 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact806 : CompactSpace (sp63) :=
  propLogic76 _ _ _ fact516 Shared03.fact579 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact807 : LocallyCompactSpace (sp63) :=
  propLogic76 _ _ _ fact519 Shared03.fact585 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact808 : PrespectralSpace (sp63) :=
  propLogic76 _ _ _ fact526 Shared03.fact582 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact809 : TopologyByExample.KCSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact492 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleArrow)))
private theorem fact810 : TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact809 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleArrow)))
private theorem fact811 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic76 _ _ _ fact810 Shared03.fact373 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact812 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic61 _ _ _ fact532 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact813 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic64 _ _ _ Shared02.fact493 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact814 : ¬(Finite (sp63)) :=
  propLogic64 _ _ _ Shared03.fact397 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact815 : ¬(Countable (sp63)) :=
  propLogic61 _ _ _ fact531 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact816 : FirstCountableTopology (sp63) :=
  propLogic76 _ _ _ fact530 Shared03.fact403 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact817 : ¬(SecondCountableTopology (sp63)) :=
  propLogic61 _ _ _ fact504 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact818 : ¬(BaireSpace (sp63)) :=
  propLogic64 _ _ _ Shared03.fact574 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact819 : T0Space (sp63) :=
  propLogic76 _ _ _ fact541 Shared03.fact426 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact820 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic74 _ _ _ Shared01.fact1079 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact821 : ¬(T1Space (sp18)) :=
  propLogic75 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact822 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic75 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact823 : ¬(T2Space (sp18)) :=
  propLogic75 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact824 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic74 _ _ _ Shared01.fact1068 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact825 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic74 _ _ _ Shared01.fact1081 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact826 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic74 _ _ _ Shared01.fact1078 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact827 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic74 _ _ _ Shared01.fact1057 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact828 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic73 _ _ _ Shared01.fact237 Shared01.fact1072 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact829 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic74 _ _ _ Shared01.fact1058 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact830 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic74 _ _ _ Shared01.fact1060 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact831 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic73 _ _ _ Shared01.fact220 Shared01.fact1067 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact832 : CompactSpace (sp18) :=
  propLogic73 _ _ _ Shared01.fact211 Shared01.fact1065 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact833 : LocallyCompactSpace (sp18) :=
  propLogic73 _ _ _ Shared01.fact233 Shared01.fact1070 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact834 : PrespectralSpace (sp18) :=
  propLogic73 _ _ _ Shared01.fact215 Shared01.fact1066 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact835 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic73 _ _ _ Shared01.fact209 Shared01.fact1063 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact836 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic75 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact837 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic75 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact838 : ¬(Finite (sp18)) :=
  propLogic75 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact839 : ¬(Countable (sp18)) :=
  propLogic75 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact840 : FirstCountableTopology (sp18) :=
  propLogic73 _ _ _ Shared01.fact227 Shared01.fact1069 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact841 : ¬(SecondCountableTopology (sp18)) :=
  propLogic75 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact842 : ¬(BaireSpace (sp18)) :=
  propLogic74 _ _ _ Shared01.fact1059 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact843 : T0Space (sp18) :=
  propLogic73 _ _ _ Shared01.fact247 Shared01.fact1080 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact844 : TopologyByExample.TDSpace (sp12) :=
  propLogic73 _ _ _ Shared01.fact246 Shared01.fact481 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact845 : ¬(T1Space (sp12)) :=
  propLogic75 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact846 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic75 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact847 : ¬(T2Space (sp12)) :=
  propLogic75 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact848 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic74 _ _ _ Shared01.fact470 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact849 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic74 _ _ _ Shared01.fact485 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact850 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic74 _ _ _ Shared01.fact478 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact851 : AlexandrovDiscrete (sp12) :=
  propLogic73 _ _ _ fact628 Shared01.fact450 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact852 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic74 _ _ _ Shared01.fact476 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact853 : TopologyByExample.BSpace (sp12) :=
  propLogic73 _ _ _ Shared01.fact200 Shared01.fact452 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact854 : TopologyByExample.CSpace (sp12) :=
  propLogic73 _ _ _ Shared01.fact208 Shared01.fact458 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact855 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic73 _ _ _ Shared01.fact220 Shared01.fact468 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact856 : CompactSpace (sp12) :=
  propLogic73 _ _ _ Shared01.fact211 Shared01.fact463 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact857 : LocallyCompactSpace (sp12) :=
  propLogic73 _ _ _ Shared01.fact233 Shared01.fact475 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact858 : PrespectralSpace (sp12) :=
  propLogic73 _ _ _ Shared01.fact215 Shared01.fact465 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact859 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic73 _ _ _ Shared01.fact209 Shared01.fact461 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact860 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic75 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact861 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic75 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact862 : ¬(Finite (sp12)) :=
  propLogic75 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact863 : ¬(Countable (sp12)) :=
  propLogic75 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact864 : FirstCountableTopology (sp12) :=
  propLogic73 _ _ _ Shared01.fact227 Shared01.fact473 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact865 : ¬(SecondCountableTopology (sp12)) :=
  propLogic75 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact866 : ¬(BaireSpace (sp12)) :=
  propLogic74 _ _ _ Shared01.fact456 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact867 : T0Space (sp12) :=
  propLogic73 _ _ _ Shared01.fact247 Shared01.fact482 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact868 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic74 _ _ _ Shared03.fact981 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact869 : ¬(T1Space (sp20)) :=
  propLogic75 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact870 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic75 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact871 : ¬(T2Space (sp20)) :=
  propLogic75 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact872 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic74 _ _ _ Shared03.fact972 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact873 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic74 _ _ _ Shared03.fact985 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact874 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic74 _ _ _ Shared03.fact980 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact875 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic74 _ _ _ Shared03.fact958 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact876 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic73 _ _ _ Shared01.fact237 Shared03.fact978 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact877 : TopologyByExample.BSpace (sp20) :=
  propLogic73 _ _ _ Shared01.fact200 Shared03.fact960 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact878 : TopologyByExample.CSpace (sp20) :=
  propLogic73 _ _ _ Shared01.fact208 Shared03.fact964 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact879 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic73 _ _ _ Shared01.fact220 Shared03.fact970 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact880 : CompactSpace (sp20) :=
  propLogic73 _ _ _ Shared01.fact211 Shared03.fact968 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact881 : LocallyCompactSpace (sp20) :=
  propLogic73 _ _ _ Shared01.fact233 Shared03.fact975 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact882 : PrespectralSpace (sp20) :=
  propLogic73 _ _ _ Shared01.fact215 Shared03.fact969 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact883 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic73 _ _ _ Shared01.fact209 Shared03.fact967 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact884 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic75 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact885 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic75 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact886 : ¬(Finite (sp20)) :=
  propLogic75 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact887 : ¬(Countable (sp20)) :=
  propLogic75 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact888 : FirstCountableTopology (sp20) :=
  propLogic73 _ _ _ Shared01.fact227 Shared03.fact973 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact889 : ¬(SecondCountableTopology (sp20)) :=
  propLogic75 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact890 : ¬(BaireSpace (sp20)) :=
  propLogic74 _ _ _ Shared03.fact962 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact891 : T0Space (sp20) :=
  propLogic73 _ _ _ Shared01.fact247 Shared03.fact982 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact892 : TopologyByExample.TDSpace (sp46) :=
  propLogic76 _ _ _ Shared01.fact246 Shared03.fact645 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact893 : ¬(T1Space (sp46)) :=
  propLogic61 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact894 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic61 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact895 : ¬(T2Space (sp46)) :=
  propLogic61 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact896 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic64 _ _ _ Shared03.fact635 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact897 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic64 _ _ _ Shared03.fact947 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact898 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic64 _ _ _ Shared03.fact948 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact899 : AlexandrovDiscrete (sp46) :=
  propLogic76 _ _ _ fact628 Shared03.fact629 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact900 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic76 _ _ _ Shared01.fact237 Shared03.fact977 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact901 : TopologyByExample.BSpace (sp46) :=
  propLogic76 _ _ _ Shared01.fact200 Shared03.fact959 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact902 : TopologyByExample.CSpace (sp46) :=
  propLogic76 _ _ _ Shared01.fact208 Shared03.fact963 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact903 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic76 _ _ _ Shared01.fact220 Shared03.fact631 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact904 : CompactSpace (sp46) :=
  propLogic76 _ _ _ Shared01.fact211 Shared03.fact625 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact905 : LocallyCompactSpace (sp46) :=
  propLogic76 _ _ _ Shared01.fact233 Shared03.fact630 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact906 : PrespectralSpace (sp46) :=
  propLogic76 _ _ _ Shared01.fact215 Shared03.fact627 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact907 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic76 _ _ _ Shared01.fact209 Shared03.fact966 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact908 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic61 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact909 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic61 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact910 : ¬(Finite (sp46)) :=
  propLogic61 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact911 : ¬(Countable (sp46)) :=
  propLogic61 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact912 : FirstCountableTopology (sp46) :=
  propLogic76 _ _ _ Shared01.fact227 Shared03.fact637 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact913 : ¬(SecondCountableTopology (sp46)) :=
  propLogic61 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact914 : ¬(BaireSpace (sp46)) :=
  propLogic64 _ _ _ Shared03.fact961 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact915 : T0Space (sp46) :=
  propLogic76 _ _ _ Shared01.fact247 Shared03.fact644 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact916 : TopologyByExample.TDSpace (sp55) :=
  propLogic46 _ _ _ Shared02.fact27 Shared02.fact171 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition917 : Nonempty TopologyByExample.ErdosSpace := by
  have h1839 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1839
private theorem fact918 : ¬(T1Space (sp55)) :=
  have _h1840 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1841 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic42 _ _ _ Shared02.fact172 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact919 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1844 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1845 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic55 _ _ _ Shared02.fact166 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact920 : ¬(T2Space (sp55)) :=
  have _h1848 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1849 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic42 _ _ _ Shared02.fact173 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact921 : TopologyByExample.DSpace (sp55) :=
  propLogic46 _ _ _ Shared02.fact23 Shared02.fact163 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact922 : TopologyByExample.SoberSpace (sp55) :=
  propLogic46 _ _ _ Shared02.fact20 Shared02.fact169 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact923 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic2 _ _ fact922 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp55)))
private theorem fact924 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h1858 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1859 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic48 _ _ _ Shared02.fact5 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact925 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h1862 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1863 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic49 _ _ _ _ _ Shared02.fact28 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact926 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h1866 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1867 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic48 _ _ _ Shared02.fact8 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact927 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h1870 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1871 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic48 _ _ _ Shared02.fact17 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact928 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  have _h1874 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1875 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic48 _ _ _ Shared02.fact21 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact929 : ¬(CompactSpace (sp55)) :=
  have _h1878 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1879 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic48 _ _ _ Shared02.fact19 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact930 : ¬(LocallyCompactSpace (sp55)) :=
  have _h1882 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1883 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic56 _ _ _ Shared02.fact16 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact931 : ¬(PrespectralSpace (sp55)) :=
  have _h1886 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1887 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic48 _ _ _ Shared02.fact7 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact932 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h1890 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1891 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic45 _ _ _ _ _ Shared02.fact157 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact933 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h1894 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1895 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic48 _ _ _ Shared02.fact26 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact934 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1898 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1899 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic48 _ _ _ Shared02.fact3 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact935 : ¬(Finite (sp55)) :=
  have _h1902 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1903 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic48 _ _ _ Shared02.fact24 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact936 : ¬(Countable (sp55)) :=
  have _h1906 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1907 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic48 _ _ _ Shared02.fact22 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact937 : FirstCountableTopology (sp55) :=
  propLogic46 _ _ _ Shared02.fact25 Shared02.fact165 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact938 : SecondCountableTopology (sp55) :=
  propLogic46 _ _ _ Shared02.fact12 Shared02.fact168 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact939 : ¬(BaireSpace (sp55)) :=
  have _h1914 : Nonempty TopologyByExample.ErdosSpace := condition917
  have _h1915 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic44 _ _ _ _ _ _ _ Shared02.fact11 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact940 : T0Space (sp55) :=
  propLogic46 _ _ _ Shared02.fact29 Shared02.fact170 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact941 : TopologyByExample.TDSpace (sp60) :=
  propLogic40 _ _ Shared02.fact27 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ErdosSpace)))
private theorem fact942 : ¬(T1Space (sp60)) :=
  have _h1922 : Nonempty TopologyByExample.ErdosSpace := condition917
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact943 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1925 : Nonempty TopologyByExample.ErdosSpace := condition917
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact944 : ¬(T2Space (sp60)) :=
  have _h1928 : Nonempty TopologyByExample.ErdosSpace := condition917
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact945 : TopologyByExample.DSpace (sp60) :=
  propLogic40 _ _ Shared02.fact23 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact946 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic40 _ _ Shared02.fact30 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ErdosSpace)))
private theorem fact947 : TopologyByExample.SoberSpace (sp60) :=
  propLogic40 _ _ Shared02.fact20 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ErdosSpace)))
private theorem fact948 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic39 _ _ Shared02.fact5 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ErdosSpace)))
private theorem fact949 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic39 _ _ Shared02.fact28 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ErdosSpace)))
private theorem fact950 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic39 _ _ Shared02.fact8 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact951 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic39 _ _ Shared02.fact17 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact952 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic39 _ _ Shared02.fact21 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact953 : CompactSpace (sp60) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact954 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic39 _ _ Shared02.fact16 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact955 : ¬(PrespectralSpace (sp60)) :=
  propLogic39 _ _ Shared02.fact7 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
private theorem fact956 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic40 _ _ Shared02.fact18 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ErdosSpace)))
private theorem fact957 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic39 _ _ Shared02.fact26 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ErdosSpace)))
private theorem fact958 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1957 : Nonempty TopologyByExample.ErdosSpace := condition917
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact959 : ¬(Finite (sp60)) :=
  propLogic39 _ _ Shared02.fact24 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact960 : ¬(Countable (sp60)) :=
  propLogic39 _ _ Shared02.fact22 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact961 : FirstCountableTopology (sp60) :=
  propLogic40 _ _ Shared02.fact25 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact962 : SecondCountableTopology (sp60) :=
  propLogic40 _ _ Shared02.fact12 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact963 : ¬(BaireSpace (sp60)) :=
  propLogic39 _ _ Shared02.fact11 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ErdosSpace)))
private theorem fact964 : T0Space (sp60) :=
  propLogic40 _ _ Shared02.fact29 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact965 : TopologyByExample.TDSpace (sp26) :=
  propLogic73 _ _ _ fact4 Shared00.fact472 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact966 : ¬(T1Space (sp26)) :=
  propLogic74 _ _ _ Shared00.fact475 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact967 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic74 _ _ _ Shared00.fact460 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact968 : ¬(T2Space (sp26)) :=
  propLogic74 _ _ _ Shared00.fact477 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact969 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic74 _ _ _ Shared00.fact455 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact970 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic74 _ _ _ Shared00.fact478 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact971 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic74 _ _ _ Shared00.fact470 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact972 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic75 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact973 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic75 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact974 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic75 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact975 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic75 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact976 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic73 _ _ _ fact28 Shared00.fact452 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact977 : CompactSpace (sp26) :=
  propLogic73 _ _ _ fact12 Shared00.fact444 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact978 : LocallyCompactSpace (sp26) :=
  propLogic73 _ _ _ fact27 Shared00.fact461 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact979 : PrespectralSpace (sp26) :=
  propLogic73 _ _ _ fact36 Shared00.fact447 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact980 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic74 _ _ _ Shared00.fact441 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact981 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic75 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact982 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic74 _ _ _ Shared00.fact479 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact983 : ¬(Finite (sp26)) :=
  propLogic75 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact984 : ¬(Countable (sp26)) :=
  propLogic75 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact985 : ¬(FirstCountableTopology (sp26)) :=
  propLogic75 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact986 : ¬(SecondCountableTopology (sp26)) :=
  propLogic75 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact987 : BaireSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact988 : BaireSpace (sp26) :=
  propLogic73 _ _ _ fact987 Shared00.fact439 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact989 : T0Space (sp26) :=
  propLogic73 _ _ _ fact54 Shared00.fact473 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact990 : TopologyByExample.TDSpace (sp54) :=
  propLogic62 _ _ _ fact4 Shared03.fact608 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact991 : T1Space (sp54) :=
  propLogic62 _ _ _ fact3 Shared03.fact562 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition992 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h2026 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h2026
private theorem fact993 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2027 : Nonempty TopologyByExample.FortTwoToC.Space := condition992
  have _h2028 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic63 _ _ _ Shared03.fact599 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact994 : ¬(T2Space (sp54)) :=
  have _h2031 : Nonempty TopologyByExample.FortTwoToC.Space := condition992
  have _h2032 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact613 («conditional_rule.product-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact995 : TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact996 : TopologyByExample.DSpace (sp54) :=
  propLogic62 _ _ _ fact995 Shared03.fact592 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact997 : TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact998 : TopologyByExample.SoberSpace (sp54) :=
  propLogic62 _ _ _ fact997 Shared03.fact651 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact999 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic2 _ _ fact998 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact1000 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h2045 : Nonempty TopologyByExample.FortTwoToC.Space := condition992
  have _h2046 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact565 («conditional_rule.product-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1001 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h2049 : Nonempty TopologyByExample.FortTwoToC.Space := condition992
  have _h2050 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic86 _ _ _ _ _ Shared03.fact604 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1002 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h2053 : Nonempty TopologyByExample.FortTwoToC.Space := condition992
  have _h2054 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact569 («conditional_rule.product-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1003 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h2057 : Nonempty TopologyByExample.FortTwoToC.Space := condition992
  have _h2058 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact568 («conditional_rule.product-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1004 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic62 _ _ _ fact28 Shared03.fact588 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1005 : CompactSpace (sp54) :=
  propLogic62 _ _ _ fact12 Shared03.fact580 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1006 : LocallyCompactSpace (sp54) :=
  propLogic62 _ _ _ fact27 Shared03.fact587 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1007 : PrespectralSpace (sp54) :=
  propLogic62 _ _ _ fact36 Shared03.fact583 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1008 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h2069 : Nonempty TopologyByExample.FortTwoToC.Space := condition992
  have _h2070 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic60 _ _ _ _ _ Shared03.fact577 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1009 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h2073 : Nonempty TopologyByExample.FortTwoToC.Space := condition992
  have _h2074 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact602 («conditional_rule.product-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1010 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2077 : Nonempty TopologyByExample.FortTwoToC.Space := condition992
  have _h2078 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact563 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1011 : ¬(Finite (sp54)) :=
  have _h2081 : Nonempty TopologyByExample.FortTwoToC.Space := condition992
  have _h2082 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact594 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1012 : ¬(Countable (sp54)) :=
  have _h2085 : Nonempty TopologyByExample.FortTwoToC.Space := condition992
  have _h2086 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact590 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1013 : ¬(FirstCountableTopology (sp54)) :=
  have _h2089 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic36 _ _ fact50 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1014 : ¬(SecondCountableTopology (sp54)) :=
  have _h2092 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic36 _ _ fact14 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1015 : BaireSpace (sp54) :=
  have _h2095 : Nonempty TopologyByExample.FortTwoToC.Space := condition992
  have _h2096 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic59 _ _ _ _ _ _ _ fact987 Shared03.fact587 Shared03.fact652 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1016 : T0Space (sp54) :=
  propLogic62 _ _ _ fact54 Shared03.fact610 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1017 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic74 _ _ _ Shared00.fact560 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1018 : ¬(T1Space (sp13)) :=
  propLogic75 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1019 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic75 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1020 : ¬(T2Space (sp13)) :=
  propLogic75 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1021 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic74 _ _ _ Shared00.fact551 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1022 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic74 _ _ _ Shared00.fact565 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1023 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic74 _ _ _ Shared00.fact558 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1024 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic74 _ _ _ Shared00.fact532 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1025 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic74 _ _ _ Shared00.fact556 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1026 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic74 _ _ _ Shared00.fact535 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1027 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic74 _ _ _ Shared00.fact542 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1028 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic73 _ _ _ Shared01.fact220 Shared00.fact549 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1029 : CompactSpace (sp13) :=
  propLogic73 _ _ _ Shared01.fact211 Shared00.fact546 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1030 : LocallyCompactSpace (sp13) :=
  propLogic73 _ _ _ Shared01.fact233 Shared00.fact555 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1031 : PrespectralSpace (sp13) :=
  propLogic73 _ _ _ Shared01.fact215 Shared00.fact547 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1032 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic73 _ _ _ Shared01.fact209 Shared00.fact544 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1033 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic75 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1034 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic75 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1035 : ¬(Finite (sp13)) :=
  propLogic75 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1036 : ¬(Countable (sp13)) :=
  propLogic75 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1037 : ¬(FirstCountableTopology (sp13)) :=
  propLogic74 _ _ _ Shared00.fact553 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1038 : ¬(SecondCountableTopology (sp13)) :=
  propLogic75 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1039 : BaireSpace (sp13) :=
  propLogic73 _ _ _ Shared01.fact205 Shared00.fact541 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1040 : T0Space (sp13) :=
  propLogic73 _ _ _ Shared01.fact247 Shared00.fact562 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1041 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic42 _ _ _ Shared03.fact838 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1042 : ¬(T1Space (sp47)) :=
  propLogic48 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1043 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic48 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1044 : ¬(T2Space (sp47)) :=
  propLogic48 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1045 : TopologyByExample.DSpace (sp47) :=
  propLogic72 _ _ _ Shared01.fact223 Shared03.fact831 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1046 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic72 _ _ _ Shared01.fact254 Shared03.fact823 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1047 : TopologyByExample.SoberSpace (sp47) :=
  propLogic72 _ _ _ Shared01.fact242 Shared03.fact822 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1048 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic42 _ _ _ Shared01.fact811 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1049 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic42 _ _ _ Shared01.fact828 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1050 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic42 _ _ _ Shared01.fact813 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1051 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic42 _ _ _ Shared01.fact812 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1052 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic72 _ _ _ Shared01.fact220 Shared03.fact828 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1053 : CompactSpace (sp47) :=
  propLogic72 _ _ _ Shared01.fact211 Shared02.fact519 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1054 : LocallyCompactSpace (sp47) :=
  propLogic72 _ _ _ Shared01.fact233 Shared03.fact821 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1055 : PrespectralSpace (sp47) :=
  propLogic72 _ _ _ Shared01.fact215 Shared03.fact820 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1056 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic72 _ _ _ Shared01.fact209 Shared01.fact816 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1057 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic48 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1058 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic48 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1059 : ¬(Finite (sp47)) :=
  propLogic48 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1060 : ¬(Countable (sp47)) :=
  propLogic48 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1061 : ¬(FirstCountableTopology (sp47)) :=
  propLogic42 _ _ _ Shared03.fact833 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1062 : ¬(SecondCountableTopology (sp47)) :=
  propLogic48 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1063 : BaireSpace (sp47) :=
  propLogic72 _ _ _ Shared01.fact205 Shared01.fact814 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1064 : T0Space (sp47) :=
  propLogic72 _ _ _ Shared01.fact247 Shared03.fact830 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1065 : TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1066 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1067 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic39 _ _ fact289 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1068 : ¬(T1Space (sp24)) :=
  have _h2203 : Nonempty (sp45) := condition315
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1069 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h2206 : Nonempty (sp45) := condition315
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1070 : ¬(T2Space (sp24)) :=
  have _h2209 : Nonempty (sp45) := condition315
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1071 : TopologyByExample.DSpace (sp24) :=
  propLogic40 _ _ fact293 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1072 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic40 _ _ fact294 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1073 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic39 _ _ fact295 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1074 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic93 _ _ fact296 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1075 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic97 _ _ _ fact297 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1076 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic39 _ _ fact298 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1077 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic39 _ _ fact299 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1078 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic39 _ _ fact300 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1079 : ¬(CompactSpace (sp24)) :=
  propLogic39 _ _ fact301 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1080 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic39 _ _ fact302 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1081 : ¬(PrespectralSpace (sp24)) :=
  propLogic39 _ _ fact303 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1082 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic40 _ _ fact304 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1083 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic39 _ _ fact305 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1084 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h2238 : Nonempty (sp45) := condition315
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1085 : ¬(Finite (sp24)) :=
  propLogic39 _ _ fact307 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1086 : Countable (sp24) :=
  propLogic40 _ _ fact308 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1087 : ¬(FirstCountableTopology (sp24)) :=
  propLogic39 _ _ fact309 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1088 : ¬(SecondCountableTopology (sp24)) :=
  propLogic39 _ _ fact310 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1089 : BaireSpace (sp24) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1090 : T0Space (sp24) :=
  propLogic40 _ _ fact312 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1091 : TopologyByExample.TDSpace (sp50) :=
  propLogic33 _ _ Shared01.fact350 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1092 : TopologyByExample.PathPreconnectedSpace (sp50) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp61)))
private theorem fact1093 : PreconnectedSpace (sp50) :=
  propLogic1 _ _ fact1092 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp50)))
private theorem fact1094 : TopologyByExample.HasIsolatedPoint (sp50) :=
  propLogic29 _ («conditional_rule.closed-extension-isolated-point» (X := (sp61)))
private theorem fact1095 : ¬(Finite (sp50)) :=
  propLogic34 _ _ Shared01.fact326 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1096 : ¬(Subsingleton (sp50)) :=
  propLogic3 _ _ fact1095 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp50)))
private theorem fact1097 : ¬(T1Space (sp50)) :=
  propLogic4 _ _ _ _ fact1093 fact1094 fact1096 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp50)))
private theorem fact1098 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp50)) :=
  propLogic3 _ _ fact1097 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp50)))
private theorem fact1099 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic0 _ _ fact1098 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp50)))
private theorem fact1100 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic34 _ _ Shared01.fact355 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1101 : ¬(T2Space (sp50)) :=
  propLogic3 _ _ fact1100 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp50)))
private theorem fact1102 : TopologyByExample.DSpace (sp50) :=
  propLogic33 _ _ Shared01.fact324 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1103 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic33 _ _ Shared01.fact320 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1104 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic36 _ _ Shared01.fact290 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1105 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic98 _ _ _ Shared01.fact351 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1106 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic34 _ _ Shared01.fact294 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1107 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic34 _ _ Shared01.fact293 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1108 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic34 _ _ Shared01.fact321 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1109 : ¬(CompactSpace (sp50)) :=
  propLogic34 _ _ Shared01.fact301 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1110 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic34 _ _ Shared01.fact292 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1111 : ¬(PrespectralSpace (sp50)) :=
  propLogic34 _ _ Shared01.fact313 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1112 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic33 _ _ Shared01.fact310 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1113 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic34 _ _ Shared01.fact343 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1114 : ¬(SecondCountableTopology (sp50)) :=
  propLogic34 _ _ Shared01.fact353 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1115 : ¬(IndiscreteTopology (sp50)) :=
  propLogic0 _ _ fact1114 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp50)))
private theorem fact1116 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic12 _ _ _ fact1093 fact1115 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp50)))
private theorem fact1117 : Countable (sp50) :=
  propLogic33 _ _ Shared01.fact297 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1118 : ¬(FirstCountableTopology (sp50)) :=
  propLogic34 _ _ Shared01.fact330 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1119 : BaireSpace (sp50) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1120 : T0Space (sp50) :=
  propLogic33 _ _ Shared01.fact358 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1121 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic34 _ _ fact313 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1122 : ¬(T1Space (sp5)) :=
  propLogic3 _ _ fact1121 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp5)))
private theorem fact1123 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp5)) :=
  propLogic3 _ _ fact1122 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp5)))
private theorem fact1124 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic0 _ _ fact1123 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp5)))
private theorem fact1125 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp28)))
private theorem fact1126 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp28)) :=
  have _h2325 : Nonempty (sp45) := condition315
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp45)))
private theorem fact1127 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic36 _ _ fact1126 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp28)))
private theorem fact1128 : ¬(T2Space (sp5)) :=
  propLogic20 _ _ _ fact1125 fact1127 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1129 : TopologyByExample.DSpace (sp5) :=
  propLogic33 _ _ fact319 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1130 : TopologyByExample.WellFilteredSpace (sp5) :=
  propLogic33 _ _ fact320 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1131 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic34 _ _ fact321 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1132 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic36 _ _ fact322 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1133 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic98 _ _ _ fact323 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1134 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic34 _ _ fact324 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1135 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic34 _ _ fact325 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1136 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic34 _ _ fact326 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1137 : CompactSpace (sp5) :=
  propLogic33 _ _ fact327 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1138 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic34 _ _ fact328 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1139 : ¬(PrespectralSpace (sp5)) :=
  propLogic34 _ _ fact329 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1140 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic33 _ _ fact330 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1141 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic34 _ _ fact331 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1142 : LocallyPathConnectedSpace (sp5) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp28)))
private theorem fact1143 : LocallyConnectedSpace (sp5) :=
  propLogic1 _ _ fact1142 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp5)))
private theorem fact1144 : CountablyCompactSpace (sp28) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp45)))
private theorem fact1145 : CountablyCompactSpace (sp5) :=
  propLogic33 _ _ fact1144 («conditional_rule.closed-extension-countably-compact» (X := (sp28)))
private theorem fact1146 : ¬(FirstCountableTopology (sp5)) :=
  propLogic34 _ _ fact335 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1147 : ¬(PerfectlyNormalSpace (sp5)) :=
  propLogic12 _ _ _ fact1145 fact1146 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp5)))
private theorem fact1148 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic12 _ _ _ fact1143 fact1147 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp5)))
private theorem fact1149 : ¬(Finite (sp5)) :=
  propLogic34 _ _ fact333 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1150 : Countable (sp5) :=
  propLogic33 _ _ fact334 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1151 : ¬(SecondCountableTopology (sp5)) :=
  propLogic34 _ _ fact336 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1152 : BaireSpace (sp5) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1153 : T0Space (sp5) :=
  propLogic33 _ _ fact338 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1154 : TopologyByExample.TDSpace (sp30) :=
  propLogic33 _ _ Shared01.fact357 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact1155 : Countable (sp30) :=
  propLogic33 _ _ Shared01.fact323 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1156 : TopologyByExample.UltraconnectedSpace (sp51) :=
  propLogic29 _ («conditional_rule.open-extension-ultraconnected» (X := (sp61)))
private theorem fact1157 : TopologyByExample.UltraconnectedSpace (sp30) :=
  propLogic33 _ _ fact1156 («conditional_rule.closed-extension-ultraconnected» (X := (sp51)))
private theorem fact1158 : NormalSpace (sp30) :=
  propLogic1 _ _ fact1157 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp30)))
private theorem fact1159 : CountablyCompactSpace (sp51) :=
  propLogic29 _ («conditional_rule.open-extension-countably-compact» (X := (sp61)))
private theorem fact1160 : CountablyCompactSpace (sp30) :=
  propLogic33 _ _ fact1159 («conditional_rule.closed-extension-countably-compact» (X := (sp51)))
private theorem fact1161 : ¬(FirstCountableTopology (sp30)) :=
  propLogic34 _ _ Shared01.fact331 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1162 : ¬(PerfectlyNormalSpace (sp30)) :=
  propLogic12 _ _ _ fact1160 fact1161 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp30)))
private theorem fact1163 : ¬(T1Space (sp30)) :=
  propLogic4 _ _ _ _ fact1155 fact1158 fact1162 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp30)))
private theorem fact1164 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp30)) :=
  propLogic3 _ _ fact1163 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp30)))
private theorem fact1165 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic0 _ _ fact1164 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp30)))
private theorem fact1166 : TopologyByExample.PathPreconnectedSpace (sp30) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp51)))
private theorem fact1167 : TopologyByExample.PathPreconnectedSpace (sp51) :=
  propLogic29 _ («conditional_rule.open-extension-path-connected» (X := (sp61)))
private theorem fact1168 : ¬(Subsingleton (sp51)) :=
  propLogic3 _ _ Shared01.fact327 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp51)))
private theorem fact1169 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp51)) :=
  propLogic5 _ _ _ fact1167 fact1168 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp51)))
private theorem fact1170 : ¬(TopologyByExample.ArcConnectedSpace (sp30)) :=
  propLogic36 _ _ fact1169 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp51)))
private theorem fact1171 : ¬(T2Space (sp30)) :=
  propLogic20 _ _ _ fact1166 fact1170 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp30)))
private theorem fact1172 : TopologyByExample.DSpace (sp30) :=
  propLogic33 _ _ Shared01.fact325 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1173 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic33 _ _ Shared01.fact361 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1174 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic34 _ _ Shared01.fact356 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1175 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic36 _ _ Shared01.fact291 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1176 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic98 _ _ _ Shared01.fact352 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1177 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic34 _ _ Shared01.fact295 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1178 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic34 _ _ Shared01.fact307 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1179 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic34 _ _ Shared01.fact322 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1180 : CompactSpace (sp30) :=
  propLogic33 _ _ Shared01.fact312 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1181 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic34 _ _ Shared01.fact337 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1182 : ¬(PrespectralSpace (sp30)) :=
  propLogic34 _ _ Shared01.fact314 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1183 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic33 _ _ Shared01.fact311 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1184 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic34 _ _ Shared01.fact344 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1185 : LocallyPathConnectedSpace (sp30) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp51)))
private theorem fact1186 : LocallyConnectedSpace (sp30) :=
  propLogic1 _ _ fact1185 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp30)))
private theorem fact1187 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic12 _ _ _ fact1186 fact1162 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp30)))
private theorem fact1188 : ¬(Finite (sp30)) :=
  propLogic34 _ _ Shared01.fact327 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1189 : ¬(SecondCountableTopology (sp30)) :=
  propLogic34 _ _ Shared01.fact354 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1190 : BaireSpace (sp30) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1191 : T0Space (sp30) :=
  propLogic33 _ _ Shared01.fact359 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1192 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic39 _ _ fact339 («conditional_rule.closed-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1193 : Nonempty (sp62) := by
  have h2460 : Nonempty TopologyByExample.Telophase := condition353
  let : Nonempty TopologyByExample.Telophase := h2460
  have h2461 : Nonempty (WithDiscreteTopology ℝ) := condition354
  let : Nonempty (WithDiscreteTopology ℝ) := h2461
  have h2459 : Nonempty (sp62) := inferInstance
  exact h2459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1194 : Nonempty (sp34) := by
  have h2462 : Nonempty (sp62) := condition1193
  let : Nonempty (sp62) := h2462
  have h2458 : Nonempty (sp34) := inferInstance
  exact h2458
private theorem fact1195 : ¬(T1Space (sp11)) :=
  have _h2463 : Nonempty (sp34) := condition1194
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1196 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2466 : Nonempty (sp34) := condition1194
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1197 : ¬(T2Space (sp11)) :=
  have _h2469 : Nonempty (sp34) := condition1194
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1198 : TopologyByExample.DSpace (sp11) :=
  propLogic40 _ _ fact344 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1199 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic39 _ _ fact345 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1200 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic39 _ _ fact346 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1201 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic93 _ _ fact347 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1202 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic97 _ _ _ fact348 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1203 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic39 _ _ fact349 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1204 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic39 _ _ fact350 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1205 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic40 _ _ fact352 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1206 : ¬(CompactSpace (sp11)) :=
  propLogic39 _ _ fact356 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1207 : LocallyCompactSpace (sp11) :=
  propLogic40 _ _ fact358 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1208 : ¬(PrespectralSpace (sp11)) :=
  propLogic39 _ _ fact360 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1209 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic39 _ _ fact362 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1210 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic39 _ _ fact364 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1211 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2498 : Nonempty (sp34) := condition1194
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1212 : ¬(Finite (sp11)) :=
  propLogic39 _ _ fact366 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1213 : ¬(Countable (sp11)) :=
  propLogic39 _ _ fact368 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1214 : FirstCountableTopology (sp11) :=
  propLogic40 _ _ fact370 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1215 : ¬(SecondCountableTopology (sp11)) :=
  propLogic39 _ _ fact372 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1216 : BaireSpace (sp11) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1217 : T0Space (sp11) :=
  propLogic40 _ _ fact375 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1218 : TopologyByExample.TDSpace (sp62) :=
  propLogic46 _ _ _ Shared02.fact612 Shared03.fact126 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1219 : T1Space (sp62) :=
  propLogic46 _ _ _ Shared02.fact611 Shared03.fact117 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1220 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h2517 : Nonempty TopologyByExample.Telophase := condition353
  have _h2518 : Nonempty (WithDiscreteTopology ℝ) := condition354
  propLogic56 _ _ _ Shared01.fact1140 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1221 : ¬(T2Space (sp62)) :=
  have _h2521 : Nonempty TopologyByExample.Telophase := condition353
  have _h2522 : Nonempty (WithDiscreteTopology ℝ) := condition354
  propLogic48 _ _ _ Shared01.fact1142 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1222 : TopologyByExample.SoberSpace (sp62) :=
  propLogic46 _ _ _ Shared02.fact653 Shared03.fact124 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1223 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic2 _ _ fact1222 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp62)))
private theorem fact1224 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h2529 : Nonempty TopologyByExample.Telophase := condition353
  have _h2530 : Nonempty (WithDiscreteTopology ℝ) := condition354
  propLogic48 _ _ _ Shared02.fact606 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1225 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h2533 : Nonempty TopologyByExample.Telophase := condition353
  have _h2534 : Nonempty (WithDiscreteTopology ℝ) := condition354
  propLogic49 _ _ _ _ _ Shared02.fact634 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1226 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h2537 : Nonempty TopologyByExample.Telophase := condition353
  have _h2538 : Nonempty (WithDiscreteTopology ℝ) := condition354
  propLogic48 _ _ _ Shared02.fact605 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1227 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h2541 : Nonempty TopologyByExample.Telophase := condition353
  have _h2542 : Nonempty (WithDiscreteTopology ℝ) := condition354
  propLogic48 _ _ _ Shared02.fact613 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1228 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2545 : Nonempty TopologyByExample.Telophase := condition353
  have _h2546 : Nonempty (WithDiscreteTopology ℝ) := condition354
  propLogic48 _ _ _ Shared01.fact1144 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1229 : ¬(Finite (sp62)) :=
  have _h2549 : Nonempty TopologyByExample.Telophase := condition353
  have _h2550 : Nonempty (WithDiscreteTopology ℝ) := condition354
  propLogic42 _ _ _ Shared03.fact109 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1230 : BaireSpace (sp62) :=
  have _h2553 : Nonempty TopologyByExample.Telophase := condition353
  have _h2554 : Nonempty (WithDiscreteTopology ℝ) := condition354
  propLogic54 _ _ _ _ _ _ _ Shared02.fact643 Shared03.fact114 Shared03.fact127 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1231 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic64 _ _ _ Shared01.fact706 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1232 : ¬(T1Space (sp23)) :=
  propLogic61 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1233 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic61 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1234 : ¬(T2Space (sp23)) :=
  propLogic61 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1235 : TopologyByExample.DSpace (sp23) :=
  propLogic76 _ _ _ Shared01.fact223 Shared01.fact695 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1236 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic76 _ _ _ Shared01.fact254 Shared01.fact711 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1237 : TopologyByExample.SoberSpace (sp23) :=
  propLogic76 _ _ _ Shared01.fact242 Shared01.fact705 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1238 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic64 _ _ _ Shared01.fact675 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1239 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic64 _ _ _ Shared01.fact702 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1240 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic64 _ _ _ Shared01.fact678 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1241 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic64 _ _ _ Shared01.fact685 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1242 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic76 _ _ _ Shared01.fact220 Shared01.fact693 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1243 : CompactSpace (sp23) :=
  propLogic76 _ _ _ Shared01.fact211 Shared01.fact689 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1244 : LocallyCompactSpace (sp23) :=
  propLogic76 _ _ _ Shared01.fact233 Shared01.fact700 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1245 : ¬(PrespectralSpace (sp23)) :=
  propLogic64 _ _ _ Shared01.fact690 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1246 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic64 _ _ _ Shared01.fact687 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1247 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic61 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1248 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic61 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1249 : ¬(Finite (sp23)) :=
  propLogic61 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1250 : ¬(Countable (sp23)) :=
  propLogic61 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1251 : FirstCountableTopology (sp23) :=
  propLogic76 _ _ _ Shared01.fact227 Shared01.fact698 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1252 : ¬(SecondCountableTopology (sp23)) :=
  propLogic61 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1253 : BaireSpace (sp23) :=
  propLogic76 _ _ _ Shared01.fact205 Shared01.fact680 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1254 : T0Space (sp23) :=
  propLogic76 _ _ _ Shared01.fact247 Shared01.fact708 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1255 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic39 _ _ fact429 («conditional_rule.closed-extension-t-d» (X := (sp4)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1256 : Nonempty (sp40) := by
  have h2609 : Nonempty (sp59) := condition450
  let : Nonempty (sp59) := h2609
  have h2610 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2610
  have h2608 : Nonempty (sp40) := inferInstance
  exact h2608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1257 : Nonempty (sp4) := by
  have h2611 : Nonempty (sp40) := condition1256
  let : Nonempty (sp40) := h2611
  have h2607 : Nonempty (sp4) := inferInstance
  exact h2607
private theorem fact1258 : ¬(T1Space (sp0)) :=
  have _h2612 : Nonempty (sp4) := condition1257
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp4)))
private theorem fact1259 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2615 : Nonempty (sp4) := condition1257
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp4)))
private theorem fact1260 : ¬(T2Space (sp0)) :=
  have _h2618 : Nonempty (sp4) := condition1257
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp4)))
private theorem fact1261 : TopologyByExample.DSpace (sp0) :=
  propLogic40 _ _ fact434 («conditional_rule.closed-extension-d-space» (X := (sp4)))
private theorem fact1262 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic39 _ _ fact435 («conditional_rule.closed-extension-well-filtered» (X := (sp4)))
private theorem fact1263 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic39 _ _ fact436 («conditional_rule.closed-extension-sober» (X := (sp4)))
private theorem fact1264 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic93 _ _ fact437 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp4)))
private theorem fact1265 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic97 _ _ _ fact438 («conditional_rule.closed-extension-scott» (X := (sp4)))
private theorem fact1266 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic39 _ _ fact439 («conditional_rule.closed-extension-b-space» (X := (sp4)))
private theorem fact1267 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic39 _ _ fact440 («conditional_rule.closed-extension-c-space» (X := (sp4)))
private theorem fact1268 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic40 _ _ fact442 («conditional_rule.closed-extension-core-compact» (X := (sp4)))
private theorem fact1269 : CompactSpace (sp0) :=
  propLogic40 _ _ fact444 («conditional_rule.closed-extension-compact» (X := (sp4)))
private theorem fact1270 : LocallyCompactSpace (sp0) :=
  propLogic40 _ _ fact446 («conditional_rule.closed-extension-locally-compact» (X := (sp4)))
private theorem fact1271 : PrespectralSpace (sp0) :=
  propLogic40 _ _ fact448 («conditional_rule.closed-extension-compact-open-basis» (X := (sp4)))
private theorem fact1272 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic39 _ _ fact453 («conditional_rule.closed-extension-coherent» (X := (sp4)))
private theorem fact1273 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic39 _ _ fact455 («conditional_rule.closed-extension-noetherian» (X := (sp4)))
private theorem fact1274 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2647 : Nonempty (sp4) := condition1257
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp4)))
private theorem fact1275 : ¬(Finite (sp0)) :=
  propLogic39 _ _ fact457 («conditional_rule.closed-extension-finite» (X := (sp4)))
private theorem fact1276 : ¬(Countable (sp0)) :=
  propLogic39 _ _ fact459 («conditional_rule.closed-extension-countable» (X := (sp4)))
private theorem fact1277 : FirstCountableTopology (sp0) :=
  propLogic40 _ _ fact461 («conditional_rule.closed-extension-first-countable» (X := (sp4)))
private theorem fact1278 : ¬(SecondCountableTopology (sp0)) :=
  propLogic39 _ _ fact463 («conditional_rule.closed-extension-second-countable» (X := (sp4)))
private theorem fact1279 : BaireSpace (sp0) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp4)))
private theorem fact1280 : T0Space (sp0) :=
  propLogic40 _ _ fact466 («conditional_rule.closed-extension-t0» (X := (sp4)))
private theorem fact1281 : TopologyByExample.TDSpace (sp6) :=
  propLogic40 _ _ fact467 («conditional_rule.closed-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1282 : Nonempty (sp29) := by
  have h2665 : Nonempty (sp59) := condition450
  let : Nonempty (sp59) := h2665
  have h2664 : Nonempty (sp29) := inferInstance
  exact h2664
private theorem fact1283 : ¬(T1Space (sp6)) :=
  have _h2666 : Nonempty (sp29) := condition1282
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1284 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2669 : Nonempty (sp29) := condition1282
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1285 : ¬(T2Space (sp6)) :=
  have _h2672 : Nonempty (sp29) := condition1282
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1286 : TopologyByExample.DSpace (sp6) :=
  propLogic40 _ _ fact471 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1287 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic39 _ _ fact472 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1288 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic39 _ _ fact473 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1289 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic93 _ _ fact474 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1290 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic97 _ _ _ fact475 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1291 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic39 _ _ fact476 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1292 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic39 _ _ fact477 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1293 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic40 _ _ fact478 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1294 : CompactSpace (sp6) :=
  propLogic40 _ _ fact479 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1295 : LocallyCompactSpace (sp6) :=
  propLogic40 _ _ fact480 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1296 : PrespectralSpace (sp6) :=
  propLogic40 _ _ fact481 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1297 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic39 _ _ fact482 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1298 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic39 _ _ fact483 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1299 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2701 : Nonempty (sp29) := condition1282
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1300 : ¬(Finite (sp6)) :=
  propLogic39 _ _ fact485 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1301 : ¬(Countable (sp6)) :=
  propLogic39 _ _ fact486 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1302 : FirstCountableTopology (sp6) :=
  propLogic40 _ _ fact487 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1303 : ¬(SecondCountableTopology (sp6)) :=
  propLogic39 _ _ fact488 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1304 : BaireSpace (sp6) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1305 : T0Space (sp6) :=
  propLogic40 _ _ fact490 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1306 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic74 _ _ _ Shared02.fact338 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1307 : ¬(T1Space (sp16)) :=
  propLogic75 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1308 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic75 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1309 : ¬(T2Space (sp16)) :=
  propLogic75 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1310 : TopologyByExample.DSpace (sp16) :=
  propLogic73 _ _ _ Shared01.fact223 Shared02.fact326 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1311 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic73 _ _ _ Shared01.fact254 Shared02.fact342 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1312 : TopologyByExample.SoberSpace (sp16) :=
  propLogic73 _ _ _ Shared01.fact242 Shared02.fact336 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1313 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic74 _ _ _ Shared02.fact297 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1314 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic74 _ _ _ Shared02.fact335 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1315 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic74 _ _ _ Shared02.fact300 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1316 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic74 _ _ _ Shared02.fact313 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1317 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic73 _ _ _ Shared01.fact220 Shared02.fact324 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1318 : CompactSpace (sp16) :=
  propLogic73 _ _ _ Shared01.fact211 Shared02.fact319 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1319 : LocallyCompactSpace (sp16) :=
  propLogic73 _ _ _ Shared01.fact233 Shared02.fact333 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1320 : PrespectralSpace (sp16) :=
  propLogic73 _ _ _ Shared01.fact215 Shared02.fact321 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1321 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic74 _ _ _ Shared02.fact315 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1322 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic75 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1323 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic75 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1324 : ¬(Finite (sp16)) :=
  propLogic75 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1325 : ¬(Countable (sp16)) :=
  propLogic75 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1326 : FirstCountableTopology (sp16) :=
  propLogic73 _ _ _ Shared01.fact227 Shared02.fact332 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1327 : ¬(SecondCountableTopology (sp16)) :=
  propLogic75 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1328 : BaireSpace (sp16) :=
  propLogic73 _ _ _ Shared01.fact205 Shared02.fact312 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1329 : T0Space (sp16) :=
  propLogic73 _ _ _ Shared01.fact247 Shared02.fact341 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1330 : TopologyByExample.TDSpace (sp40) :=
  propLogic62 _ _ _ Shared01.fact246 Shared03.fact608 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1331 : ¬(T1Space (sp40)) :=
  have _h2766 : Nonempty (sp59) := condition450
  have _h2767 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic61 _ _ _ Shared01.fact248 («conditional_rule.product-t1» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1332 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h2770 : Nonempty (sp59) := condition450
  have _h2771 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic63 _ _ _ Shared03.fact599 («conditional_rule.product-kc-space-factors» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1333 : ¬(T2Space (sp40)) :=
  have _h2774 : Nonempty (sp59) := condition450
  have _h2775 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact613 («conditional_rule.product-t2» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1334 : TopologyByExample.SoberSpace (sp40) :=
  propLogic62 _ _ _ Shared01.fact242 Shared03.fact651 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1335 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic2 _ _ fact1334 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp40)))
private theorem fact1336 : ¬(AlexandrovDiscrete (sp40)) :=
  have _h2782 : Nonempty (sp59) := condition450
  have _h2783 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact565 («conditional_rule.product-alexandrov» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1337 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  have _h2786 : Nonempty (sp59) := condition450
  have _h2787 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic86 _ _ _ _ _ Shared03.fact604 («conditional_rule.product-scott-transfers» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1338 : ¬(TopologyByExample.BSpace (sp40)) :=
  have _h2790 : Nonempty (sp59) := condition450
  have _h2791 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact569 («conditional_rule.product-b-space» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1339 : ¬(TopologyByExample.CSpace (sp40)) :=
  have _h2794 : Nonempty (sp59) := condition450
  have _h2795 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact568 («conditional_rule.product-c-space» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1340 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h2798 : Nonempty (sp59) := condition450
  have _h2799 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact563 («conditional_rule.product-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1341 : ¬(Finite (sp40)) :=
  have _h2802 : Nonempty (sp59) := condition450
  have _h2803 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic64 _ _ _ Shared03.fact594 («conditional_rule.product-finite» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1342 : BaireSpace (sp40) :=
  have _h2806 : Nonempty (sp59) := condition450
  have _h2807 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition451
  propLogic59 _ _ _ _ _ _ _ Shared01.fact205 Shared03.fact587 Shared03.fact652 («conditional_rule.product-baire-transfers» (X := (sp59)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1343 : TopologyByExample.TDSpace (sp56) :=
  propLogic76 _ _ _ fact494 Shared03.fact608 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1344 : T1Space (sp56) :=
  propLogic76 _ _ _ fact493 Shared03.fact562 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1345 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic64 _ _ _ Shared03.fact599 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1346 : ¬(T2Space (sp56)) :=
  propLogic64 _ _ _ Shared03.fact613 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1347 : TopologyByExample.DSpace (sp56) :=
  propLogic76 _ _ _ fact499 Shared03.fact592 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1348 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact809 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1349 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic76 _ _ _ fact1348 Shared03.fact652 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1350 : TopologyByExample.SoberSpace (sp56) :=
  propLogic76 _ _ _ fact529 Shared03.fact651 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1351 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic64 _ _ _ Shared03.fact565 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1352 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic64 _ _ _ Shared03.fact604 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1353 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic64 _ _ _ Shared03.fact569 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1354 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic64 _ _ _ Shared03.fact568 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1355 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic76 _ _ _ fact520 Shared03.fact588 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1356 : CompactSpace (sp56) :=
  propLogic76 _ _ _ fact516 Shared03.fact580 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1357 : LocallyCompactSpace (sp56) :=
  propLogic76 _ _ _ fact519 Shared03.fact587 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1358 : PrespectralSpace (sp56) :=
  propLogic76 _ _ _ fact526 Shared03.fact583 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1359 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic64 _ _ _ Shared03.fact577 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1360 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic64 _ _ _ Shared03.fact602 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1361 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic64 _ _ _ Shared03.fact563 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1362 : ¬(Finite (sp56)) :=
  propLogic64 _ _ _ Shared03.fact594 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1363 : ¬(Countable (sp56)) :=
  propLogic64 _ _ _ Shared03.fact590 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1364 : FirstCountableTopology (sp56) :=
  propLogic76 _ _ _ fact530 Shared03.fact597 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1365 : ¬(SecondCountableTopology (sp56)) :=
  propLogic61 _ _ _ fact504 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1366 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic2 _ _ fact516 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1367 : BaireSpace TopologyByExample.DoubleArrow :=
  propLogic46 _ _ _ fact1366 fact518 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1368 : BaireSpace (sp56) :=
  propLogic76 _ _ _ fact1367 Shared02.fact305 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1369 : T0Space (sp56) :=
  propLogic76 _ _ _ fact541 Shared03.fact610 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1370 : ¬(T1Space (sp38)) :=
  have _h2865 : Nonempty (sp59) := condition450
  have _h2866 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic61 _ _ _ Shared01.fact248 («conditional_rule.product-t1» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1371 : ¬(T1Space (sp9)) :=
  propLogic74 _ _ _ fact1370 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1372 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h2871 : Nonempty (sp59) := condition450
  have _h2872 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic100 _ _ _ Shared01.fact232 («conditional_rule.product-kc-space-factors» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1373 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic74 _ _ _ fact1372 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1374 : ¬(T2Space (sp38)) :=
  have _h2877 : Nonempty (sp59) := condition450
  have _h2878 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic61 _ _ _ Shared01.fact250 («conditional_rule.product-t2» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1375 : ¬(T2Space (sp9)) :=
  propLogic74 _ _ _ fact1374 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1376 : TopologyByExample.DSpace (sp9) :=
  propLogic73 _ _ _ Shared00.fact1131 fact554 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1377 : TopologyByExample.SoberSpace (sp38) :=
  propLogic62 _ _ _ Shared01.fact242 Shared02.fact169 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1378 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic2 _ _ fact1377 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp38)))
private theorem fact1379 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic73 _ _ _ Shared03.fact542 fact1378 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1380 : TopologyByExample.SoberSpace (sp9) :=
  propLogic73 _ _ _ Shared03.fact541 fact1377 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1381 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h2893 : Nonempty (sp59) := condition450
  have _h2894 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic61 _ _ _ Shared01.fact261 («conditional_rule.product-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1382 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic74 _ _ _ fact1381 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1383 : ¬(Finite (sp38)) :=
  have _h2899 : Nonempty (sp59) := condition450
  have _h2900 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic61 _ _ _ Shared01.fact225 («conditional_rule.product-finite» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1384 : ¬(Finite (sp9)) :=
  propLogic74 _ _ _ fact1383 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1385 : BaireSpace (sp38) :=
  have _h2905 : Nonempty (sp59) := condition450
  have _h2906 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition574
  propLogic59 _ _ _ _ _ _ _ Shared01.fact205 Shared02.fact160 Shared02.fact175 («conditional_rule.product-baire-transfers» (X := (sp59)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1386 : BaireSpace (sp9) :=
  propLogic73 _ _ _ Shared03.fact1028 fact1385 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp38)))
private theorem fact1387 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic64 _ _ _ Shared03.fact809 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1388 : ¬(T1Space (sp21)) :=
  propLogic61 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1389 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic61 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1390 : ¬(T2Space (sp21)) :=
  propLogic61 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1391 : TopologyByExample.DSpace (sp21) :=
  propLogic76 _ _ _ Shared01.fact223 Shared03.fact796 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1392 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic76 _ _ _ Shared01.fact254 Shared03.fact815 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1393 : TopologyByExample.SoberSpace (sp21) :=
  propLogic76 _ _ _ Shared01.fact242 Shared03.fact808 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1394 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic64 _ _ _ Shared03.fact786 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1395 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic76 _ _ _ Shared01.fact237 Shared03.fact805 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1396 : TopologyByExample.BSpace (sp21) :=
  propLogic76 _ _ _ Shared01.fact200 Shared03.fact787 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1397 : TopologyByExample.CSpace (sp21) :=
  propLogic76 _ _ _ Shared01.fact208 Shared03.fact789 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1398 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic76 _ _ _ Shared01.fact220 Shared03.fact794 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1399 : CompactSpace (sp21) :=
  propLogic76 _ _ _ Shared01.fact211 Shared03.fact792 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1400 : LocallyCompactSpace (sp21) :=
  propLogic76 _ _ _ Shared01.fact233 Shared03.fact802 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1401 : PrespectralSpace (sp21) :=
  propLogic76 _ _ _ Shared01.fact215 Shared03.fact793 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1402 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic64 _ _ _ Shared03.fact790 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1403 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic61 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1404 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic61 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1405 : ¬(Finite (sp21)) :=
  propLogic61 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1406 : ¬(Countable (sp21)) :=
  propLogic61 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1407 : FirstCountableTopology (sp21) :=
  propLogic76 _ _ _ Shared01.fact227 Shared03.fact799 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1408 : ¬(SecondCountableTopology (sp21)) :=
  propLogic61 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1409 : BaireSpace (sp21) :=
  propLogic76 _ _ _ Shared01.fact205 Shared03.fact788 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1410 : T0Space (sp21) :=
  propLogic76 _ _ _ Shared01.fact247 Shared03.fact810 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1411 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic74 _ _ _ Shared03.fact559 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1412 : ¬(T1Space (sp7)) :=
  propLogic75 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1413 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic75 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1414 : ¬(T2Space (sp7)) :=
  propLogic75 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1415 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic74 _ _ _ Shared03.fact552 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1416 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic74 _ _ _ Shared03.fact561 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1417 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic74 _ _ _ Shared03.fact558 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1418 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic74 _ _ _ Shared03.fact534 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1419 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic74 _ _ _ Shared03.fact557 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1420 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic74 _ _ _ Shared03.fact537 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1421 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic74 _ _ _ Shared03.fact544 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1422 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic73 _ _ _ Shared01.fact220 Shared03.fact551 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1423 : CompactSpace (sp7) :=
  propLogic73 _ _ _ Shared01.fact211 Shared03.fact548 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1424 : LocallyCompactSpace (sp7) :=
  propLogic73 _ _ _ Shared01.fact233 Shared03.fact556 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1425 : PrespectralSpace (sp7) :=
  propLogic73 _ _ _ Shared01.fact215 Shared03.fact549 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1426 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic73 _ _ _ Shared01.fact209 Shared03.fact546 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1427 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic75 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1428 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic75 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1429 : ¬(Finite (sp7)) :=
  propLogic75 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1430 : ¬(Countable (sp7)) :=
  propLogic75 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1431 : FirstCountableTopology (sp7) :=
  propLogic73 _ _ _ Shared01.fact227 Shared03.fact555 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1432 : ¬(SecondCountableTopology (sp7)) :=
  propLogic75 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1433 : BaireSpace (sp7) :=
  propLogic73 _ _ _ Shared01.fact205 Shared03.fact543 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1434 : T0Space (sp7) :=
  propLogic73 _ _ _ Shared01.fact247 Shared03.fact560 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1435 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic39 _ _ fact746 («conditional_rule.closed-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1436 : Nonempty (sp31) := by
  have h3009 : Nonempty (sp59) := condition450
  let : Nonempty (sp59) := h3009
  have h3008 : Nonempty (sp31) := inferInstance
  exact h3008
private theorem fact1437 : ¬(T1Space (sp8)) :=
  have _h3010 : Nonempty (sp31) := condition1436
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1438 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h3013 : Nonempty (sp31) := condition1436
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1439 : ¬(T2Space (sp8)) :=
  have _h3016 : Nonempty (sp31) := condition1436
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1440 : TopologyByExample.DSpace (sp8) :=
  propLogic40 _ _ fact750 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1441 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic39 _ _ fact751 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1442 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic39 _ _ fact752 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1443 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic93 _ _ fact753 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1444 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic97 _ _ _ fact754 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1445 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic39 _ _ fact755 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1446 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic39 _ _ fact756 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1447 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic40 _ _ fact757 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1448 : CompactSpace (sp8) :=
  propLogic40 _ _ fact758 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1449 : LocallyCompactSpace (sp8) :=
  propLogic40 _ _ fact759 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1450 : PrespectralSpace (sp8) :=
  propLogic40 _ _ fact760 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1451 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic40 _ _ fact761 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1452 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic39 _ _ fact762 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1453 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h3045 : Nonempty (sp31) := condition1436
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1454 : ¬(Finite (sp8)) :=
  propLogic39 _ _ fact764 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1455 : ¬(Countable (sp8)) :=
  propLogic39 _ _ fact765 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1456 : FirstCountableTopology (sp8) :=
  propLogic40 _ _ fact766 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1457 : ¬(SecondCountableTopology (sp8)) :=
  propLogic39 _ _ fact767 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1458 : BaireSpace (sp8) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1459 : T0Space (sp8) :=
  propLogic40 _ _ fact769 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1460 : TopologyByExample.TDSpace (sp33) :=
  propLogic40 _ _ fact770 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1461 : Nonempty (sp52) := by
  have h3063 : Nonempty (sp59) := condition450
  let : Nonempty (sp59) := h3063
  have h3062 : Nonempty (sp52) := inferInstance
  exact h3062
private theorem fact1462 : ¬(T1Space (sp33)) :=
  have _h3064 : Nonempty (sp52) := condition1461
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1463 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h3067 : Nonempty (sp52) := condition1461
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1464 : ¬(T2Space (sp33)) :=
  have _h3070 : Nonempty (sp52) := condition1461
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1465 : TopologyByExample.DSpace (sp33) :=
  propLogic40 _ _ fact774 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1466 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic39 _ _ fact775 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1467 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic39 _ _ fact776 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1468 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic93 _ _ fact777 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1469 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic97 _ _ _ fact778 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1470 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic39 _ _ fact779 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1471 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic39 _ _ fact780 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1472 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic40 _ _ fact781 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1473 : CompactSpace (sp33) :=
  propLogic40 _ _ fact782 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1474 : LocallyCompactSpace (sp33) :=
  propLogic40 _ _ fact783 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1475 : PrespectralSpace (sp33) :=
  propLogic40 _ _ fact784 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1476 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic40 _ _ fact785 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1477 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic39 _ _ fact786 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1478 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h3099 : Nonempty (sp52) := condition1461
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1479 : ¬(Finite (sp33)) :=
  propLogic39 _ _ fact788 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1480 : ¬(Countable (sp33)) :=
  propLogic39 _ _ fact789 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1481 : FirstCountableTopology (sp33) :=
  propLogic40 _ _ fact790 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1482 : ¬(SecondCountableTopology (sp33)) :=
  propLogic39 _ _ fact791 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1483 : BaireSpace (sp33) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1484 : T0Space (sp33) :=
  propLogic40 _ _ fact793 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1485 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic64 _ _ _ Shared03.fact1045 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1486 : ¬(T1Space (sp14)) :=
  propLogic61 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1487 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic61 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1488 : ¬(T2Space (sp14)) :=
  propLogic61 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1489 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic64 _ _ _ Shared03.fact1036 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1490 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic64 _ _ _ Shared03.fact1049 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1491 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic64 _ _ _ Shared03.fact1044 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1492 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic64 _ _ _ Shared03.fact1026 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1493 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic76 _ _ _ Shared01.fact237 Shared03.fact1042 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1494 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic64 _ _ _ Shared03.fact1027 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1495 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic64 _ _ _ Shared03.fact1030 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1496 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic76 _ _ _ Shared01.fact220 Shared03.fact1035 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1497 : CompactSpace (sp14) :=
  propLogic76 _ _ _ Shared01.fact211 Shared03.fact1033 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1498 : LocallyCompactSpace (sp14) :=
  propLogic76 _ _ _ Shared01.fact233 Shared03.fact1040 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1499 : PrespectralSpace (sp14) :=
  propLogic76 _ _ _ Shared01.fact215 Shared03.fact1034 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1500 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic76 _ _ _ Shared01.fact209 Shared03.fact1032 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1501 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic61 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1502 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic61 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1503 : ¬(Finite (sp14)) :=
  propLogic61 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1504 : ¬(Countable (sp14)) :=
  propLogic61 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1505 : FirstCountableTopology (sp14) :=
  propLogic76 _ _ _ Shared01.fact227 Shared03.fact1038 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1506 : ¬(SecondCountableTopology (sp14)) :=
  propLogic61 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1507 : BaireSpace (sp14) :=
  propLogic76 _ _ _ Shared01.fact205 Shared03.fact1029 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1508 : T0Space (sp14) :=
  propLogic76 _ _ _ Shared01.fact247 Shared03.fact1046 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1509 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic42 _ _ _ Shared03.fact531 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1510 : ¬(T1Space (sp39)) :=
  propLogic48 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1511 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic48 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1512 : ¬(T2Space (sp39)) :=
  propLogic48 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1513 : TopologyByExample.DSpace (sp39) :=
  propLogic72 _ _ _ Shared01.fact223 Shared00.fact1131 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1514 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic72 _ _ _ Shared01.fact254 Shared03.fact542 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1515 : TopologyByExample.SoberSpace (sp39) :=
  propLogic72 _ _ _ Shared01.fact242 Shared03.fact541 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1516 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic42 _ _ _ Shared03.fact532 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1517 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic72 _ _ _ Shared01.fact237 Shared03.fact1041 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1518 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic42 _ _ _ Shared03.fact536 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1519 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic42 _ _ _ Shared03.fact535 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1520 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic72 _ _ _ Shared01.fact220 Shared03.fact550 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1521 : CompactSpace (sp39) :=
  propLogic72 _ _ _ Shared01.fact211 Shared03.fact547 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1522 : LocallyCompactSpace (sp39) :=
  propLogic72 _ _ _ Shared01.fact233 Shared03.fact540 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1523 : PrespectralSpace (sp39) :=
  propLogic72 _ _ _ Shared01.fact215 Shared03.fact539 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1524 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic72 _ _ _ Shared01.fact209 Shared03.fact1031 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1525 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic48 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1526 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic48 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1527 : ¬(Finite (sp39)) :=
  propLogic48 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1528 : ¬(Countable (sp39)) :=
  propLogic48 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1529 : FirstCountableTopology (sp39) :=
  propLogic72 _ _ _ Shared01.fact227 Shared03.fact554 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1530 : ¬(SecondCountableTopology (sp39)) :=
  propLogic48 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1531 : BaireSpace (sp39) :=
  propLogic72 _ _ _ Shared01.fact205 Shared03.fact1028 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1532 : T0Space (sp39) :=
  propLogic72 _ _ _ Shared01.fact247 Shared03.fact530 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1533 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic74 _ _ _ Shared03.fact516 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1534 : ¬(T1Space (sp10)) :=
  propLogic75 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1535 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic75 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1536 : ¬(T2Space (sp10)) :=
  propLogic75 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1537 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic74 _ _ _ Shared03.fact497 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1538 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic74 _ _ _ Shared03.fact522 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1539 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic74 _ _ _ Shared03.fact515 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1540 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic74 _ _ _ Shared03.fact465 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1541 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic74 _ _ _ Shared03.fact511 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1542 : TopologyByExample.BSpace (sp10) :=
  propLogic73 _ _ _ Shared01.fact200 Shared03.fact469 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1543 : TopologyByExample.CSpace (sp10) :=
  propLogic73 _ _ _ Shared01.fact208 Shared03.fact478 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1544 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic73 _ _ _ Shared01.fact220 Shared03.fact492 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1545 : CompactSpace (sp10) :=
  propLogic73 _ _ _ Shared01.fact211 Shared03.fact485 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1546 : LocallyCompactSpace (sp10) :=
  propLogic73 _ _ _ Shared01.fact233 Shared03.fact510 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1547 : PrespectralSpace (sp10) :=
  propLogic73 _ _ _ Shared01.fact215 Shared03.fact488 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1548 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic73 _ _ _ Shared01.fact209 Shared03.fact482 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1549 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic75 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1550 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic75 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1551 : ¬(Finite (sp10)) :=
  propLogic75 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1552 : ¬(Countable (sp10)) :=
  propLogic75 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1553 : FirstCountableTopology (sp10) :=
  propLogic73 _ _ _ Shared01.fact227 Shared03.fact505 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1554 : ¬(SecondCountableTopology (sp10)) :=
  propLogic75 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1555 : BaireSpace (sp10) :=
  propLogic73 _ _ _ Shared01.fact205 Shared03.fact476 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1556 : T0Space (sp10) :=
  propLogic73 _ _ _ Shared01.fact247 Shared03.fact517 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1557 : TopologyByExample.TDSpace (sp36) :=
  propLogic76 _ _ _ Shared01.fact246 Shared02.fact451 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1558 : ¬(T1Space (sp36)) :=
  propLogic64 _ _ _ Shared03.fact518 («conditional_rule.sum-t1» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1559 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic64 _ _ _ Shared03.fact508 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1560 : ¬(T2Space (sp36)) :=
  propLogic64 _ _ _ Shared03.fact520 («conditional_rule.sum-t2» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1561 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic64 _ _ _ Shared03.fact496 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1562 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic64 _ _ _ Shared03.fact507 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1563 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic64 _ _ _ Shared03.fact514 («conditional_rule.sum-sober» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1564 : AlexandrovDiscrete (sp36) :=
  propLogic76 _ _ _ fact628 Shared03.fact466 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1565 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic64 _ _ _ Shared03.fact498 («conditional_rule.sum-scott» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1566 : TopologyByExample.BSpace (sp36) :=
  propLogic76 _ _ _ Shared01.fact200 Shared03.fact467 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1567 : TopologyByExample.CSpace (sp36) :=
  propLogic76 _ _ _ Shared01.fact208 Shared03.fact477 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1568 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic76 _ _ _ Shared01.fact220 Shared03.fact490 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1569 : CompactSpace (sp36) :=
  propLogic76 _ _ _ Shared01.fact211 Shared03.fact483 («conditional_rule.sum-compact» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1570 : LocallyCompactSpace (sp36) :=
  propLogic76 _ _ _ Shared01.fact233 Shared03.fact489 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1571 : PrespectralSpace (sp36) :=
  propLogic76 _ _ _ Shared01.fact215 Shared03.fact486 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1572 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic76 _ _ _ Shared01.fact209 Shared01.fact131 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1573 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic61 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1574 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic64 _ _ _ Shared03.fact528 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1575 : ¬(Finite (sp36)) :=
  propLogic64 _ _ _ Shared03.fact499 («conditional_rule.sum-finite» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1576 : ¬(Countable (sp36)) :=
  propLogic64 _ _ _ Shared03.fact494 («conditional_rule.sum-countable» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1577 : FirstCountableTopology (sp36) :=
  propLogic76 _ _ _ Shared01.fact227 Shared03.fact501 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1578 : ¬(SecondCountableTopology (sp36)) :=
  propLogic64 _ _ _ Shared03.fact512 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1579 : BaireSpace (sp36) :=
  propLogic76 _ _ _ Shared01.fact205 Shared03.fact470 («conditional_rule.sum-baire» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1580 : T0Space (sp36) :=
  propLogic76 _ _ _ Shared01.fact247 Shared03.fact506 («conditional_rule.sum-t0» (X := (sp59)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1581 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic64 _ _ _ Shared03.fact461 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1582 : ¬(T1Space (sp43)) :=
  propLogic61 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1583 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1584 : ¬(T2Space (sp43)) :=
  propLogic61 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1585 : TopologyByExample.DSpace (sp43) :=
  propLogic76 _ _ _ Shared01.fact223 Shared03.fact473 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1586 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic76 _ _ _ Shared01.fact254 Shared03.fact475 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1587 : TopologyByExample.SoberSpace (sp43) :=
  propLogic76 _ _ _ Shared01.fact242 Shared03.fact474 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1588 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic64 _ _ _ Shared03.fact462 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1589 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic76 _ _ _ Shared01.fact237 Shared03.fact976 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1590 : TopologyByExample.BSpace (sp43) :=
  propLogic76 _ _ _ Shared01.fact200 Shared03.fact468 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1591 : TopologyByExample.CSpace (sp43) :=
  propLogic76 _ _ _ Shared01.fact208 Shared03.fact471 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1592 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic76 _ _ _ Shared01.fact220 Shared03.fact491 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1593 : CompactSpace (sp43) :=
  propLogic76 _ _ _ Shared01.fact211 Shared03.fact484 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1594 : LocallyCompactSpace (sp43) :=
  propLogic76 _ _ _ Shared01.fact233 Shared03.fact472 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1595 : PrespectralSpace (sp43) :=
  propLogic76 _ _ _ Shared01.fact215 Shared03.fact487 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1596 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic76 _ _ _ Shared01.fact209 Shared03.fact965 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1597 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1598 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic61 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1599 : ¬(Finite (sp43)) :=
  propLogic61 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1600 : ¬(Countable (sp43)) :=
  propLogic61 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1601 : FirstCountableTopology (sp43) :=
  propLogic76 _ _ _ Shared01.fact227 Shared03.fact504 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1602 : ¬(SecondCountableTopology (sp43)) :=
  propLogic61 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1603 : BaireSpace (sp43) :=
  propLogic76 _ _ _ Shared01.fact205 Shared02.fact864 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1604 : T0Space (sp43) :=
  propLogic76 _ _ _ Shared01.fact247 Shared03.fact460 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1605 : TopologyByExample.TDSpace (sp41) :=
  propLogic76 _ _ _ Shared01.fact246 Shared03.fact279 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1606 : ¬(T1Space (sp41)) :=
  propLogic61 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1607 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1608 : ¬(T2Space (sp41)) :=
  propLogic61 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1609 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic64 _ _ _ Shared03.fact270 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1610 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic64 _ _ _ Shared03.fact277 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1611 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic64 _ _ _ Shared03.fact278 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1612 : AlexandrovDiscrete (sp41) :=
  propLogic76 _ _ _ fact628 Shared03.fact259 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1613 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic76 _ _ _ Shared01.fact237 Shared03.fact274 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1614 : TopologyByExample.BSpace (sp41) :=
  propLogic76 _ _ _ Shared01.fact200 Shared03.fact260 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1615 : TopologyByExample.CSpace (sp41) :=
  propLogic76 _ _ _ Shared01.fact208 Shared03.fact262 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1616 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic76 _ _ _ Shared01.fact220 Shared03.fact268 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1617 : CompactSpace (sp41) :=
  propLogic76 _ _ _ Shared01.fact211 Shared03.fact265 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1618 : LocallyCompactSpace (sp41) :=
  propLogic76 _ _ _ Shared01.fact233 Shared03.fact267 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1619 : PrespectralSpace (sp41) :=
  propLogic76 _ _ _ Shared01.fact215 Shared03.fact266 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1620 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic76 _ _ _ Shared01.fact209 Shared03.fact264 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1621 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1622 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1623 : ¬(Finite (sp41)) :=
  propLogic61 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1624 : ¬(Countable (sp41)) :=
  propLogic61 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1625 : FirstCountableTopology (sp41) :=
  propLogic76 _ _ _ Shared01.fact227 Shared03.fact272 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1626 : ¬(SecondCountableTopology (sp41)) :=
  propLogic61 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1627 : BaireSpace (sp41) :=
  propLogic76 _ _ _ Shared01.fact205 Shared03.fact261 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1628 : T0Space (sp41) :=
  propLogic76 _ _ _ Shared01.fact247 Shared03.fact276 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1629 : TopologyByExample.DSpace Bool :=
  propLogic1 _ _ Shared03.fact155 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Bool)))
private theorem fact1630 : TopologyByExample.CoherentSpace Bool :=
  propLogic1 _ _ Shared03.fact136 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Bool)))
private theorem fact1631 : Countable Bool :=
  propLogic1 _ _ Shared03.fact128 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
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
-- 11101100000000010000000: sum(plane, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32823 : Nat).testBit i.val) :=
  Core.mk_realises 32823 (dec_true fact56) (dec_true fact57) (dec_true fact58) (dec_false fact59) (dec_true fact60) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32823 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact79, realises67⟩
-- 11001110000000010000000: sum(erdos-space, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (32883 : Nat).testBit i.val) :=
  Core.mk_realises 32883 (dec_true fact80) (dec_true fact81) (dec_false fact82) (dec_false fact83) (dec_true fact84) (dec_true fact85) (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_true fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32883 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact103, realises70⟩
-- 10001100000010010000000: open-extension(sum(plane, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact104, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36913 : Nat).testBit i.val) :=
  Core.mk_realises 36913 (dec_true fact104) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true fact111) (dec_true fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_true fact119) (dec_false fact120) (dec_false fact121) (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact130, realises82⟩
-- 11001110000010010000000: sum(opc-arens-fort, one-point-compactification(erdos-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) := ⟨fact133, fact134, fact135, fact137, fact139, fact141, fact143, fact150, fact152, fact156, fact157, fact159, fact161, fact162, fact164, fact166, fact168, fact170, fact172, fact174, fact178, fact180, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) = (fun i ↦ (36979 : Nat).testBit i.val) :=
  Core.mk_realises 36979 (dec_true fact133) (dec_true fact134) (dec_false fact135) (dec_false fact137) (dec_true fact139) (dec_true fact141) (dec_true fact143) (dec_false fact150) (dec_false fact152) (dec_false fact156) (dec_false fact157) (dec_false fact159) (dec_true fact161) (dec_false fact162) (dec_false fact164) (dec_true fact166) (dec_false fact168) (dec_false fact170) (dec_false fact172) (dec_false fact174) (dec_false fact178) (dec_false fact180) (dec_false fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36979 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))), inferInstance, fact184, realises85⟩
-- 11101110000010010000000: one-point-compactification(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (TopologyByExample.TDSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (T1Space (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.KCSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(T2Space (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(FirstCountableTopology (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(SecondCountableTopology (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(BaireSpace (OnePoint (TopologyByExample.ErdosSpace)))) := ⟨fact132, fact131, fact175, fact136, fact138, fact140, fact142, fact149, fact151, fact155, fact154, fact158, fact160, fact153, fact163, fact165, fact167, fact169, fact171, fact173, fact177, fact179, fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow (OnePoint (TopologyByExample.ErdosSpace)) = (fun i ↦ (36983 : Nat).testBit i.val) :=
  Core.mk_realises 36983 (dec_true fact132) (dec_true fact131) (dec_true fact175) (dec_false fact136) (dec_true fact138) (dec_true fact140) (dec_true fact142) (dec_false fact149) (dec_false fact151) (dec_false fact155) (dec_false fact154) (dec_false fact158) (dec_true fact160) (dec_false fact153) (dec_false fact163) (dec_true fact165) (dec_false fact167) (dec_false fact169) (dec_false fact171) (dec_false fact173) (dec_false fact177) (dec_false fact179) (dec_false fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36983 : Nat).testBit i.val) :=
  ⟨(OnePoint (TopologyByExample.ErdosSpace)), inferInstance, fact183, realises86⟩
-- 00000000000111110000000: sum(either-or, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (63488 : Nat).testBit i.val) :=
  Core.mk_realises 63488 (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_true fact196) (dec_true fact197) (dec_true fact198) (dec_true fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63488 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact208, realises114⟩
-- 00001000000111110000000: sum(either-or, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (63504 : Nat).testBit i.val) :=
  Core.mk_realises 63504 (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_true fact221) (dec_true fact222) (dec_true fact223) (dec_true fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact232, realises116⟩
-- 10001000000111110000000: sum(either-or, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness117 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises117 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (63505 : Nat).testBit i.val) :=
  Core.mk_realises 63505 (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_true fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_true fact245) (dec_true fact246) (dec_true fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63505 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact256, realises117⟩
-- 11111110000000010100000: finite-support-ordinal-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T1Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T2Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) := ⟨fact259, fact258, fact260, fact257, fact261, fact262, fact263, fact266, fact267, fact269, fact268, fact274, fact275, fact273, fact276, fact277, fact278, fact279, fact280, fact283, fact286, fact287, fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow (TopologyByExample.FiniteSupportOrdinalPower.Space) = (fun i ↦ (163967 : Nat).testBit i.val) :=
  Core.mk_realises 163967 (dec_true fact259) (dec_true fact258) (dec_true fact260) (dec_true fact257) (dec_true fact261) (dec_true fact262) (dec_true fact263) (dec_false fact266) (dec_false fact267) (dec_false fact269) (dec_false fact268) (dec_false fact274) (dec_false fact275) (dec_false fact273) (dec_false fact276) (dec_true fact277) (dec_false fact278) (dec_true fact279) (dec_false fact280) (dec_false fact283) (dec_false fact286) (dec_false fact287) (dec_false fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (163967 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FiniteSupportOrdinalPower.Space), inferInstance, fact288, realises130⟩
-- 00001100000000010001000: sum(nat-top-scott, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557104 : Nat).testBit i.val) :=
  Core.mk_realises 557104 (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_true fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_true fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557104 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact312, realises171⟩
-- 11101100000000010001000: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨Shared01.fact350, Shared01.fact287, Shared01.fact309, Shared00.fact187, Shared01.fact324, Shared01.fact320, Shared01.fact355, Shared01.fact290, Shared01.fact351, Shared01.fact294, Shared01.fact293, Shared01.fact321, Shared01.fact301, Shared01.fact292, Shared01.fact313, Shared01.fact310, Shared01.fact343, Shared00.fact189, Shared01.fact326, Shared01.fact297, Shared01.fact330, Shared01.fact353, Shared01.fact305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (557111 : Nat).testBit i.val) :=
  Core.mk_realises 557111 (dec_true Shared01.fact350) (dec_true Shared01.fact287) (dec_true Shared01.fact309) (dec_false Shared00.fact187) (dec_true Shared01.fact324) (dec_true Shared01.fact320) (dec_false Shared01.fact355) (dec_false Shared01.fact290) (dec_false Shared01.fact351) (dec_false Shared01.fact294) (dec_false Shared01.fact293) (dec_false Shared01.fact321) (dec_false Shared01.fact301) (dec_false Shared01.fact292) (dec_false Shared01.fact313) (dec_true Shared01.fact310) (dec_false Shared01.fact343) (dec_false Shared00.fact189) (dec_false Shared01.fact326) (dec_true Shared01.fact297) (dec_false Shared01.fact330) (dec_false Shared01.fact353) (dec_false Shared01.fact305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, Shared01.fact358, realises174⟩
-- 00001100000010010001000: open-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact313, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (561200 : Nat).testBit i.val) :=
  Core.mk_realises 561200 (dec_false fact313) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_true fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact338, realises187⟩
-- 10001100000010010001000: open-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared01.fact357, Shared01.fact334, Shared01.fact336, Shared01.fact360, Shared01.fact325, Shared01.fact361, Shared01.fact356, Shared01.fact291, Shared01.fact352, Shared01.fact295, Shared01.fact307, Shared01.fact322, Shared01.fact312, Shared01.fact337, Shared01.fact314, Shared01.fact311, Shared01.fact344, Shared01.fact362, Shared01.fact327, Shared01.fact323, Shared01.fact331, Shared01.fact354, Shared01.fact306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (561201 : Nat).testBit i.val) :=
  Core.mk_realises 561201 (dec_true Shared01.fact357) (dec_false Shared01.fact334) (dec_false Shared01.fact336) (dec_false Shared01.fact360) (dec_true Shared01.fact325) (dec_true Shared01.fact361) (dec_false Shared01.fact356) (dec_false Shared01.fact291) (dec_false Shared01.fact352) (dec_false Shared01.fact295) (dec_false Shared01.fact307) (dec_false Shared01.fact322) (dec_true Shared01.fact312) (dec_false Shared01.fact337) (dec_false Shared01.fact314) (dec_true Shared01.fact311) (dec_false Shared01.fact344) (dec_false Shared01.fact362) (dec_false Shared01.fact327) (dec_true Shared01.fact323) (dec_false Shared01.fact331) (dec_false Shared01.fact354) (dec_false Shared01.fact306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared01.fact359, realises188⟩
-- 00001000000101000000100: sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness229 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact339, fact340, fact341, fact342, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact352, fact356, fact358, fact360, fact362, fact364, fact365, fact366, fact368, fact370, fact372, fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises229 : Core.studyRow (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  Core.mk_realises 1058832 (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true fact352) (dec_false fact356) (dec_true fact358) (dec_false fact360) (dec_false fact362) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact368) (dec_true fact370) (dec_false fact372) (dec_false fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow229 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact375, realises229⟩
-- 00000000101101000000100: sum(real-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness234 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨Shared00.fact1106, fact376, fact377, fact378, Shared00.fact1077, Shared00.fact1110, Shared00.fact1104, Shared00.fact1045, Shared00.fact1097, Shared00.fact1048, Shared00.fact1059, Shared00.fact1072, fact379, Shared00.fact1086, Shared00.fact1063, Shared00.fact1062, Shared00.fact1090, fact380, Shared00.fact1080, Shared00.fact1075, Shared00.fact1084, Shared00.fact1101, Shared00.fact1050⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises234 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  Core.mk_realises 1060096 (dec_false Shared00.fact1106) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false Shared00.fact1077) (dec_false Shared00.fact1110) (dec_false Shared00.fact1104) (dec_false Shared00.fact1045) (dec_true Shared00.fact1097) (dec_false Shared00.fact1048) (dec_true Shared00.fact1059) (dec_true Shared00.fact1072) (dec_false fact379) (dec_true Shared00.fact1086) (dec_false Shared00.fact1063) (dec_false Shared00.fact1062) (dec_false Shared00.fact1090) (dec_false fact380) (dec_false Shared00.fact1080) (dec_false Shared00.fact1075) (dec_true Shared00.fact1084) (dec_false Shared00.fact1101) (dec_false Shared00.fact1050)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow234 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1060096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, Shared00.fact1109, realises234⟩
-- 10000000000111000000100: sum(either-or, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  Core.mk_realises 1062913 (dec_true fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_true fact392) (dec_true fact393) (dec_true fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_true fact401) (dec_false fact402) (dec_false fact403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact404, realises236⟩
-- 10000000000111100000100: sum(either-or, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness254 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises254 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  Core.mk_realises 1079297 (dec_true fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact416) (dec_true fact417) (dec_true fact418) (dec_true fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow254 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact428, realises254⟩
-- 00001000000111100000100: sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness255 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact429, fact430, fact431, fact432, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact442, fact444, fact446, fact448, fact453, fact455, fact456, fact457, fact459, fact461, fact463, fact464⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises255 : Core.studyRow (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  Core.mk_realises 1079312 (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_true fact442) (dec_true fact444) (dec_true fact446) (dec_true fact448) (dec_false fact453) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact459) (dec_true fact461) (dec_false fact463) (dec_false fact464)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow255 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact466, realises255⟩
-- 10001000000111100000100: sum(either-or, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness256 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises256 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  Core.mk_realises 1079313 (dec_true fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_true fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_true fact478) (dec_true fact479) (dec_true fact480) (dec_true fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_true fact487) (dec_false fact488) (dec_false fact489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow256 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact490, realises256⟩
-- 11001000000111100000100: sum(double-arrow, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness257 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact495, fact496, fact497, fact498, fact500, fact501, fact502, fact508, fact510, fact513, fact514, fact521, fact522, fact523, fact527, fact528, fact533, fact534, fact536, fact537, fact538, fact539, fact540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises257 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  Core.mk_realises 1079315 (dec_true fact495) (dec_true fact496) (dec_false fact497) (dec_false fact498) (dec_true fact500) (dec_false fact501) (dec_false fact502) (dec_false fact508) (dec_false fact510) (dec_false fact513) (dec_false fact514) (dec_true fact521) (dec_true fact522) (dec_true fact523) (dec_true fact527) (dec_false fact528) (dec_false fact533) (dec_false fact534) (dec_false fact536) (dec_false fact537) (dec_true fact538) (dec_false fact539) (dec_false fact540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact542, realises257⟩
-- 00000000100111100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness258 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact552, fact557, fact559, fact561, fact564, fact567, fact570, fact573, fact577, fact580, fact581, fact582, fact585, fact588, fact591, fact592⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises258 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  Core.mk_realises 1079552 (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact552) (dec_true fact557) (dec_false fact559) (dec_false fact561) (dec_true fact564) (dec_true fact567) (dec_true fact570) (dec_true fact573) (dec_false fact577) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact585) (dec_true fact588) (dec_false fact591) (dec_false fact592)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact595, realises258⟩
-- 00000000111111100000100: sum(either-or, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  Core.mk_realises 1081088 (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_true fact604) (dec_true fact605) (dec_true fact606) (dec_true fact607) (dec_true fact608) (dec_true fact609) (dec_true fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_true fact616) (dec_false fact617) (dec_false fact618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact619, realises261⟩
-- 10000001111111100000100: sum(nat-upper-alexandrov, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness262 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact630, fact631, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises262 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  Core.mk_realises 1081217 (dec_true fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_true fact630) (dec_true fact631) (dec_true fact633) (dec_true fact634) (dec_true fact635) (dec_true fact636) (dec_true fact637) (dec_true fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_true fact644) (dec_false fact645) (dec_false fact646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact647, realises262⟩
-- 00000000100101010000100: sum(either-or, sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness284 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises284 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  Core.mk_realises 1091840 (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_true fact656) (dec_false fact657) (dec_false fact658) (dec_true fact659) (dec_false fact660) (dec_true fact661) (dec_false fact662) (dec_true fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_true fact668) (dec_false fact669) (dec_false fact670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow284 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact671, realises284⟩
-- 00000000101101010000100: sum(either-or, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness286 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises286 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  Core.mk_realises 1092864 (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_true fact680) (dec_false fact681) (dec_true fact682) (dec_true fact683) (dec_false fact684) (dec_true fact685) (dec_false fact686) (dec_true fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_true fact692) (dec_false fact693) (dec_false fact694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow286 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact695, realises286⟩
-- 00000000100111010000100: open-extension(sum(either-or, sum(real-scott, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness292 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact696, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises292 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  Core.mk_realises 1095936 (dec_false fact696) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705) (dec_false fact706) (dec_false fact707) (dec_true fact708) (dec_true fact709) (dec_true fact710) (dec_false fact711) (dec_true fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_true fact717) (dec_false fact718) (dec_false fact719)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow292 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, fact720, realises292⟩
-- 00000000101111010000100: open-extension(sum(either-or, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness294 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact721, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises294 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  Core.mk_realises 1096960 (dec_false fact721) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_true fact730) (dec_false fact731) (dec_true fact732) (dec_true fact733) (dec_true fact734) (dec_true fact735) (dec_false fact736) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_true fact742) (dec_false fact743) (dec_false fact744)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow294 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact745, realises294⟩
-- 00001000000111110000100: sum(either-or, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness307 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises307 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  Core.mk_realises 1112080 (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_true fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_true fact757) (dec_true fact758) (dec_true fact759) (dec_true fact760) (dec_true fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_false fact767) (dec_false fact768)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow307 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact769, realises307⟩
-- 10001000000111110000100: sum(either-or, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness308 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises308 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  Core.mk_realises 1112081 (dec_true fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_true fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781) (dec_true fact782) (dec_true fact783) (dec_true fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow308 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact793, realises308⟩
-- 11001000000111110000100: sum(double-arrow, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness309 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) := ⟨fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises309 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  Core.mk_realises 1112083 (dec_true fact794) (dec_true fact795) (dec_false fact796) (dec_false fact797) (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805) (dec_true fact806) (dec_true fact807) (dec_true fact808) (dec_true fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_true fact816) (dec_false fact817) (dec_false fact818)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow309 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)), inferInstance, fact819, realises309⟩
-- 00000000100111110000100: sum(either-or, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness310 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises310 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  Core.mk_realises 1112320 (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828) (dec_false fact829) (dec_false fact830) (dec_true fact831) (dec_true fact832) (dec_true fact833) (dec_true fact834) (dec_true fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_true fact840) (dec_false fact841) (dec_false fact842)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow310 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact843, realises310⟩
-- 10000001011111110000100: sum(either-or, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness312 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises312 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  Core.mk_realises 1113729 (dec_true fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_true fact851) (dec_false fact852) (dec_true fact853) (dec_true fact854) (dec_true fact855) (dec_true fact856) (dec_true fact857) (dec_true fact858) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864) (dec_false fact865) (dec_false fact866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow312 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact867, realises312⟩
-- 00000000111111110000100: sum(either-or, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness313 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises313 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  Core.mk_realises 1113856 (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_true fact876) (dec_true fact877) (dec_true fact878) (dec_true fact879) (dec_true fact880) (dec_true fact881) (dec_true fact882) (dec_true fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact888) (dec_false fact889) (dec_false fact890)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow313 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact891, realises313⟩
-- 10000001111111110000100: sum(either-or, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness314 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises314 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  Core.mk_realises 1113985 (dec_true fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_true fact899) (dec_true fact900) (dec_true fact901) (dec_true fact902) (dec_true fact903) (dec_true fact904) (dec_true fact905) (dec_true fact906) (dec_true fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_true fact912) (dec_false fact913) (dec_false fact914)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow314 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact915, realises314⟩
-- 10001110000000000000110: product(erdos-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness329 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact916, fact918, fact919, fact920, fact921, fact923, fact922, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises329 : Core.studyRow ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  Core.mk_realises 3145841 (dec_true fact916) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_true fact921) (dec_true fact923) (dec_true fact922) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_true fact938) (dec_false fact939)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow329 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact940, realises329⟩
-- 11111110000000010000110: erdos-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness378 : (TopologyByExample.TDSpace TopologyByExample.ErdosSpace) ∧ (T1Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ErdosSpace) ∧ (T2Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ErdosSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(CompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ErdosSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace)) ∧ (¬(Finite TopologyByExample.ErdosSpace)) ∧ (¬(Countable TopologyByExample.ErdosSpace)) ∧ (FirstCountableTopology TopologyByExample.ErdosSpace) ∧ (SecondCountableTopology TopologyByExample.ErdosSpace) ∧ (¬(BaireSpace TopologyByExample.ErdosSpace)) := ⟨Shared02.fact27, Shared02.fact2, Shared02.fact6, Shared02.fact1, Shared02.fact23, Shared02.fact30, Shared02.fact20, Shared02.fact5, Shared02.fact28, Shared02.fact8, Shared02.fact17, Shared02.fact21, Shared02.fact19, Shared02.fact16, Shared02.fact7, Shared02.fact18, Shared02.fact26, Shared02.fact3, Shared02.fact24, Shared02.fact22, Shared02.fact25, Shared02.fact12, Shared02.fact11⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises378 : Core.studyRow (TopologyByExample.ErdosSpace) = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  Core.mk_realises 3178623 (dec_true Shared02.fact27) (dec_true Shared02.fact2) (dec_true Shared02.fact6) (dec_true Shared02.fact1) (dec_true Shared02.fact23) (dec_true Shared02.fact30) (dec_true Shared02.fact20) (dec_false Shared02.fact5) (dec_false Shared02.fact28) (dec_false Shared02.fact8) (dec_false Shared02.fact17) (dec_false Shared02.fact21) (dec_false Shared02.fact19) (dec_false Shared02.fact16) (dec_false Shared02.fact7) (dec_true Shared02.fact18) (dec_false Shared02.fact26) (dec_false Shared02.fact3) (dec_false Shared02.fact24) (dec_false Shared02.fact22) (dec_true Shared02.fact25) (dec_true Shared02.fact12) (dec_false Shared02.fact11)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow378 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosSpace), inferInstance, Shared02.fact29, realises378⟩
-- 10001110000010010000110: open-extension(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness385 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) := ⟨fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises385 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)) = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  Core.mk_realises 3182705 (dec_true fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_true fact945) (dec_true fact946) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_true fact953) (dec_false fact954) (dec_false fact955) (dec_true fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_true fact961) (dec_true fact962) (dec_false fact963)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow385 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)), inferInstance, fact964, realises385⟩
-- 10000000000111100000001: sum(fort-two-to-c, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness566 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact988⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises566 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  Core.mk_realises 4225025 (dec_true fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_true fact976) (dec_true fact977) (dec_true fact978) (dec_true fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_true fact988)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow566 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact989, realises566⟩
-- 11001110000111100000001: product(fort-two-to-c, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness572 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact990, fact991, fact993, fact994, fact996, fact999, fact998, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises572 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  Core.mk_realises 4225139 (dec_true fact990) (dec_true fact991) (dec_false fact993) (dec_false fact994) (dec_true fact996) (dec_true fact999) (dec_true fact998) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_true fact1004) (dec_true fact1005) (dec_true fact1006) (dec_true fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_true fact1015)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow572 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1016, realises572⟩
-- 00000000000111110000001: sum(either-or, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness647 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises647 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  Core.mk_realises 4257792 (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028) (dec_true fact1029) (dec_true fact1030) (dec_true fact1031) (dec_true fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow647 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1040, realises647⟩
-- 00001110000111110000001: sum(either-or, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness652 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises652 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  Core.mk_realises 4257904 (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045) (dec_true fact1046) (dec_true fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_true fact1052) (dec_true fact1053) (dec_true fact1054) (dec_true fact1055) (dec_true fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow652 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1064, realises652⟩
-- 11111110000111110100001: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness672 : (TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (LocallyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (PrespectralSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (BaireSpace TopologyByExample.FortTwoToC.Space) := ⟨fact4, fact3, fact39, fact2, fact995, fact1065, fact997, fact17, fact19, fact22, fact21, fact28, fact12, fact27, fact36, fact1066, fact40, fact35, fact15, fact48, fact50, fact14, fact987⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises672 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  Core.mk_realises 4388991 (dec_true fact4) (dec_true fact3) (dec_true fact39) (dec_true fact2) (dec_true fact995) (dec_true fact1065) (dec_true fact997) (dec_false fact17) (dec_false fact19) (dec_false fact22) (dec_false fact21) (dec_true fact28) (dec_true fact12) (dec_true fact27) (dec_true fact36) (dec_true fact1066) (dec_false fact40) (dec_true fact35) (dec_false fact15) (dec_false fact48) (dec_false fact50) (dec_false fact14) (dec_true fact987)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow672 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact54, realises672⟩
-- 00001100000000010001001: closed-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness707 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises707 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  Core.mk_realises 4751408 (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_true fact1071) (dec_true fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_true fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_true fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1089)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow707 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1090, realises707⟩
-- 10001100000000010001001: closed-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness708 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact1091, fact1097, fact1099, fact1101, fact1102, fact1103, fact1100, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1116, fact1095, fact1117, fact1118, fact1114, fact1119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises708 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  Core.mk_realises 4751409 (dec_true fact1091) (dec_false fact1097) (dec_false fact1099) (dec_false fact1101) (dec_true fact1102) (dec_true fact1103) (dec_false fact1100) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_true fact1112) (dec_false fact1113) (dec_false fact1116) (dec_false fact1095) (dec_true fact1117) (dec_false fact1118) (dec_false fact1114) (dec_true fact1119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow708 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact1120, realises708⟩
-- 00001100000010010001001: closed-extension(open-extension(sum(nat-top-scott, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness720 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1121, fact1122, fact1124, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1148, fact1149, fact1150, fact1146, fact1151, fact1152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises720 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  Core.mk_realises 4755504 (dec_false fact1121) (dec_false fact1122) (dec_false fact1124) (dec_false fact1128) (dec_true fact1129) (dec_true fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_false fact1138) (dec_false fact1139) (dec_true fact1140) (dec_false fact1141) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_false fact1146) (dec_false fact1151) (dec_true fact1152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow720 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1153, realises720⟩
-- 10001100000010010001001: closed-extension(open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness721 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1154, fact1163, fact1165, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1187, fact1188, fact1155, fact1161, fact1189, fact1190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises721 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  Core.mk_realises 4755505 (dec_true fact1154) (dec_false fact1163) (dec_false fact1165) (dec_false fact1171) (dec_true fact1172) (dec_true fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_true fact1180) (dec_false fact1181) (dec_false fact1182) (dec_true fact1183) (dec_false fact1184) (dec_false fact1187) (dec_false fact1188) (dec_true fact1155) (dec_false fact1161) (dec_false fact1189) (dec_true fact1190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow721 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1191, realises721⟩
-- 00001000000101000000101: closed-extension(sum(product(telophase, discrete-reals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness758 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1192, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises758 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  Core.mk_realises 5253136 (dec_false fact1192) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_true fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_true fact1205) (dec_false fact1206) (dec_true fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_true fact1214) (dec_false fact1215) (dec_true fact1216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow758 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1217, realises758⟩
-- 11001110000101000000101: product(telophase, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness762 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) := ⟨fact1218, fact1219, fact1220, fact1221, fact343, fact1223, fact1222, fact1224, fact1225, fact1226, fact1227, fact351, fact355, fact357, fact359, fact361, fact363, fact1228, fact1229, fact367, fact369, fact371, fact1230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises762 : Core.studyRow ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  Core.mk_realises 5253235 (dec_true fact1218) (dec_true fact1219) (dec_false fact1220) (dec_false fact1221) (dec_true fact343) (dec_true fact1223) (dec_true fact1222) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact351) (dec_false fact355) (dec_true fact357) (dec_false fact359) (dec_false fact361) (dec_false fact363) (dec_false fact1228) (dec_false fact1229) (dec_false fact367) (dec_true fact369) (dec_false fact371) (dec_true fact1230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow762 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253235 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)), inferInstance, fact374, realises762⟩
-- 00001110000111000000101: sum(either-or, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness772 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises772 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  Core.mk_realises 5257328 (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_true fact1236) (dec_true fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_true fact1242) (dec_true fact1243) (dec_true fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_true fact1251) (dec_false fact1252) (dec_true fact1253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow772 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1254, realises772⟩
-- 00001000000111100000101: closed-extension(sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness797 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1255, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises797 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  Core.mk_realises 5273616 (dec_false fact1255) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_true fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268) (dec_true fact1269) (dec_true fact1270) (dec_true fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_false fact1278) (dec_true fact1279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow797 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1280, realises797⟩
-- 10001000000111100000101: closed-extension(sum(either-or, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness798 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1281, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises798 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  Core.mk_realises 5273617 (dec_true fact1281) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_true fact1294) (dec_true fact1295) (dec_true fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_true fact1302) (dec_false fact1303) (dec_true fact1304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow798 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1305, realises798⟩
-- 00001110000111100000101: sum(either-or, product(cantor-two-origins, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness799 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises799 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  Core.mk_realises 5273712 (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_true fact1310) (dec_true fact1311) (dec_true fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_true fact1318) (dec_true fact1319) (dec_true fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_true fact1326) (dec_false fact1327) (dec_true fact1328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow799 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1329, realises799⟩
-- 10001110000111100000101: product(either-or, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness800 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1330, fact1331, fact1332, fact1333, fact433, fact1335, fact1334, fact1336, fact1337, fact1338, fact1339, fact441, fact443, fact445, fact447, fact452, fact454, fact1340, fact1341, fact458, fact460, fact462, fact1342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises800 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  Core.mk_realises 5273713 (dec_true fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_true fact433) (dec_true fact1335) (dec_true fact1334) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact441) (dec_true fact443) (dec_true fact445) (dec_true fact447) (dec_false fact452) (dec_false fact454) (dec_false fact1340) (dec_false fact1341) (dec_false fact458) (dec_true fact460) (dec_false fact462) (dec_true fact1342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow800 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact465, realises800⟩
-- 11001110000111100000101: sum(double-arrow, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness801 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1343, fact1344, fact1345, fact1346, fact1347, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises801 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  Core.mk_realises 5273715 (dec_true fact1343) (dec_true fact1344) (dec_false fact1345) (dec_false fact1346) (dec_true fact1347) (dec_true fact1349) (dec_true fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_true fact1355) (dec_true fact1356) (dec_true fact1357) (dec_true fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_true fact1364) (dec_false fact1365) (dec_true fact1368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow801 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1369, realises801⟩
-- 00001110100111100000101: sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness803 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact543, fact1371, fact1373, fact1375, fact1376, fact1379, fact1380, fact551, fact556, fact558, fact560, fact563, fact566, fact569, fact572, fact576, fact579, fact1382, fact1384, fact584, fact587, fact590, fact1386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises803 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  Core.mk_realises 5273968 (dec_false fact543) (dec_false fact1371) (dec_false fact1373) (dec_false fact1375) (dec_true fact1376) (dec_true fact1379) (dec_true fact1380) (dec_false fact551) (dec_true fact556) (dec_false fact558) (dec_false fact560) (dec_true fact563) (dec_true fact566) (dec_true fact569) (dec_true fact572) (dec_false fact576) (dec_false fact579) (dec_false fact1382) (dec_false fact1384) (dec_false fact584) (dec_true fact587) (dec_false fact590) (dec_true fact1386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow803 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact594, realises803⟩
-- 00001110111111100000101: sum(either-or, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness807 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises807 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  Core.mk_realises 5275504 (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_true fact1391) (dec_true fact1392) (dec_true fact1393) (dec_false fact1394) (dec_true fact1395) (dec_true fact1396) (dec_true fact1397) (dec_true fact1398) (dec_true fact1399) (dec_true fact1400) (dec_true fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_true fact1407) (dec_false fact1408) (dec_true fact1409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow807 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1410, realises807⟩
-- 10001111111111100000101: product(either-or, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness809 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact620, fact1370, fact1372, fact1374, fact554, fact1378, fact1377, fact629, fact555, fact632, fact553, fact562, fact565, fact568, fact571, fact575, fact578, fact1381, fact1383, fact583, fact586, fact589, fact1385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises809 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  Core.mk_realises 5275633 (dec_true fact620) (dec_false fact1370) (dec_false fact1372) (dec_false fact1374) (dec_true fact554) (dec_true fact1378) (dec_true fact1377) (dec_true fact629) (dec_true fact555) (dec_true fact632) (dec_true fact553) (dec_true fact562) (dec_true fact565) (dec_true fact568) (dec_true fact571) (dec_false fact575) (dec_false fact578) (dec_false fact1381) (dec_false fact1383) (dec_false fact583) (dec_true fact586) (dec_false fact589) (dec_true fact1385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow809 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact593, realises809⟩
-- 00000000000111110000101: sum(either-or, product(closed-ray-omega-one, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness863 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises863 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  Core.mk_realises 5306368 (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_true fact1422) (dec_true fact1423) (dec_true fact1424) (dec_true fact1425) (dec_true fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_true fact1431) (dec_false fact1432) (dec_true fact1433)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow863 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1434, realises863⟩
-- 00001000000111110000101: closed-extension(sum(either-or, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness865 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1435, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises865 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  Core.mk_realises 5306384 (dec_false fact1435) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_true fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450) (dec_true fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_true fact1456) (dec_false fact1457) (dec_true fact1458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow865 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1459, realises865⟩
-- 10001000000111110000101: closed-extension(sum(either-or, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness866 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1460, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises866 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  Core.mk_realises 5306385 (dec_true fact1460) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475) (dec_true fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_false fact1482) (dec_true fact1483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow866 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1484, realises866⟩
-- 00000000100111110000101: sum(either-or, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness869 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises869 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  Core.mk_realises 5306624 (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_true fact1497) (dec_true fact1498) (dec_true fact1499) (dec_true fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_true fact1505) (dec_false fact1506) (dec_true fact1507)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow869 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1508, realises869⟩
-- 00001110100111110000101: sum(either-or, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness870 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises870 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  Core.mk_realises 5306736 (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_true fact1514) (dec_true fact1515) (dec_false fact1516) (dec_true fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522) (dec_true fact1523) (dec_true fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_true fact1529) (dec_false fact1530) (dec_true fact1531)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow870 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1532, realises870⟩
-- 00000000011111110000101: sum(either-or, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness871 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises871 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  Core.mk_realises 5307904 (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_true fact1542) (dec_true fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547) (dec_true fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_true fact1553) (dec_false fact1554) (dec_true fact1555)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow871 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1556, realises871⟩
-- 10000001011111110000101: sum(either-or, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness872 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises872 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  Core.mk_realises 5308033 (dec_true fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_false fact1565) (dec_true fact1566) (dec_true fact1567) (dec_true fact1568) (dec_true fact1569) (dec_true fact1570) (dec_true fact1571) (dec_true fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_true fact1577) (dec_false fact1578) (dec_true fact1579)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow872 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1580, realises872⟩
-- 00001110111111110000101: sum(either-or, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness874 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises874 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  Core.mk_realises 5308272 (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_true fact1585) (dec_true fact1586) (dec_true fact1587) (dec_false fact1588) (dec_true fact1589) (dec_true fact1590) (dec_true fact1591) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594) (dec_true fact1595) (dec_true fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_true fact1601) (dec_false fact1602) (dec_true fact1603)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow874 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1604, realises874⟩
-- 10000001111111110000101: sum(either-or, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness875 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises875 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  Core.mk_realises 5308289 (dec_true fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_true fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619) (dec_true fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_true fact1625) (dec_false fact1626) (dec_true fact1627)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow875 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1628, realises875⟩
-- 10001111111111110000101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness876 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared01.fact246, Shared01.fact248, Shared01.fact232, Shared01.fact250, Shared01.fact223, Shared01.fact254, Shared01.fact242, fact628, Shared01.fact237, Shared01.fact200, Shared01.fact208, Shared01.fact220, Shared01.fact211, Shared01.fact233, Shared01.fact215, Shared01.fact209, Shared01.fact224, Shared01.fact261, Shared01.fact225, Shared01.fact222, Shared01.fact227, Shared01.fact239, Shared01.fact205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises876 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  Core.mk_realises 5308401 (dec_true Shared01.fact246) (dec_false Shared01.fact248) (dec_false Shared01.fact232) (dec_false Shared01.fact250) (dec_true Shared01.fact223) (dec_true Shared01.fact254) (dec_true Shared01.fact242) (dec_true fact628) (dec_true Shared01.fact237) (dec_true Shared01.fact200) (dec_true Shared01.fact208) (dec_true Shared01.fact220) (dec_true Shared01.fact211) (dec_true Shared01.fact233) (dec_true Shared01.fact215) (dec_true Shared01.fact209) (dec_false Shared01.fact224) (dec_false Shared01.fact261) (dec_false Shared01.fact225) (dec_false Shared01.fact222) (dec_true Shared01.fact227) (dec_false Shared01.fact239) (dec_true Shared01.fact205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow876 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, Shared01.fact247, realises876⟩
-- 11111110000111110100101: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness887 : (TopologyByExample.TDSpace TopologyByExample.DoubleArrow) ∧ (T1Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleArrow) ∧ (T2Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.DSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.SoberSpace TopologyByExample.DoubleArrow) ∧ (¬(AlexandrovDiscrete TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow) ∧ (CompactSpace TopologyByExample.DoubleArrow) ∧ (LocallyCompactSpace TopologyByExample.DoubleArrow) ∧ (PrespectralSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (¬(SecondCountableTopology TopologyByExample.DoubleArrow)) ∧ (BaireSpace TopologyByExample.DoubleArrow) := ⟨fact494, fact493, fact809, fact492, fact499, fact1348, fact529, fact507, fact509, fact512, fact511, fact520, fact516, fact519, fact526, fact810, fact532, fact525, fact535, fact531, fact530, fact504, fact1367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises887 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  Core.mk_realises 5437567 (dec_true fact494) (dec_true fact493) (dec_true fact809) (dec_true fact492) (dec_true fact499) (dec_true fact1348) (dec_true fact529) (dec_false fact507) (dec_false fact509) (dec_false fact512) (dec_false fact511) (dec_true fact520) (dec_true fact516) (dec_true fact519) (dec_true fact526) (dec_true fact810) (dec_false fact532) (dec_true fact525) (dec_false fact535) (dec_false fact531) (dec_true fact530) (dec_false fact504) (dec_true fact1367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow887 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, fact541, realises887⟩
-- 11111111111111111111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1116 : (TopologyByExample.TDSpace Bool) ∧ (T1Space Bool) ∧ (TopologyByExample.KCSpace Bool) ∧ (T2Space Bool) ∧ (TopologyByExample.DSpace Bool) ∧ (TopologyByExample.WellFilteredSpace Bool) ∧ (TopologyByExample.SoberSpace Bool) ∧ (AlexandrovDiscrete Bool) ∧ (TopologyByExample.ScottTopologySpace Bool) ∧ (TopologyByExample.BSpace Bool) ∧ (TopologyByExample.CSpace Bool) ∧ (TopologyByExample.CoreCompactSpace Bool) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (PrespectralSpace Bool) ∧ (TopologyByExample.CoherentSpace Bool) ∧ (TopologicalSpace.NoetherianSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (Finite Bool) ∧ (Countable Bool) ∧ (FirstCountableTopology Bool) ∧ (SecondCountableTopology Bool) ∧ (BaireSpace Bool) := ⟨Shared03.fact154, Shared03.fact155, Shared03.fact147, Shared03.fact146, fact1629, Shared03.fact156, Shared03.fact152, Shared03.fact129, Shared03.fact151, Shared03.fact130, Shared03.fact134, Shared03.fact141, Shared03.fact135, Shared03.fact140, Shared03.fact137, fact1630, Shared03.fact136, Shared03.fact157, Shared03.fact128, fact1631, Shared03.fact144, Shared03.fact143, Shared03.fact133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1116 : Core.studyRow (Bool) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared03.fact154) (dec_true Shared03.fact155) (dec_true Shared03.fact147) (dec_true Shared03.fact146) (dec_true fact1629) (dec_true Shared03.fact156) (dec_true Shared03.fact152) (dec_true Shared03.fact129) (dec_true Shared03.fact151) (dec_true Shared03.fact130) (dec_true Shared03.fact134) (dec_true Shared03.fact141) (dec_true Shared03.fact135) (dec_true Shared03.fact140) (dec_true Shared03.fact137) (dec_true fact1630) (dec_true Shared03.fact136) (dec_true Shared03.fact157) (dec_true Shared03.fact128) (dec_true fact1631) (dec_true Shared03.fact144) (dec_true Shared03.fact143) (dec_true Shared03.fact133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared03.fact153, realises1116⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
