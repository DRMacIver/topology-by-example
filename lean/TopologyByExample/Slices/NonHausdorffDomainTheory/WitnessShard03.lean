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
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp2 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp4 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp10 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp12 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp13 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp14 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp15 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp16 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp17 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp18 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp19 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp20 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp21 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp22 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp23 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp25 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp26 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp27 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp30 := (TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp31 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp33 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp34 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp37 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp39 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp40 := (TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp41 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp42 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp43 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp44 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp45 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp46 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp47 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp48 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp49 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp50 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp51 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp52 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp53 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp54 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp55 := (TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp56 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp57 := TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp58 := TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp59 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp60 := (OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))
private noncomputable abbrev sp61 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp62 := (TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp63 := (ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp64 := (TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp67 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev sp68 := (TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp69 := OnePoint (TopologyByExample.ErdosSpace)
private theorem fact0 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
private theorem fact1 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4 : TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5 : TopologyByExample.TDSpace (sp40) :=
  propLogic23 _ _ _ fact4 Shared00.fact681 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(T1Space (sp40)) :=
  propLogic16 _ _ _ Shared00.fact683 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic16 _ _ _ Shared00.fact673 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(T2Space (sp40)) :=
  propLogic16 _ _ _ Shared00.fact685 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic16 _ _ _ Shared00.fact668 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic16 _ _ _ Shared00.fact686 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic16 _ _ _ Shared00.fact680 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact13 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
private theorem fact14 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact15 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact16 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic62 _ _ _ fact12 fact15 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact17 : ¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space) :=
  propLogic30 _ _ _ fact3 fact16 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact18 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic12 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact20 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic12 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact22 : ¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact23 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic12 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic12 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact26 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic21 _ _ _ fact2 fact25 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact27 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic21 _ _ _ fact26 fact25 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact28 : TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact29 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic23 _ _ _ fact28 Shared00.fact665 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : CompactSpace (sp40) :=
  propLogic23 _ _ _ fact12 Shared00.fact663 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : LocallyCompactSpace (sp40) :=
  propLogic23 _ _ _ fact27 Shared00.fact674 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact33 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact32 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
private theorem fact35 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic109 _ _ _ _ fact33 fact2 fact34 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact36 : PrespectralSpace TopologyByExample.FortTwoToC.Space :=
  propLogic32 _ _ _ fact35 fact27 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact37 : PrespectralSpace (sp40) :=
  propLogic23 _ _ _ fact36 Shared00.fact664 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic16 _ _ _ Shared00.fact661 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic37 _ _ _ fact39 fact15 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic12 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic16 _ _ _ Shared00.fact687 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : ¬(Finite (sp40)) :=
  propLogic12 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact45 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact46 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic110 _ _ _ _ fact12 fact2 fact13 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
private theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic72 _ _ _ _ fact2 fact45 fact46 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact48 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact49 : ¬(Countable (sp40)) :=
  propLogic12 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic111 _ _ _ _ fact12 fact3 fact46 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact51 : ¬(FirstCountableTopology (sp40)) :=
  propLogic12 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(SecondCountableTopology (sp40)) :=
  propLogic12 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : ¬(BaireSpace (sp40)) :=
  propLogic16 _ _ _ Shared00.fact659 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact55 : T0Space (sp40) :=
  propLogic23 _ _ _ fact54 Shared00.fact682 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : TopologyByExample.TDSpace (sp48) :=
  propLogic22 _ _ _ Shared02.fact640 Shared03.fact518 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact57 : ¬(T1Space (sp48)) :=
  propLogic15 _ _ _ Shared03.fact495 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact58 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact497 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact59 : ¬(T2Space (sp48)) :=
  propLogic15 _ _ _ Shared03.fact521 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact60 : TopologyByExample.DSpace (sp48) :=
  propLogic22 _ _ _ Shared02.fact626 Shared03.fact486 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact61 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic22 _ _ _ Shared02.fact644 Shared03.fact522 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact62 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact517 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact63 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic15 _ _ _ Shared03.fact452 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact513 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact65 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact456 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact66 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact468 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact67 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact483 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact68 : ¬(CompactSpace (sp48)) :=
  propLogic20 _ _ _ Shared02.fact618 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact69 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact498 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact70 : ¬(PrespectralSpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact475 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic22 _ _ _ Shared02.fact617 Shared03.fact472 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact72 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact505 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact523 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact74 : ¬(Finite (sp48)) :=
  propLogic15 _ _ _ Shared03.fact488 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact75 : ¬(Countable (sp48)) :=
  propLogic20 _ _ _ Shared02.fact624 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact76 : ¬(FirstCountableTopology (sp48)) :=
  propLogic15 _ _ _ Shared03.fact492 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact77 : ¬(SecondCountableTopology (sp48)) :=
  propLogic15 _ _ _ Shared03.fact515 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact78 : ¬(BaireSpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact467 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact79 : T0Space (sp48) :=
  propLogic22 _ _ _ Shared02.fact642 Shared03.fact520 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp58)))
private theorem fact80 : TopologyByExample.TDSpace (sp63) :=
  propLogic22 _ _ _ Shared02.fact640 Shared03.fact511 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact81 : T1Space (sp63) :=
  propLogic22 _ _ _ Shared02.fact643 Shared03.fact448 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact82 : TopologyByExample.KCSpace (sp63) :=
  propLogic22 _ _ _ Shared02.fact616 Shared03.fact470 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact83 : ¬(T2Space (sp63)) :=
  propLogic15 _ _ _ Shared00.fact244 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact84 : TopologyByExample.DSpace (sp63) :=
  propLogic22 _ _ _ Shared02.fact626 Shared03.fact485 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact85 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic22 _ _ _ Shared02.fact644 Shared03.fact481 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact86 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic15 _ _ _ Shared03.fact516 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact87 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic15 _ _ _ Shared03.fact451 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact88 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic15 _ _ _ Shared03.fact512 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact89 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic15 _ _ _ Shared03.fact455 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact90 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic15 _ _ _ Shared03.fact454 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact91 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic15 _ _ _ Shared03.fact482 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact92 : ¬(CompactSpace (sp63)) :=
  propLogic15 _ _ _ Shared03.fact462 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact93 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic15 _ _ _ Shared03.fact453 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact94 : ¬(PrespectralSpace (sp63)) :=
  propLogic15 _ _ _ Shared03.fact474 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact95 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic22 _ _ _ Shared02.fact617 Shared03.fact471 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact96 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic15 _ _ _ Shared03.fact504 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact97 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic15 _ _ _ Shared00.fact246 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact98 : ¬(Finite (sp63)) :=
  propLogic15 _ _ _ Shared03.fact487 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact99 : ¬(Countable (sp63)) :=
  propLogic20 _ _ _ Shared02.fact624 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact100 : ¬(FirstCountableTopology (sp63)) :=
  propLogic15 _ _ _ Shared03.fact491 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact101 : ¬(SecondCountableTopology (sp63)) :=
  propLogic15 _ _ _ Shared03.fact514 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact102 : ¬(BaireSpace (sp63)) :=
  propLogic15 _ _ _ Shared03.fact466 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact103 : T0Space (sp63) :=
  propLogic22 _ _ _ Shared02.fact642 Shared03.fact519 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp67)))
private theorem fact104 : TopologyByExample.TDSpace (sp64) :=
  propLogic22 _ _ _ Shared02.fact302 Shared00.fact404 («conditional_rule.sum-t-d» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact105 : T1Space (sp64) :=
  propLogic22 _ _ _ Shared02.fact277 Shared00.fact398 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact106 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic15 _ _ _ Shared00.fact401 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact107 : ¬(T2Space (sp64)) :=
  propLogic15 _ _ _ Shared00.fact406 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact108 : TopologyByExample.DSpace (sp64) :=
  propLogic22 _ _ _ Shared02.fact298 Shared00.fact399 («conditional_rule.sum-d-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact109 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic22 _ _ _ Shared02.fact305 Shared00.fact407 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact110 : TopologyByExample.SoberSpace (sp64) :=
  propLogic22 _ _ _ Shared02.fact295 Shared00.fact403 («conditional_rule.sum-sober» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact111 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic20 _ _ _ Shared02.fact280 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact112 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic20 _ _ _ Shared02.fact303 («conditional_rule.sum-scott» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact113 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic20 _ _ _ Shared02.fact283 («conditional_rule.sum-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact114 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic20 _ _ _ Shared02.fact292 («conditional_rule.sum-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact115 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic20 _ _ _ Shared02.fact296 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact116 : ¬(CompactSpace (sp64)) :=
  propLogic20 _ _ _ Shared02.fact294 («conditional_rule.sum-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact117 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic20 _ _ _ Shared02.fact291 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact118 : ¬(PrespectralSpace (sp64)) :=
  propLogic20 _ _ _ Shared02.fact282 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact119 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic22 _ _ _ Shared02.fact293 Shared00.fact394 («conditional_rule.sum-coherent» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact120 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic20 _ _ _ Shared02.fact301 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact121 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic20 _ _ _ Shared02.fact278 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact122 : ¬(Finite (sp64)) :=
  propLogic20 _ _ _ Shared02.fact299 («conditional_rule.sum-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact123 : ¬(Countable (sp64)) :=
  propLogic20 _ _ _ Shared02.fact297 («conditional_rule.sum-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact124 : ¬(FirstCountableTopology (sp64)) :=
  propLogic15 _ _ _ Shared00.fact400 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact125 : ¬(SecondCountableTopology (sp64)) :=
  propLogic15 _ _ _ Shared00.fact402 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact126 : ¬(BaireSpace (sp64)) :=
  propLogic20 _ _ _ Shared02.fact286 («conditional_rule.sum-baire» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact127 : T0Space (sp64) :=
  propLogic22 _ _ _ Shared02.fact304 Shared00.fact405 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact128 : TopologyByExample.TDSpace (sp49) :=
  propLogic24 _ _ fact80 («conditional_rule.open-extension-t-d» (X := (sp63)))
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
private theorem condition131 : Nonempty (sp63) := by
  have h257 : Nonempty (ℝ × ℝ) := condition130
  let : Nonempty (ℝ × ℝ) := h257
  have h252 : Nonempty (sp63) := inferInstance
  exact h252
private theorem fact132 : ¬(T1Space (sp49)) :=
  have _h258 : Nonempty (sp63) := condition131
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact133 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h261 : Nonempty (sp63) := condition131
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact134 : ¬(T2Space (sp49)) :=
  have _h264 : Nonempty (sp63) := condition131
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact135 : TopologyByExample.DSpace (sp49) :=
  propLogic24 _ _ fact84 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact136 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic24 _ _ fact85 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact137 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic17 _ _ fact86 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact138 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic17 _ _ fact87 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact139 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic17 _ _ fact88 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact140 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic17 _ _ fact89 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact141 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic17 _ _ fact90 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact142 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic17 _ _ fact91 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact143 : CompactSpace (sp49) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact144 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic17 _ _ fact93 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact145 : ¬(PrespectralSpace (sp49)) :=
  propLogic17 _ _ fact94 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact146 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic24 _ _ fact95 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact147 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic17 _ _ fact96 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact148 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h293 : Nonempty (sp63) := condition131
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact149 : ¬(Finite (sp49)) :=
  propLogic17 _ _ fact98 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact150 : ¬(Countable (sp49)) :=
  propLogic17 _ _ fact99 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact151 : ¬(FirstCountableTopology (sp49)) :=
  propLogic17 _ _ fact100 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact152 : ¬(SecondCountableTopology (sp49)) :=
  propLogic17 _ _ fact101 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact153 : ¬(BaireSpace (sp49)) :=
  propLogic17 _ _ fact102 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact154 : T0Space (sp49) :=
  propLogic24 _ _ fact103 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact155 : T1Space (sp69) :=
  propLogic47 _ _ Shared02.fact277 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact156 : TopologyByExample.TDSpace (sp69) :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp69)))
private theorem fact157 : TopologyByExample.TDSpace (sp60) :=
  propLogic22 _ _ _ Shared00.fact404 fact156 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact158 : T1Space (sp60) :=
  propLogic22 _ _ _ Shared00.fact398 fact155 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact159 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic20 _ _ _ Shared00.fact401 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact160 : ¬(T2Space (sp69)) :=
  propLogic49 _ _ _ Shared02.fact290 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact161 : ¬(T2Space (sp60)) :=
  propLogic15 _ _ _ fact160 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact162 : TopologyByExample.DSpace (sp69) :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp69)))
private theorem fact163 : TopologyByExample.DSpace (sp60) :=
  propLogic22 _ _ _ Shared00.fact399 fact162 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact164 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic50 _ _ _ _ _ _ _ _ _ _ Shared02.fact276 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact165 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic22 _ _ _ Shared00.fact407 fact164 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact166 : TopologyByExample.SoberSpace (sp69) :=
  propLogic48 _ _ _ _ _ _ _ _ _ _ Shared02.fact276 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact167 : TopologyByExample.SoberSpace (sp60) :=
  propLogic22 _ _ _ Shared00.fact403 fact166 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact168 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact169 : TotallyDisconnectedSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact170 : ¬(LocallyConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic96 _ _ _ fact169 Shared02.fact279 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
private theorem fact171 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic2 _ _ fact170 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact172 : ¬(LocallyPathConnectedSpace (sp69)) :=
  propLogic26 _ _ fact171 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact173 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic1 _ _ fact172 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp69)))
private theorem fact174 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic15 _ _ _ fact173 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact175 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic11 _ _ _ fact156 fact173 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp69)))
private theorem fact176 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic15 _ _ _ fact175 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact177 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ Shared02.fact291 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact178 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic1 _ _ fact177 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp69)))
private theorem fact179 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic1 _ _ fact178 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp69)))
private theorem fact180 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic15 _ _ _ fact179 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact181 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic15 _ _ _ fact178 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact182 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic10 _ _ _ fact166 fact177 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp69)))
private theorem fact183 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic15 _ _ _ fact182 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact184 : CompactSpace (sp69) :=
  propLogic18 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact185 : CompactSpace (sp60) :=
  propLogic22 _ _ _ Shared00.fact395 fact184 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact186 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic15 _ _ _ fact177 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact187 : ¬(PrespectralSpace (sp69)) :=
  propLogic1 _ _ fact177 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp69)))
private theorem fact188 : ¬(PrespectralSpace (sp60)) :=
  propLogic15 _ _ _ fact187 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact189 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic45 _ _ _ _ _ _ _ _ _ _ Shared02.fact276 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact190 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic22 _ _ _ Shared00.fact394 fact189 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact191 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic26 _ _ Shared02.fact301 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ErdosSpace)))
private theorem fact192 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic15 _ _ _ fact191 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic26 _ _ Shared02.fact278 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact194 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic15 _ _ _ fact193 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact195 : ¬(Finite (sp69)) :=
  propLogic73 _ _ Shared02.fact299 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact196 : ¬(Finite (sp60)) :=
  propLogic15 _ _ _ fact195 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact197 : ¬(Countable (sp69)) :=
  propLogic73 _ _ Shared02.fact297 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact198 : ¬(Countable (sp60)) :=
  propLogic15 _ _ _ fact197 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact199 : TopologyByExample.KCSpace (sp69) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ Shared02.fact276 Shared02.fact300 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact200 : TopologyByExample.UniqueSequentialLimitsSpace (sp69) :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp69)))
private theorem fact201 : ¬(FirstCountableTopology (sp69)) :=
  propLogic30 _ _ _ fact200 fact160 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp69)))
private theorem fact202 : ¬(FirstCountableTopology (sp60)) :=
  propLogic15 _ _ _ fact201 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact203 : ¬(SecondCountableTopology (sp69)) :=
  propLogic2 _ _ fact201 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp69)))
private theorem fact204 : ¬(SecondCountableTopology (sp60)) :=
  propLogic15 _ _ _ fact203 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact205 : ¬(BaireSpace (sp69)) :=
  propLogic113 _ _ _ _ _ _ _ _ _ _ Shared02.fact286 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact206 : ¬(BaireSpace (sp60)) :=
  propLogic15 _ _ _ fact205 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact207 : T0Space (sp69) :=
  propLogic47 _ _ Shared02.fact304 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact208 : T0Space (sp60) :=
  propLogic22 _ _ _ Shared00.fact405 fact207 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact209 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic16 _ _ _ Shared00.fact886 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact210 : ¬(T1Space (sp26)) :=
  propLogic12 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact211 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic12 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact212 : ¬(T2Space (sp26)) :=
  propLogic12 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact213 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic16 _ _ _ Shared00.fact877 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact214 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic16 _ _ _ Shared00.fact890 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact215 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic16 _ _ _ Shared00.fact885 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact216 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic16 _ _ _ Shared00.fact865 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact217 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic16 _ _ _ Shared00.fact883 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact218 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic16 _ _ _ Shared00.fact868 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact219 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic16 _ _ _ Shared00.fact870 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact220 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic23 _ _ _ Shared02.fact226 Shared00.fact875 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact221 : CompactSpace (sp26) :=
  propLogic23 _ _ _ Shared02.fact217 Shared00.fact873 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact222 : LocallyCompactSpace (sp26) :=
  propLogic23 _ _ _ Shared02.fact242 Shared00.fact881 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact223 : PrespectralSpace (sp26) :=
  propLogic23 _ _ _ Shared02.fact221 Shared00.fact874 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact224 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic23 _ _ _ Shared03.fact1118 Shared00.fact872 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact225 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic12 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact226 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic12 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact227 : ¬(Finite (sp26)) :=
  propLogic12 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact228 : ¬(Countable (sp26)) :=
  propLogic12 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact229 : ¬(FirstCountableTopology (sp26)) :=
  propLogic16 _ _ _ Shared00.fact879 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact230 : ¬(SecondCountableTopology (sp26)) :=
  propLogic12 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact231 : ¬(BaireSpace (sp26)) :=
  propLogic16 _ _ _ Shared00.fact869 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact232 : T0Space (sp26) :=
  propLogic23 _ _ _ Shared03.fact1143 Shared00.fact887 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact233 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic16 _ _ _ Shared00.fact810 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact234 : ¬(T1Space (sp38)) :=
  propLogic12 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact235 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic12 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact236 : ¬(T2Space (sp38)) :=
  propLogic12 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact237 : TopologyByExample.DSpace (sp38) :=
  propLogic23 _ _ _ Shared02.fact229 Shared00.fact793 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact238 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic16 _ _ _ Shared00.fact817 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact239 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic16 _ _ _ Shared00.fact808 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact240 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic16 _ _ _ Shared00.fact758 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact241 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic16 _ _ _ Shared00.fact805 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact242 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic16 _ _ _ Shared00.fact765 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact243 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic16 _ _ _ Shared00.fact771 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact244 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic23 _ _ _ Shared02.fact226 Shared00.fact786 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact245 : CompactSpace (sp38) :=
  propLogic23 _ _ _ Shared02.fact217 Shared00.fact778 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact246 : LocallyCompactSpace (sp38) :=
  propLogic23 _ _ _ Shared02.fact242 Shared00.fact802 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact247 : PrespectralSpace (sp38) :=
  propLogic23 _ _ _ Shared02.fact221 Shared00.fact781 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact248 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic23 _ _ _ Shared03.fact1118 Shared00.fact775 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact249 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic12 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact250 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic12 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact251 : ¬(Finite (sp38)) :=
  propLogic12 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact252 : ¬(Countable (sp38)) :=
  propLogic12 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact253 : ¬(FirstCountableTopology (sp38)) :=
  propLogic16 _ _ _ Shared00.fact799 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact254 : ¬(SecondCountableTopology (sp38)) :=
  propLogic12 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact255 : ¬(BaireSpace (sp38)) :=
  propLogic16 _ _ _ Shared00.fact770 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact256 : T0Space (sp38) :=
  propLogic23 _ _ _ Shared03.fact1143 Shared00.fact812 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact257 : TopologyByExample.TDSpace (sp42) :=
  propLogic22 _ _ _ Shared02.fact259 Shared03.fact441 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact258 : ¬(T1Space (sp42)) :=
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact259 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic15 _ _ _ Shared02.fact16 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact260 : ¬(T2Space (sp42)) :=
  propLogic15 _ _ _ Shared02.fact23 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact261 : TopologyByExample.DSpace (sp42) :=
  propLogic22 _ _ _ Shared02.fact229 Shared03.fact431 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact262 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic15 _ _ _ Shared03.fact250 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact263 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic15 _ _ _ Shared03.fact251 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact264 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic15 _ _ _ Shared03.fact420 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact265 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic15 _ _ _ Shared03.fact240 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact266 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic15 _ _ _ Shared03.fact163 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact267 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic15 _ _ _ Shared03.fact162 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact268 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic22 _ _ _ Shared02.fact226 Shared03.fact200 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact269 : CompactSpace (sp42) :=
  propLogic22 _ _ _ Shared02.fact217 Shared03.fact586 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact270 : LocallyCompactSpace (sp42) :=
  propLogic22 _ _ _ Shared02.fact242 Shared03.fact199 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact271 : PrespectralSpace (sp42) :=
  propLogic22 _ _ _ Shared02.fact221 Shared03.fact198 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact272 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic22 _ _ _ Shared03.fact1118 Shared03.fact426 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact273 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact274 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic15 _ _ _ Shared02.fact25 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact275 : ¬(Finite (sp42)) :=
  propLogic15 _ _ _ Shared03.fact433 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact276 : ¬(Countable (sp42)) :=
  propLogic20 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact277 : ¬(FirstCountableTopology (sp42)) :=
  propLogic15 _ _ _ Shared03.fact224 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact278 : ¬(SecondCountableTopology (sp42)) :=
  propLogic15 _ _ _ Shared03.fact245 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact279 : ¬(BaireSpace (sp42)) :=
  propLogic15 _ _ _ Shared03.fact423 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact280 : T0Space (sp42) :=
  propLogic22 _ _ _ Shared03.fact1143 Shared03.fact261 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact281 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact282 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact283 : TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact284 : TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact285 : TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact286 : TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact284 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact287 : TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact288 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
private theorem fact289 : ¬(DiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact290 : ¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic30 _ _ _ fact282 fact289 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact291 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic11 _ _ _ fact283 fact290 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact292 : ¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic11 _ _ _ fact283 fact290 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact293 : ¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact292 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact294 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition295 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := by
  have h582 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  exact h582
private theorem fact296 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h583 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := condition295
  propLogic1 _ _ fact294 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact297 : ¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic96 _ _ _ fact286 fact296 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact298 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic10 _ _ _ fact287 fact297 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact299 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic30 _ _ _ fact281 fact288 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact300 : ¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact297 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact301 : TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact284 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact302 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact299 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact303 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact304 : ¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact305 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
private theorem fact306 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact305 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact307 : ¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact306 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact308 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
private theorem fact309 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact308 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact310 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact309 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact311 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact306 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact312 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact313 : TopologyByExample.TDSpace (sp56) :=
  propLogic70 _ _ _ Shared02.fact931 Shared03.fact511 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact314 : ¬(T1Space (sp56)) :=
  propLogic14 _ _ _ Shared03.fact885 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact315 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact869 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact316 : ¬(T2Space (sp56)) :=
  propLogic25 _ _ _ Shared00.fact244 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact317 : TopologyByExample.DSpace (sp56) :=
  propLogic70 _ _ _ Shared03.fact544 Shared03.fact485 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact318 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic70 _ _ _ Shared00.fact584 Shared03.fact481 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact319 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic25 _ _ _ Shared03.fact516 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact320 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic25 _ _ _ Shared03.fact451 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact321 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic25 _ _ _ Shared03.fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact322 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic25 _ _ _ Shared03.fact455 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact323 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic25 _ _ _ Shared03.fact454 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact324 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic25 _ _ _ Shared03.fact482 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact325 : ¬(CompactSpace (sp56)) :=
  propLogic25 _ _ _ Shared03.fact462 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact326 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic25 _ _ _ Shared03.fact453 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact327 : ¬(PrespectralSpace (sp56)) :=
  propLogic25 _ _ _ Shared03.fact474 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact328 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic14 _ _ _ Shared03.fact530 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact329 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic25 _ _ _ Shared03.fact504 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact330 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic25 _ _ _ Shared00.fact246 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact331 : ¬(Finite (sp56)) :=
  propLogic25 _ _ _ Shared03.fact487 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact332 : Countable (sp56) :=
  propLogic70 _ _ _ Shared03.fact540 Shared03.fact458 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact333 : ¬(FirstCountableTopology (sp56)) :=
  propLogic25 _ _ _ Shared03.fact491 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact334 : ¬(SecondCountableTopology (sp56)) :=
  propLogic25 _ _ _ Shared03.fact514 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact335 : ¬(BaireSpace (sp56)) :=
  propLogic25 _ _ _ Shared03.fact466 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact336 : T0Space (sp56) :=
  propLogic70 _ _ _ Shared03.fact567 Shared03.fact519 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp67)))
private theorem fact337 : TopologyByExample.TDSpace (sp35) :=
  propLogic24 _ _ fact313 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition338 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h661 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition339 : Nonempty (sp56) := by
  have h662 : Nonempty TopologyByExample.PosetTwoZeros := condition338
  let : Nonempty TopologyByExample.PosetTwoZeros := h662
  have h660 : Nonempty (sp56) := inferInstance
  exact h660
private theorem fact340 : ¬(T1Space (sp35)) :=
  have _h663 : Nonempty (sp56) := condition339
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact341 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h666 : Nonempty (sp56) := condition339
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact342 : ¬(T2Space (sp35)) :=
  have _h669 : Nonempty (sp56) := condition339
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact343 : TopologyByExample.DSpace (sp35) :=
  propLogic24 _ _ fact317 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact344 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic24 _ _ fact318 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact345 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic17 _ _ fact319 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact346 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic17 _ _ fact320 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact347 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic17 _ _ fact321 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact348 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic17 _ _ fact322 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact349 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic17 _ _ fact323 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact350 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic17 _ _ fact324 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact351 : CompactSpace (sp35) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact352 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic17 _ _ fact326 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact353 : ¬(PrespectralSpace (sp35)) :=
  propLogic17 _ _ fact327 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact354 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic17 _ _ fact328 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact355 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic17 _ _ fact329 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact356 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h698 : Nonempty (sp56) := condition339
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact357 : ¬(Finite (sp35)) :=
  propLogic17 _ _ fact331 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact358 : Countable (sp35) :=
  propLogic24 _ _ fact332 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact359 : ¬(FirstCountableTopology (sp35)) :=
  propLogic17 _ _ fact333 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact360 : ¬(SecondCountableTopology (sp35)) :=
  propLogic17 _ _ fact334 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact361 : ¬(BaireSpace (sp35)) :=
  propLogic17 _ _ fact335 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact362 : T0Space (sp35) :=
  propLogic24 _ _ fact336 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact363 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic14 _ _ _ Shared03.fact158 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact364 : ¬(T1Space (sp52)) :=
  propLogic14 _ _ _ Shared03.fact760 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact365 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic14 _ _ _ Shared02.fact983 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact366 : ¬(T2Space (sp52)) :=
  propLogic25 _ _ _ Shared00.fact244 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact367 : TopologyByExample.DSpace (sp52) :=
  propLogic70 _ _ _ Shared03.fact545 Shared03.fact485 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact368 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic70 _ _ _ Shared03.fact601 Shared03.fact481 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact369 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic25 _ _ _ Shared03.fact516 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact370 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic25 _ _ _ Shared03.fact451 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact371 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic25 _ _ _ Shared03.fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact372 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic25 _ _ _ Shared03.fact455 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact373 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic25 _ _ _ Shared03.fact454 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact374 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic25 _ _ _ Shared03.fact482 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact375 : ¬(CompactSpace (sp52)) :=
  propLogic25 _ _ _ Shared03.fact462 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact376 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic25 _ _ _ Shared03.fact453 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact377 : ¬(PrespectralSpace (sp52)) :=
  propLogic25 _ _ _ Shared03.fact474 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact378 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic70 _ _ _ Shared03.fact176 Shared03.fact471 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact379 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic25 _ _ _ Shared03.fact504 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic25 _ _ _ Shared00.fact246 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact381 : ¬(Finite (sp52)) :=
  propLogic25 _ _ _ Shared03.fact487 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact382 : Countable (sp52) :=
  propLogic70 _ _ _ Shared03.fact208 Shared03.fact458 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact383 : ¬(FirstCountableTopology (sp52)) :=
  propLogic25 _ _ _ Shared03.fact491 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact384 : ¬(SecondCountableTopology (sp52)) :=
  propLogic25 _ _ _ Shared03.fact514 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact385 : ¬(BaireSpace (sp52)) :=
  propLogic25 _ _ _ Shared03.fact466 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact386 : T0Space (sp52) :=
  propLogic70 _ _ _ Shared03.fact157 Shared03.fact519 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact387 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic17 _ _ fact363 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition388 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h764 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h764
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition389 : Nonempty (sp52) := by
  have h765 : Nonempty TopologyByExample.NatTopScottSpace := condition388
  let : Nonempty TopologyByExample.NatTopScottSpace := h765
  have h763 : Nonempty (sp52) := inferInstance
  exact h763
private theorem fact390 : ¬(T1Space (sp32)) :=
  have _h766 : Nonempty (sp52) := condition389
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact391 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h769 : Nonempty (sp52) := condition389
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact392 : ¬(T2Space (sp32)) :=
  have _h772 : Nonempty (sp52) := condition389
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact393 : TopologyByExample.DSpace (sp32) :=
  propLogic24 _ _ fact367 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact394 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic24 _ _ fact368 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact395 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic17 _ _ fact369 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact396 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic17 _ _ fact370 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact397 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic17 _ _ fact371 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact398 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic17 _ _ fact372 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact399 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic17 _ _ fact373 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact400 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic17 _ _ fact374 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact401 : CompactSpace (sp32) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact402 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic17 _ _ fact376 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact403 : ¬(PrespectralSpace (sp32)) :=
  propLogic17 _ _ fact377 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact404 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic24 _ _ fact378 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact405 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic17 _ _ fact379 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact406 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h801 : Nonempty (sp52) := condition389
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact407 : ¬(Finite (sp32)) :=
  propLogic17 _ _ fact381 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact408 : Countable (sp32) :=
  propLogic24 _ _ fact382 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact409 : ¬(FirstCountableTopology (sp32)) :=
  propLogic17 _ _ fact383 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact410 : ¬(SecondCountableTopology (sp32)) :=
  propLogic17 _ _ fact384 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact411 : ¬(BaireSpace (sp32)) :=
  propLogic17 _ _ fact385 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact412 : T0Space (sp32) :=
  propLogic24 _ _ fact386 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact413 : TopologyByExample.TDSpace (sp31) :=
  propLogic22 _ _ _ Shared02.fact259 Shared03.fact973 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(T1Space (sp31)) :=
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic20 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact416 : ¬(T2Space (sp31)) :=
  propLogic20 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact417 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic15 _ _ _ Shared03.fact955 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact418 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic15 _ _ _ Shared03.fact980 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact419 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic15 _ _ _ Shared03.fact972 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact420 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic15 _ _ _ Shared03.fact935 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact421 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic15 _ _ _ Shared03.fact967 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact422 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic15 _ _ _ Shared03.fact936 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact423 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic15 _ _ _ Shared03.fact941 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact424 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic22 _ _ _ Shared02.fact226 Shared03.fact949 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact425 : CompactSpace (sp31) :=
  propLogic22 _ _ _ Shared02.fact217 Shared03.fact945 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact426 : LocallyCompactSpace (sp31) :=
  propLogic22 _ _ _ Shared02.fact242 Shared03.fact963 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact427 : ¬(PrespectralSpace (sp31)) :=
  propLogic15 _ _ _ Shared03.fact946 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact428 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic15 _ _ _ Shared03.fact943 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic20 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact431 : ¬(Finite (sp31)) :=
  propLogic20 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact432 : ¬(Countable (sp31)) :=
  propLogic20 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact433 : FirstCountableTopology (sp31) :=
  propLogic22 _ _ _ Shared03.fact1126 Shared03.fact960 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact434 : ¬(SecondCountableTopology (sp31)) :=
  propLogic20 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact435 : ¬(BaireSpace (sp31)) :=
  propLogic15 _ _ _ Shared03.fact937 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact436 : T0Space (sp31) :=
  propLogic22 _ _ _ Shared03.fact1143 Shared03.fact975 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact437 : TopologyByExample.TDSpace (sp23) :=
  propLogic23 _ _ _ Shared02.fact259 Shared00.fact681 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact438 : ¬(T1Space (sp23)) :=
  propLogic12 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact439 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic12 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact440 : ¬(T2Space (sp23)) :=
  propLogic12 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact441 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic16 _ _ _ Shared00.fact668 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact442 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic16 _ _ _ Shared00.fact686 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact443 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic16 _ _ _ Shared00.fact680 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact444 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic16 _ _ _ Shared00.fact655 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact445 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic16 _ _ _ Shared00.fact678 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact446 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic16 _ _ _ Shared00.fact658 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact447 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic16 _ _ _ Shared00.fact660 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact448 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic23 _ _ _ Shared02.fact226 Shared00.fact665 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact449 : CompactSpace (sp23) :=
  propLogic23 _ _ _ Shared02.fact217 Shared00.fact663 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : LocallyCompactSpace (sp23) :=
  propLogic23 _ _ _ Shared02.fact242 Shared00.fact674 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact451 : PrespectralSpace (sp23) :=
  propLogic23 _ _ _ Shared02.fact221 Shared00.fact664 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact452 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic16 _ _ _ Shared00.fact661 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact453 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic12 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact454 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic12 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact455 : ¬(Finite (sp23)) :=
  propLogic12 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact456 : ¬(Countable (sp23)) :=
  propLogic12 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact457 : FirstCountableTopology (sp23) :=
  propLogic23 _ _ _ Shared03.fact1126 Shared00.fact671 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact458 : ¬(SecondCountableTopology (sp23)) :=
  propLogic12 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact459 : ¬(BaireSpace (sp23)) :=
  propLogic16 _ _ _ Shared00.fact659 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : T0Space (sp23) :=
  propLogic23 _ _ _ Shared03.fact1143 Shared00.fact682 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact461 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic15 _ _ _ Shared03.fact757 («conditional_rule.sum-t-d» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact462 : ¬(T1Space (sp6)) :=
  propLogic15 _ _ _ Shared03.fact761 («conditional_rule.sum-t1» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact463 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic15 _ _ _ Shared03.fact750 («conditional_rule.sum-kc-space» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact464 : ¬(T2Space (sp6)) :=
  propLogic15 _ _ _ Shared03.fact763 («conditional_rule.sum-t2» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact465 : TopologyByExample.DSpace (sp46) :=
  propLogic32 _ _ _ Shared02.fact229 Shared03.fact60 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact466 : TopologyByExample.DSpace (sp6) :=
  propLogic22 _ _ _ fact465 Shared03.fact741 («conditional_rule.sum-d-space» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact467 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic15 _ _ _ Shared03.fact764 («conditional_rule.sum-well-filtered» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact468 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic15 _ _ _ Shared03.fact756 («conditional_rule.sum-sober» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact469 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic15 _ _ _ Shared03.fact716 («conditional_rule.sum-alexandrov» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact470 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic15 _ _ _ Shared03.fact754 («conditional_rule.sum-scott» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact471 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic15 _ _ _ Shared03.fact723 («conditional_rule.sum-b-space» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact472 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic15 _ _ _ Shared03.fact729 («conditional_rule.sum-c-space» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic32 _ _ _ Shared02.fact226 Shared03.fact58 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact474 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic22 _ _ _ fact473 Shared03.fact739 («conditional_rule.sum-core-compact» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact475 : CompactSpace (sp46) :=
  propLogic32 _ _ _ Shared02.fact217 Shared03.fact57 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact476 : CompactSpace (sp6) :=
  propLogic22 _ _ _ fact475 Shared03.fact734 («conditional_rule.sum-compact» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact477 : LocallyCompactSpace (sp46) :=
  propLogic32 _ _ _ Shared02.fact242 Shared03.fact52 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact478 : LocallyCompactSpace (sp6) :=
  propLogic22 _ _ _ fact477 Shared03.fact751 («conditional_rule.sum-locally-compact» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact479 : PrespectralSpace (sp46) :=
  propLogic32 _ _ _ Shared02.fact221 Shared03.fact51 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact480 : PrespectralSpace (sp6) :=
  propLogic22 _ _ _ fact479 Shared03.fact736 («conditional_rule.sum-compact-open-basis» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition481 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h954 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h954
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition482 : Nonempty (sp65) := by
  have h955 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition481
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h955
  have h953 : Nonempty (sp65) := inferInstance
  exact h953
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition483 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h957 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h957
private theorem fact484 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  have _h956 : Nonempty (sp65) := condition482
  have _h958 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic51 _ _ _ _ _ Shared03.fact56 («conditional_rule.product-coherent-transfers» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact485 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic20 _ _ _ fact484 («conditional_rule.sum-coherent» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact486 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  have _h963 : Nonempty (sp65) := condition482
  have _h964 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact65 («conditional_rule.product-noetherian» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact487 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic20 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact488 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic15 _ _ _ Shared03.fact767 («conditional_rule.sum-zero-dimensional» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact489 : ¬(Finite (sp6)) :=
  propLogic15 _ _ _ Shared03.fact745 («conditional_rule.sum-finite» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact490 : ¬(Countable (sp46)) :=
  have _h973 : Nonempty (sp65) := condition482
  have _h974 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact59 («conditional_rule.product-countable» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact491 : ¬(Countable (sp6)) :=
  propLogic20 _ _ _ fact490 («conditional_rule.sum-countable» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact492 : FirstCountableTopology (sp46) :=
  propLogic32 _ _ _ Shared03.fact1126 Shared03.fact63 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact493 : FirstCountableTopology (sp6) :=
  propLogic22 _ _ _ fact492 Shared03.fact748 («conditional_rule.sum-first-countable» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact494 : ¬(SecondCountableTopology (sp46)) :=
  have _h983 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic26 _ _ Shared03.fact1136 («conditional_rule.product-second-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact495 : ¬(SecondCountableTopology (sp6)) :=
  propLogic20 _ _ _ fact494 («conditional_rule.sum-second-countable» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact496 : ¬(BaireSpace (sp6)) :=
  propLogic15 _ _ _ Shared03.fact728 («conditional_rule.sum-baire» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact497 : T0Space (sp46) :=
  propLogic32 _ _ _ Shared03.fact1143 Shared03.fact68 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact498 : T0Space (sp6) :=
  propLogic22 _ _ _ fact497 Shared03.fact759 («conditional_rule.sum-t0» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact499 : TopologyByExample.TDSpace (sp33) :=
  propLogic23 _ _ _ Shared02.fact259 Shared02.fact780 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact500 : ¬(T1Space (sp33)) :=
  propLogic12 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact501 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic12 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact502 : ¬(T2Space (sp33)) :=
  propLogic12 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact503 : TopologyByExample.DSpace (sp33) :=
  propLogic23 _ _ _ Shared02.fact229 Shared02.fact759 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact504 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic16 _ _ _ Shared02.fact787 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact505 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic16 _ _ _ Shared02.fact777 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact506 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic16 _ _ _ Shared02.fact730 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact507 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic16 _ _ _ Shared02.fact773 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact508 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic16 _ _ _ Shared02.fact733 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact509 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic16 _ _ _ Shared02.fact740 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact510 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic23 _ _ _ Shared02.fact226 Shared02.fact754 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact511 : CompactSpace (sp33) :=
  propLogic23 _ _ _ Shared02.fact217 Shared02.fact745 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact512 : LocallyCompactSpace (sp33) :=
  propLogic23 _ _ _ Shared02.fact242 Shared02.fact769 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact513 : PrespectralSpace (sp33) :=
  propLogic23 _ _ _ Shared02.fact221 Shared02.fact749 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact514 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic16 _ _ _ Shared02.fact742 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact515 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic12 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact516 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic12 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact517 : ¬(Finite (sp33)) :=
  propLogic12 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact518 : ¬(Countable (sp33)) :=
  propLogic12 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact519 : FirstCountableTopology (sp33) :=
  propLogic23 _ _ _ Shared03.fact1126 Shared02.fact766 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact520 : ¬(SecondCountableTopology (sp33)) :=
  propLogic12 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact521 : ¬(BaireSpace (sp33)) :=
  propLogic16 _ _ _ Shared02.fact739 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact522 : T0Space (sp33) :=
  propLogic23 _ _ _ Shared03.fact1143 Shared02.fact783 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact523 : TopologyByExample.TDSpace (sp55) :=
  propLogic23 _ _ _ Shared00.fact177 Shared02.fact780 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact524 : T1Space (sp55) :=
  propLogic23 _ _ _ Shared00.fact171 Shared02.fact784 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact525 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic16 _ _ _ Shared02.fact768 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact526 : ¬(T2Space (sp55)) :=
  propLogic16 _ _ _ Shared02.fact786 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact527 : TopologyByExample.DSpace (sp55) :=
  propLogic23 _ _ _ Shared00.fact192 Shared02.fact759 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact528 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic16 _ _ _ Shared02.fact787 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact529 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic16 _ _ _ Shared02.fact777 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact530 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic12 _ _ _ Shared00.fact176 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact531 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic12 _ _ _ Shared00.fact197 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact532 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic12 _ _ _ Shared00.fact179 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact533 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic12 _ _ _ Shared00.fact178 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact534 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic23 _ _ _ Shared00.fact190 Shared02.fact754 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact535 : CompactSpace (sp55) :=
  propLogic23 _ _ _ Shared00.fact183 Shared02.fact745 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact536 : LocallyCompactSpace (sp55) :=
  propLogic23 _ _ _ Shared00.fact188 Shared02.fact769 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact537 : PrespectralSpace (sp55) :=
  propLogic23 _ _ _ Shared00.fact189 Shared02.fact749 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact538 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic16 _ _ _ Shared02.fact742 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact539 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic12 _ _ _ Shared00.fact196 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact540 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic16 _ _ _ Shared02.fact788 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact541 : ¬(Finite (sp55)) :=
  propLogic12 _ _ _ Shared00.fact193 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact542 : ¬(Countable (sp55)) :=
  propLogic12 _ _ _ Shared00.fact191 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact543 : FirstCountableTopology (sp55) :=
  propLogic23 _ _ _ Shared00.fact194 Shared02.fact766 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact544 : ¬(SecondCountableTopology (sp55)) :=
  propLogic12 _ _ _ Shared00.fact173 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact545 : ¬(BaireSpace (sp55)) :=
  propLogic16 _ _ _ Shared02.fact739 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact546 : T0Space (sp55) :=
  propLogic23 _ _ _ Shared00.fact198 Shared02.fact783 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact547 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic12 _ _ _ Shared03.fact679 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact548 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic15 _ _ _ fact547 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact549 : ¬(T1Space (sp2)) :=
  propLogic20 _ _ _ Shared03.fact976 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact550 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic20 _ _ _ Shared03.fact961 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact551 : ¬(T2Space (sp2)) :=
  propLogic20 _ _ _ Shared03.fact978 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact552 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic20 _ _ _ Shared03.fact216 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact553 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic20 _ _ _ Shared03.fact970 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact554 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic20 _ _ _ Shared03.fact971 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact555 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic12 _ _ _ Shared03.fact680 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact556 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic15 _ _ _ fact555 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact557 : TopologyByExample.CSpace (sp43) :=
  propLogic32 _ _ _ Shared02.fact213 Shared03.fact399 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact558 : TopologyByExample.DSpace (sp43) :=
  propLogic32 _ _ _ Shared02.fact229 Shared03.fact406 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact559 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic39 _ _ _ fact557 fact558 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp43)))
private theorem fact560 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact1106 fact559 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact561 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic22 _ _ _ Shared03.fact1170 fact560 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact562 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic12 _ _ _ Shared03.fact684 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact563 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic15 _ _ _ fact562 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact564 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic12 _ _ _ Shared03.fact683 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact565 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic15 _ _ _ fact564 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact566 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic32 _ _ _ Shared02.fact226 Shared03.fact404 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact567 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact699 fact566 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact568 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic22 _ _ _ Shared03.fact203 fact567 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact569 : CompactSpace (sp43) :=
  propLogic32 _ _ _ Shared02.fact217 Shared03.fact401 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact570 : CompactSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact696 fact569 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact571 : CompactSpace (sp2) :=
  propLogic22 _ _ _ Shared03.fact633 fact570 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact572 : LocallyCompactSpace (sp43) :=
  propLogic32 _ _ _ Shared02.fact242 Shared03.fact403 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact573 : LocallyCompactSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact689 fact572 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact574 : LocallyCompactSpace (sp2) :=
  propLogic22 _ _ _ Shared03.fact202 fact573 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact575 : PrespectralSpace (sp43) :=
  propLogic32 _ _ _ Shared02.fact221 Shared03.fact402 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact576 : PrespectralSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact688 fact575 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact577 : PrespectralSpace (sp2) :=
  propLogic22 _ _ _ Shared03.fact636 fact576 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition578 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1154 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1154
private theorem fact579 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have _h1153 : Nonempty (sp65) := condition482
  have _h1155 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic51 _ _ _ _ _ Shared03.fact400 («conditional_rule.product-coherent-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact580 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic16 _ _ _ fact579 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact581 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic15 _ _ _ fact580 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact582 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h1162 : Nonempty (sp65) := condition482
  have _h1163 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.product-noetherian» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact583 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic16 _ _ _ fact582 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact584 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic15 _ _ _ fact583 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact585 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic20 _ _ _ Shared03.fact982 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact586 : ¬(Finite (sp2)) :=
  propLogic20 _ _ _ Shared03.fact956 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact587 : ¬(Countable (sp43)) :=
  have _h1174 : Nonempty (sp65) := condition482
  have _h1175 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic20 _ _ _ Shared02.fact228 («conditional_rule.product-countable» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact588 : ¬(Countable (sp12)) :=
  propLogic16 _ _ _ fact587 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact589 : ¬(Countable (sp2)) :=
  propLogic15 _ _ _ fact588 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact590 : FirstCountableTopology (sp43) :=
  propLogic32 _ _ _ Shared03.fact1126 Shared03.fact408 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact591 : FirstCountableTopology (sp12) :=
  propLogic23 _ _ _ Shared03.fact703 fact590 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact592 : FirstCountableTopology (sp2) :=
  propLogic22 _ _ _ Shared03.fact650 fact591 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact593 : ¬(SecondCountableTopology (sp43)) :=
  have _h1188 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic26 _ _ Shared03.fact1136 («conditional_rule.product-second-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact594 : ¬(SecondCountableTopology (sp12)) :=
  propLogic16 _ _ _ fact593 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact595 : ¬(SecondCountableTopology (sp2)) :=
  propLogic15 _ _ _ fact594 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact596 : ¬(BaireSpace (sp2)) :=
  propLogic20 _ _ _ Shared03.fact623 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact597 : T0Space (sp43) :=
  propLogic32 _ _ _ Shared03.fact1143 Shared03.fact413 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact598 : T0Space (sp12) :=
  propLogic23 _ _ _ Shared03.fact678 fact597 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact599 : T0Space (sp2) :=
  propLogic22 _ _ _ Shared03.fact262 fact598 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact600 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic16 _ _ _ Shared02.fact1259 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact601 : ¬(T1Space (sp5)) :=
  propLogic12 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact602 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic12 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact603 : ¬(T2Space (sp5)) :=
  propLogic12 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact604 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic16 _ _ _ Shared02.fact1245 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact605 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic16 _ _ _ Shared02.fact1264 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact606 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic16 _ _ _ Shared02.fact1258 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact607 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic16 _ _ _ Shared02.fact1230 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact608 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic23 _ _ _ Shared03.fact1132 Shared02.fact1255 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact609 : TopologyByExample.BSpace (sp5) :=
  propLogic23 _ _ _ Shared02.fact203 Shared02.fact1232 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact610 : TopologyByExample.CSpace (sp5) :=
  propLogic23 _ _ _ Shared02.fact213 Shared02.fact1235 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact611 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic23 _ _ _ Shared02.fact226 Shared02.fact1243 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact612 : CompactSpace (sp5) :=
  propLogic23 _ _ _ Shared02.fact217 Shared02.fact1239 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact613 : LocallyCompactSpace (sp5) :=
  propLogic23 _ _ _ Shared02.fact242 Shared02.fact1252 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact614 : PrespectralSpace (sp5) :=
  propLogic23 _ _ _ Shared02.fact221 Shared02.fact1241 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact615 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic16 _ _ _ Shared02.fact1236 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact616 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic12 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact617 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic12 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact618 : ¬(Finite (sp5)) :=
  propLogic12 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact619 : ¬(Countable (sp5)) :=
  propLogic12 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact620 : FirstCountableTopology (sp5) :=
  propLogic23 _ _ _ Shared03.fact1126 Shared02.fact1247 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact621 : ¬(SecondCountableTopology (sp5)) :=
  propLogic12 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact622 : ¬(BaireSpace (sp5)) :=
  propLogic16 _ _ _ Shared02.fact1233 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact623 : T0Space (sp5) :=
  propLogic23 _ _ _ Shared03.fact1143 Shared02.fact1260 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact624 : TopologyByExample.TDSpace (sp43) :=
  propLogic32 _ _ _ Shared02.fact259 Shared03.fact414 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact625 : TopologyByExample.TDSpace (sp18) :=
  propLogic22 _ _ _ Shared03.fact663 fact624 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact626 : ¬(T1Space (sp18)) :=
  propLogic20 _ _ _ Shared03.fact976 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact627 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact961 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact628 : ¬(T2Space (sp18)) :=
  propLogic20 _ _ _ Shared03.fact978 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact629 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact216 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact630 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact970 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact631 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact971 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact632 : AlexandrovDiscrete (sp65) :=
  propLogic78 _ _ _ Shared03.fact304 Shared02.fact201 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact633 : AlexandrovDiscrete (sp43) :=
  propLogic32 _ _ _ fact632 Shared03.fact397 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact634 : AlexandrovDiscrete (sp18) :=
  propLogic22 _ _ _ Shared03.fact201 fact633 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact635 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic22 _ _ _ Shared03.fact1170 fact559 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact636 : TopologyByExample.BSpace (sp43) :=
  propLogic32 _ _ _ Shared02.fact203 Shared03.fact398 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact637 : TopologyByExample.BSpace (sp18) :=
  propLogic22 _ _ _ Shared03.fact621 fact636 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact638 : TopologyByExample.CSpace (sp18) :=
  propLogic22 _ _ _ Shared03.fact627 fact557 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact639 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic22 _ _ _ Shared03.fact203 fact566 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact640 : CompactSpace (sp18) :=
  propLogic22 _ _ _ Shared03.fact633 fact569 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact641 : LocallyCompactSpace (sp18) :=
  propLogic22 _ _ _ Shared03.fact202 fact572 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact642 : PrespectralSpace (sp18) :=
  propLogic22 _ _ _ Shared03.fact636 fact575 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact643 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic15 _ _ _ fact579 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact644 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic15 _ _ _ fact582 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact645 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact982 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact646 : ¬(Finite (sp18)) :=
  propLogic20 _ _ _ Shared03.fact956 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact647 : ¬(Countable (sp18)) :=
  propLogic15 _ _ _ fact587 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact648 : FirstCountableTopology (sp18) :=
  propLogic22 _ _ _ Shared03.fact650 fact590 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact649 : ¬(SecondCountableTopology (sp18)) :=
  propLogic15 _ _ _ fact593 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact650 : ¬(BaireSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact623 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact651 : T0Space (sp18) :=
  propLogic22 _ _ _ Shared03.fact262 fact597 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact652 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic15 _ _ _ Shared01.fact1186 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact653 : ¬(T1Space (sp20)) :=
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact654 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic20 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact655 : ¬(T2Space (sp20)) :=
  propLogic20 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact656 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic15 _ _ _ Shared01.fact1174 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact657 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic15 _ _ _ Shared01.fact1175 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact658 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic15 _ _ _ Shared01.fact1178 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact659 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic22 _ _ _ Shared02.fact226 Shared01.fact1184 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact660 : ¬(CompactSpace (sp20)) :=
  propLogic15 _ _ _ Shared01.fact1179 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact661 : LocallyCompactSpace (sp20) :=
  propLogic22 _ _ _ Shared02.fact242 Shared01.fact1185 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact662 : ¬(PrespectralSpace (sp20)) :=
  propLogic15 _ _ _ Shared01.fact1180 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact663 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact664 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic20 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact665 : ¬(Finite (sp20)) :=
  propLogic20 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact666 : ¬(Countable (sp20)) :=
  propLogic20 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact667 : ¬(BaireSpace (sp20)) :=
  propLogic15 _ _ _ Shared01.fact1176 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact668 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic25 _ _ _ Shared03.fact1243 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact669 : ¬(T1Space (sp51)) :=
  propLogic14 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact670 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic14 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact671 : ¬(T2Space (sp51)) :=
  propLogic14 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact672 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic25 _ _ _ Shared03.fact1123 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact673 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic25 _ _ _ Shared03.fact1139 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact674 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic25 _ _ _ Shared03.fact1140 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact675 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic25 _ _ _ Shared01.fact980 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact676 : TopologyByExample.ScottTopologySpace (sp51) :=
  propLogic70 _ _ _ Shared03.fact1132 Shared03.fact1133 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact677 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic25 _ _ _ Shared01.fact982 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact678 : TopologyByExample.CSpace (sp51) :=
  propLogic70 _ _ _ Shared02.fact213 Shared03.fact1217 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact679 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic70 _ _ _ Shared02.fact226 Shared03.fact1219 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact680 : ¬(CompactSpace (sp51)) :=
  propLogic25 _ _ _ Shared01.fact985 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact681 : LocallyCompactSpace (sp51) :=
  propLogic70 _ _ _ Shared02.fact242 Shared03.fact1218 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact682 : ¬(PrespectralSpace (sp51)) :=
  propLogic25 _ _ _ Shared01.fact981 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact683 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic70 _ _ _ Shared03.fact1118 Shared03.fact1119 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact684 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic14 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact685 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic14 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact686 : ¬(Finite (sp51)) :=
  propLogic14 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact687 : ¬(Countable (sp51)) :=
  propLogic14 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact688 : FirstCountableTopology (sp51) :=
  propLogic70 _ _ _ Shared03.fact1126 Shared03.fact1128 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact689 : ¬(SecondCountableTopology (sp51)) :=
  propLogic14 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact690 : ¬(BaireSpace (sp51)) :=
  propLogic25 _ _ _ Shared02.fact942 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact691 : T0Space (sp51) :=
  propLogic70 _ _ _ Shared03.fact1143 Shared03.fact1138 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact692 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic17 _ _ fact652 («conditional_rule.open-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition693 : Nonempty (sp20) := by
  have h1388 : Nonempty (sp65) := condition482
  let : Nonempty (sp65) := h1388
  have h1387 : Nonempty (sp20) := inferInstance
  exact h1387
private theorem fact694 : ¬(T1Space (sp4)) :=
  have _h1389 : Nonempty (sp20) := condition693
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp20)))
private theorem fact695 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1392 : Nonempty (sp20) := condition693
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp20)))
private theorem fact696 : ¬(T2Space (sp4)) :=
  have _h1395 : Nonempty (sp20) := condition693
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp20)))
private theorem fact697 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic17 _ _ fact656 («conditional_rule.open-extension-alexandrov» (X := (sp20)))
private theorem fact698 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic17 _ _ fact657 («conditional_rule.open-extension-b-space» (X := (sp20)))
private theorem fact699 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic17 _ _ fact658 («conditional_rule.open-extension-c-space» (X := (sp20)))
private theorem fact700 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic24 _ _ fact659 («conditional_rule.open-extension-core-compact» (X := (sp20)))
private theorem fact701 : LocallyCompactSpace (sp4) :=
  propLogic24 _ _ fact661 («conditional_rule.open-extension-locally-compact» (X := (sp20)))
private theorem fact702 : ¬(PrespectralSpace (sp4)) :=
  propLogic17 _ _ fact662 («conditional_rule.open-extension-compact-open-basis» (X := (sp20)))
private theorem fact703 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic17 _ _ fact663 («conditional_rule.open-extension-noetherian» (X := (sp20)))
private theorem fact704 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1412 : Nonempty (sp20) := condition693
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact705 : ¬(Finite (sp4)) :=
  propLogic17 _ _ fact665 («conditional_rule.open-extension-finite» (X := (sp20)))
private theorem fact706 : ¬(Countable (sp4)) :=
  propLogic17 _ _ fact666 («conditional_rule.open-extension-countable» (X := (sp20)))
private theorem fact707 : ¬(BaireSpace (sp4)) :=
  propLogic17 _ _ fact667 («conditional_rule.open-extension-baire» (X := (sp20)))
private theorem fact708 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic17 _ _ fact668 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition709 : Nonempty (sp51) := by
  have h1424 : Nonempty (sp65) := condition482
  let : Nonempty (sp65) := h1424
  have h1423 : Nonempty (sp51) := inferInstance
  exact h1423
private theorem fact710 : ¬(T1Space (sp29)) :=
  have _h1425 : Nonempty (sp51) := condition709
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact711 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1428 : Nonempty (sp51) := condition709
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact712 : ¬(T2Space (sp29)) :=
  have _h1431 : Nonempty (sp51) := condition709
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact713 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic17 _ _ fact672 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact714 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic17 _ _ fact673 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact715 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic17 _ _ fact674 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact716 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic17 _ _ fact675 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact717 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic24 _ _ fact676 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact718 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic17 _ _ fact677 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact719 : TopologyByExample.CSpace (sp29) :=
  propLogic24 _ _ fact678 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact720 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic24 _ _ fact679 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact721 : CompactSpace (sp29) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact722 : LocallyCompactSpace (sp29) :=
  propLogic24 _ _ fact681 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact723 : ¬(PrespectralSpace (sp29)) :=
  propLogic17 _ _ fact682 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact724 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic24 _ _ fact683 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact725 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic17 _ _ fact684 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact726 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1460 : Nonempty (sp51) := condition709
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact727 : ¬(Finite (sp29)) :=
  propLogic17 _ _ fact686 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact728 : ¬(Countable (sp29)) :=
  propLogic17 _ _ fact687 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact729 : FirstCountableTopology (sp29) :=
  propLogic24 _ _ fact688 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact730 : ¬(SecondCountableTopology (sp29)) :=
  propLogic17 _ _ fact689 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact731 : ¬(BaireSpace (sp29)) :=
  propLogic17 _ _ fact690 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact732 : T0Space (sp29) :=
  propLogic24 _ _ fact691 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact733 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic16 _ _ _ Shared03.fact757 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact734 : ¬(T1Space (sp37)) :=
  propLogic12 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact735 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic12 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact736 : ¬(T2Space (sp37)) :=
  propLogic12 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact737 : TopologyByExample.DSpace (sp37) :=
  propLogic23 _ _ _ Shared02.fact229 Shared03.fact741 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact738 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic16 _ _ _ Shared03.fact764 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact739 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic16 _ _ _ Shared03.fact756 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact740 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic16 _ _ _ Shared03.fact716 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact741 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic16 _ _ _ Shared03.fact754 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact742 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic16 _ _ _ Shared03.fact723 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact743 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic16 _ _ _ Shared03.fact729 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact744 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic23 _ _ _ Shared02.fact226 Shared03.fact739 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact745 : CompactSpace (sp37) :=
  propLogic23 _ _ _ Shared02.fact217 Shared03.fact734 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact746 : LocallyCompactSpace (sp37) :=
  propLogic23 _ _ _ Shared02.fact242 Shared03.fact751 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact747 : PrespectralSpace (sp37) :=
  propLogic23 _ _ _ Shared02.fact221 Shared03.fact736 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact748 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact1118 Shared03.fact732 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact749 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic12 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact750 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic12 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact751 : ¬(Finite (sp37)) :=
  propLogic12 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact752 : ¬(Countable (sp37)) :=
  propLogic12 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact753 : FirstCountableTopology (sp37) :=
  propLogic23 _ _ _ Shared03.fact1126 Shared03.fact748 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact754 : ¬(SecondCountableTopology (sp37)) :=
  propLogic12 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact755 : ¬(BaireSpace (sp37)) :=
  propLogic16 _ _ _ Shared03.fact728 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact756 : T0Space (sp37) :=
  propLogic23 _ _ _ Shared03.fact1143 Shared03.fact759 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact757 : TopologyByExample.TDSpace (sp59) :=
  propLogic22 _ _ _ Shared02.fact259 Shared03.fact752 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact758 : ¬(T1Space (sp59)) :=
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact759 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact749 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact760 : ¬(T2Space (sp59)) :=
  propLogic15 _ _ _ Shared03.fact762 («conditional_rule.sum-t2» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact761 : TopologyByExample.DSpace (sp59) :=
  propLogic22 _ _ _ Shared02.fact229 Shared03.fact718 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact762 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact719 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact763 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact720 («conditional_rule.sum-sober» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact764 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic15 _ _ _ Shared03.fact714 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact765 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact753 («conditional_rule.sum-scott» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact766 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact722 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact767 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact721 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact768 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic22 _ _ _ Shared02.fact226 Shared03.fact738 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact769 : CompactSpace (sp59) :=
  propLogic22 _ _ _ Shared02.fact217 Shared03.fact733 («conditional_rule.sum-compact» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact770 : LocallyCompactSpace (sp59) :=
  propLogic22 _ _ _ Shared02.fact242 Shared03.fact737 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact771 : PrespectralSpace (sp59) :=
  propLogic22 _ _ _ Shared02.fact221 Shared03.fact735 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact772 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic22 _ _ _ Shared03.fact1118 Shared01.fact270 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact773 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact774 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact766 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact775 : ¬(Finite (sp59)) :=
  propLogic15 _ _ _ Shared03.fact744 («conditional_rule.sum-finite» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact776 : ¬(Countable (sp59)) :=
  propLogic20 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact777 : FirstCountableTopology (sp59) :=
  propLogic22 _ _ _ Shared03.fact1126 Shared03.fact747 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact778 : ¬(SecondCountableTopology (sp59)) :=
  propLogic20 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact779 : ¬(BaireSpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact727 («conditional_rule.sum-baire» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact780 : T0Space (sp59) :=
  propLogic22 _ _ _ Shared03.fact1143 Shared03.fact758 («conditional_rule.sum-t0» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact781 : TopologyByExample.TDSpace (sp68) :=
  propLogic22 _ _ _ Shared00.fact177 Shared03.fact752 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact782 : T1Space (sp68) :=
  propLogic22 _ _ _ Shared00.fact171 Shared03.fact717 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact783 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact749 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact784 : ¬(T2Space (sp68)) :=
  propLogic15 _ _ _ Shared03.fact762 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact785 : TopologyByExample.DSpace (sp68) :=
  propLogic22 _ _ _ Shared00.fact192 Shared03.fact718 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact786 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact719 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact787 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact720 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact788 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic15 _ _ _ Shared03.fact714 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact789 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact753 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact790 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact722 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact791 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact721 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact792 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic22 _ _ _ Shared00.fact190 Shared03.fact738 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact793 : CompactSpace (sp68) :=
  propLogic22 _ _ _ Shared00.fact183 Shared03.fact733 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact794 : LocallyCompactSpace (sp68) :=
  propLogic22 _ _ _ Shared00.fact188 Shared03.fact737 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact795 : PrespectralSpace (sp68) :=
  propLogic22 _ _ _ Shared00.fact189 Shared03.fact735 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact796 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic22 _ _ _ Shared00.fact181 Shared01.fact270 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact797 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic20 _ _ _ Shared00.fact196 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact798 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact766 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact799 : ¬(Finite (sp68)) :=
  propLogic15 _ _ _ Shared03.fact744 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact800 : ¬(Countable (sp68)) :=
  propLogic20 _ _ _ Shared00.fact191 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact801 : FirstCountableTopology (sp68) :=
  propLogic22 _ _ _ Shared00.fact194 Shared03.fact747 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact802 : ¬(SecondCountableTopology (sp68)) :=
  propLogic20 _ _ _ Shared00.fact173 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact803 : ¬(BaireSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact727 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact804 : T0Space (sp68) :=
  propLogic22 _ _ _ Shared00.fact198 Shared03.fact758 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact805 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic16 _ _ _ Shared03.fact1267 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact806 : ¬(T1Space (sp21)) :=
  propLogic12 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact807 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic12 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact808 : ¬(T2Space (sp21)) :=
  propLogic12 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact809 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic16 _ _ _ Shared03.fact1260 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact810 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic16 _ _ _ Shared03.fact1271 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact811 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic16 _ _ _ Shared03.fact1266 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact812 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic16 _ _ _ Shared03.fact1251 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact813 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic23 _ _ _ Shared03.fact1132 Shared03.fact1264 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact814 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic16 _ _ _ Shared03.fact1252 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact815 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic16 _ _ _ Shared03.fact1254 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact816 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic23 _ _ _ Shared02.fact226 Shared03.fact1259 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact817 : CompactSpace (sp21) :=
  propLogic23 _ _ _ Shared02.fact217 Shared03.fact1257 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact818 : LocallyCompactSpace (sp21) :=
  propLogic23 _ _ _ Shared02.fact242 Shared03.fact1263 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact819 : PrespectralSpace (sp21) :=
  propLogic23 _ _ _ Shared02.fact221 Shared03.fact1258 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact820 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic23 _ _ _ Shared03.fact1118 Shared03.fact1256 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact821 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic12 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact822 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic12 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact823 : ¬(Finite (sp21)) :=
  propLogic12 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact824 : ¬(Countable (sp21)) :=
  propLogic12 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact825 : FirstCountableTopology (sp21) :=
  propLogic23 _ _ _ Shared03.fact1126 Shared03.fact1261 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact826 : ¬(SecondCountableTopology (sp21)) :=
  propLogic12 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact827 : ¬(BaireSpace (sp21)) :=
  propLogic16 _ _ _ Shared03.fact1253 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact828 : T0Space (sp21) :=
  propLogic23 _ _ _ Shared03.fact1143 Shared03.fact1268 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact829 : TopologyByExample.TDSpace (sp15) :=
  propLogic23 _ _ _ Shared02.fact259 Shared03.fact664 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact830 : ¬(T1Space (sp15)) :=
  propLogic12 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact831 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic12 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact832 : ¬(T2Space (sp15)) :=
  propLogic12 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact833 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic16 _ _ _ Shared03.fact645 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact834 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic16 _ _ _ Shared03.fact670 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact835 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic16 _ _ _ Shared03.fact661 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact836 : AlexandrovDiscrete (sp15) :=
  propLogic23 _ _ _ fact632 Shared03.fact619 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact837 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic16 _ _ _ Shared03.fact657 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact838 : TopologyByExample.BSpace (sp15) :=
  propLogic23 _ _ _ Shared02.fact203 Shared03.fact622 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact839 : TopologyByExample.CSpace (sp15) :=
  propLogic23 _ _ _ Shared02.fact213 Shared03.fact628 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact840 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic23 _ _ _ Shared02.fact226 Shared03.fact640 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact841 : CompactSpace (sp15) :=
  propLogic23 _ _ _ Shared02.fact217 Shared03.fact634 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact842 : LocallyCompactSpace (sp15) :=
  propLogic23 _ _ _ Shared02.fact242 Shared03.fact656 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact843 : PrespectralSpace (sp15) :=
  propLogic23 _ _ _ Shared02.fact221 Shared03.fact637 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact844 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic23 _ _ _ Shared03.fact1118 Shared03.fact631 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact845 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic12 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact846 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic12 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact847 : ¬(Finite (sp15)) :=
  propLogic12 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact848 : ¬(Countable (sp15)) :=
  propLogic12 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact849 : FirstCountableTopology (sp15) :=
  propLogic23 _ _ _ Shared03.fact1126 Shared03.fact651 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact850 : ¬(SecondCountableTopology (sp15)) :=
  propLogic12 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact851 : ¬(BaireSpace (sp15)) :=
  propLogic16 _ _ _ Shared03.fact625 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact852 : T0Space (sp15) :=
  propLogic23 _ _ _ Shared03.fact1143 Shared03.fact665 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact853 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic16 _ _ _ Shared01.fact1113 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact854 : ¬(T1Space (sp24)) :=
  propLogic12 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact855 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic12 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact856 : ¬(T2Space (sp24)) :=
  propLogic12 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact857 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic16 _ _ _ Shared01.fact1105 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact858 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic16 _ _ _ Shared01.fact1117 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact859 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic16 _ _ _ Shared01.fact1112 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact860 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic16 _ _ _ Shared01.fact1093 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact861 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic23 _ _ _ Shared03.fact1132 Shared01.fact1110 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact862 : TopologyByExample.BSpace (sp24) :=
  propLogic23 _ _ _ Shared02.fact203 Shared01.fact1095 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact863 : TopologyByExample.CSpace (sp24) :=
  propLogic23 _ _ _ Shared02.fact213 Shared01.fact1098 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact864 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic23 _ _ _ Shared02.fact226 Shared01.fact1103 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact865 : CompactSpace (sp24) :=
  propLogic23 _ _ _ Shared02.fact217 Shared01.fact1101 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact866 : LocallyCompactSpace (sp24) :=
  propLogic23 _ _ _ Shared02.fact242 Shared01.fact1108 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact867 : PrespectralSpace (sp24) :=
  propLogic23 _ _ _ Shared02.fact221 Shared01.fact1102 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact868 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic23 _ _ _ Shared03.fact1118 Shared01.fact1100 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact869 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic12 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact870 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic12 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact871 : ¬(Finite (sp24)) :=
  propLogic12 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact872 : ¬(Countable (sp24)) :=
  propLogic12 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact873 : FirstCountableTopology (sp24) :=
  propLogic23 _ _ _ Shared03.fact1126 Shared01.fact1106 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact874 : ¬(SecondCountableTopology (sp24)) :=
  propLogic12 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact875 : ¬(BaireSpace (sp24)) :=
  propLogic16 _ _ _ Shared01.fact1096 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact876 : T0Space (sp24) :=
  propLogic23 _ _ _ Shared03.fact1143 Shared01.fact1114 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact877 : TopologyByExample.TDSpace (sp53) :=
  propLogic22 _ _ _ Shared02.fact259 Shared03.fact663 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact878 : ¬(T1Space (sp53)) :=
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact879 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic20 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact880 : ¬(T2Space (sp53)) :=
  propLogic20 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact881 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic15 _ _ _ Shared03.fact216 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact882 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic15 _ _ _ Shared03.fact970 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact883 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic15 _ _ _ Shared03.fact971 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact884 : AlexandrovDiscrete (sp53) :=
  propLogic22 _ _ _ fact632 Shared03.fact201 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact885 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic22 _ _ _ Shared03.fact1132 Shared03.fact1170 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact886 : TopologyByExample.BSpace (sp53) :=
  propLogic22 _ _ _ Shared02.fact203 Shared03.fact621 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact887 : TopologyByExample.CSpace (sp53) :=
  propLogic22 _ _ _ Shared02.fact213 Shared03.fact627 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact888 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic22 _ _ _ Shared02.fact226 Shared03.fact203 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact889 : CompactSpace (sp53) :=
  propLogic22 _ _ _ Shared02.fact217 Shared03.fact633 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact890 : LocallyCompactSpace (sp53) :=
  propLogic22 _ _ _ Shared02.fact242 Shared03.fact202 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact891 : PrespectralSpace (sp53) :=
  propLogic22 _ _ _ Shared02.fact221 Shared03.fact636 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact892 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic22 _ _ _ Shared03.fact1118 Shared03.fact1255 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact893 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact894 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic20 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact895 : ¬(Finite (sp53)) :=
  propLogic20 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact896 : ¬(Countable (sp53)) :=
  propLogic20 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact897 : FirstCountableTopology (sp53) :=
  propLogic22 _ _ _ Shared03.fact1126 Shared03.fact650 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact898 : ¬(SecondCountableTopology (sp53)) :=
  propLogic20 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact899 : ¬(BaireSpace (sp53)) :=
  propLogic15 _ _ _ Shared03.fact623 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact900 : T0Space (sp53) :=
  propLogic22 _ _ _ Shared03.fact1143 Shared03.fact262 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact901 : TopologyByExample.TDSpace (sp62) :=
  propLogic21 _ _ _ Shared02.fact302 Shared03.fact414 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition902 : Nonempty TopologyByExample.ErdosSpace := by
  have h1813 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1813
private theorem fact903 : ¬(T1Space (sp62)) :=
  have _h1814 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1815 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic25 _ _ _ Shared03.fact415 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact904 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1818 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1819 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic80 _ _ _ Shared03.fact409 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact905 : ¬(T2Space (sp62)) :=
  have _h1822 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1823 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic25 _ _ _ Shared03.fact416 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact906 : TopologyByExample.DSpace (sp62) :=
  propLogic21 _ _ _ Shared02.fact298 Shared03.fact406 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact907 : TopologyByExample.SoberSpace (sp62) :=
  propLogic21 _ _ _ Shared02.fact295 Shared03.fact412 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact908 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic3 _ _ fact907 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp62)))
private theorem fact909 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h1832 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1833 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic14 _ _ _ Shared02.fact280 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact910 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h1836 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1837 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic28 _ _ _ _ _ Shared02.fact303 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact911 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h1840 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1841 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic14 _ _ _ Shared02.fact283 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact912 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h1844 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1845 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic14 _ _ _ Shared02.fact292 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact913 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  have _h1848 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1849 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic14 _ _ _ Shared02.fact296 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact914 : ¬(CompactSpace (sp62)) :=
  have _h1852 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1853 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic14 _ _ _ Shared02.fact294 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact915 : ¬(LocallyCompactSpace (sp62)) :=
  have _h1856 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1857 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic56 _ _ _ Shared02.fact291 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact916 : ¬(PrespectralSpace (sp62)) :=
  have _h1860 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1861 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic14 _ _ _ Shared02.fact282 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact917 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h1864 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1865 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic19 _ _ _ _ _ Shared03.fact400 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact918 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h1868 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1869 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic14 _ _ _ Shared02.fact301 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact919 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h1872 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1873 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic14 _ _ _ Shared02.fact278 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact920 : ¬(Finite (sp62)) :=
  have _h1876 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1877 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic14 _ _ _ Shared02.fact299 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact921 : ¬(Countable (sp62)) :=
  have _h1880 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1881 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic14 _ _ _ Shared02.fact297 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact922 : FirstCountableTopology (sp62) :=
  propLogic21 _ _ _ Shared02.fact300 Shared03.fact408 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact923 : SecondCountableTopology (sp62) :=
  propLogic21 _ _ _ Shared02.fact287 Shared03.fact411 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact924 : ¬(BaireSpace (sp62)) :=
  have _h1888 : Nonempty TopologyByExample.ErdosSpace := condition902
  have _h1889 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic55 _ _ _ _ _ _ _ Shared02.fact286 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact925 : T0Space (sp62) :=
  propLogic21 _ _ _ Shared02.fact304 Shared03.fact413 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact926 : TopologyByExample.TDSpace (sp66) :=
  propLogic24 _ _ Shared02.fact302 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ErdosSpace)))
private theorem fact927 : ¬(T1Space (sp66)) :=
  have _h1896 : Nonempty TopologyByExample.ErdosSpace := condition902
  propLogic27 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact928 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h1899 : Nonempty TopologyByExample.ErdosSpace := condition902
  propLogic27 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact929 : ¬(T2Space (sp66)) :=
  have _h1902 : Nonempty TopologyByExample.ErdosSpace := condition902
  propLogic27 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact930 : TopologyByExample.DSpace (sp66) :=
  propLogic24 _ _ Shared02.fact298 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact931 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic24 _ _ Shared02.fact305 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ErdosSpace)))
private theorem fact932 : TopologyByExample.SoberSpace (sp66) :=
  propLogic24 _ _ Shared02.fact295 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ErdosSpace)))
private theorem fact933 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic17 _ _ Shared02.fact280 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ErdosSpace)))
private theorem fact934 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic17 _ _ Shared02.fact303 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ErdosSpace)))
private theorem fact935 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic17 _ _ Shared02.fact283 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact936 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic17 _ _ Shared02.fact292 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact937 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic17 _ _ Shared02.fact296 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact938 : CompactSpace (sp66) :=
  propLogic18 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact939 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic17 _ _ Shared02.fact291 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact940 : ¬(PrespectralSpace (sp66)) :=
  propLogic17 _ _ Shared02.fact282 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
private theorem fact941 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic24 _ _ Shared02.fact293 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ErdosSpace)))
private theorem fact942 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic17 _ _ Shared02.fact301 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ErdosSpace)))
private theorem fact943 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h1931 : Nonempty TopologyByExample.ErdosSpace := condition902
  propLogic27 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact944 : ¬(Finite (sp66)) :=
  propLogic17 _ _ Shared02.fact299 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact945 : ¬(Countable (sp66)) :=
  propLogic17 _ _ Shared02.fact297 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact946 : FirstCountableTopology (sp66) :=
  propLogic24 _ _ Shared02.fact300 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact947 : SecondCountableTopology (sp66) :=
  propLogic24 _ _ Shared02.fact287 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact948 : ¬(BaireSpace (sp66)) :=
  propLogic17 _ _ Shared02.fact286 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ErdosSpace)))
private theorem fact949 : T0Space (sp66) :=
  propLogic24 _ _ Shared02.fact304 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact950 : TopologyByExample.TDSpace (sp30) :=
  propLogic23 _ _ _ fact4 Shared01.fact695 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact951 : ¬(T1Space (sp30)) :=
  propLogic16 _ _ _ Shared01.fact697 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact952 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic16 _ _ _ Shared01.fact689 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact953 : ¬(T2Space (sp30)) :=
  propLogic16 _ _ _ Shared01.fact699 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact954 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic16 _ _ _ Shared01.fact685 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact955 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic16 _ _ _ Shared01.fact700 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact956 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic16 _ _ _ Shared01.fact694 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact957 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic12 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact958 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic12 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact959 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic12 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact960 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic12 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact961 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic23 _ _ _ fact28 Shared01.fact683 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact962 : CompactSpace (sp30) :=
  propLogic23 _ _ _ fact12 Shared01.fact680 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact963 : LocallyCompactSpace (sp30) :=
  propLogic23 _ _ _ fact27 Shared01.fact690 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact964 : PrespectralSpace (sp30) :=
  propLogic23 _ _ _ fact36 Shared01.fact681 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact965 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic16 _ _ _ Shared01.fact678 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact966 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic12 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact967 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic16 _ _ _ Shared01.fact701 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact968 : ¬(Finite (sp30)) :=
  propLogic12 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact969 : ¬(Countable (sp30)) :=
  propLogic12 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact970 : ¬(FirstCountableTopology (sp30)) :=
  propLogic12 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact971 : ¬(SecondCountableTopology (sp30)) :=
  propLogic12 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact972 : BaireSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact973 : BaireSpace (sp30) :=
  propLogic23 _ _ _ fact972 Shared01.fact676 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact974 : T0Space (sp30) :=
  propLogic23 _ _ _ fact54 Shared01.fact696 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact975 : TopologyByExample.TDSpace (sp61) :=
  propLogic32 _ _ _ fact4 Shared03.fact67 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact976 : T1Space (sp61) :=
  propLogic32 _ _ _ fact3 Shared03.fact45 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition977 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h2000 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h2000
private theorem fact978 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h2001 : Nonempty TopologyByExample.FortTwoToC.Space := condition977
  have _h2002 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic65 _ _ _ Shared03.fact64 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact979 : ¬(T2Space (sp61)) :=
  have _h2005 : Nonempty TopologyByExample.FortTwoToC.Space := condition977
  have _h2006 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact69 («conditional_rule.product-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact980 : TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact981 : TopologyByExample.DSpace (sp61) :=
  propLogic32 _ _ _ fact980 Shared03.fact60 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact982 : TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact983 : TopologyByExample.SoberSpace (sp61) :=
  propLogic32 _ _ _ fact982 Shared03.fact53 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact984 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic3 _ _ fact983 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp61)))
private theorem fact985 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h2019 : Nonempty TopologyByExample.FortTwoToC.Space := condition977
  have _h2020 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact48 («conditional_rule.product-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact986 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h2023 : Nonempty TopologyByExample.FortTwoToC.Space := condition977
  have _h2024 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic66 _ _ _ _ _ Shared03.fact66 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact987 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h2027 : Nonempty TopologyByExample.FortTwoToC.Space := condition977
  have _h2028 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact50 («conditional_rule.product-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact988 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h2031 : Nonempty TopologyByExample.FortTwoToC.Space := condition977
  have _h2032 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact49 («conditional_rule.product-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact989 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic32 _ _ _ fact28 Shared03.fact58 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact990 : CompactSpace (sp61) :=
  propLogic32 _ _ _ fact12 Shared03.fact57 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact991 : LocallyCompactSpace (sp61) :=
  propLogic32 _ _ _ fact27 Shared03.fact52 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact992 : PrespectralSpace (sp61) :=
  propLogic32 _ _ _ fact36 Shared03.fact51 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact993 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h2043 : Nonempty TopologyByExample.FortTwoToC.Space := condition977
  have _h2044 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic51 _ _ _ _ _ Shared03.fact56 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact994 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h2047 : Nonempty TopologyByExample.FortTwoToC.Space := condition977
  have _h2048 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact65 («conditional_rule.product-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact995 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h2051 : Nonempty TopologyByExample.FortTwoToC.Space := condition977
  have _h2052 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact46 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact996 : ¬(Finite (sp61)) :=
  have _h2055 : Nonempty TopologyByExample.FortTwoToC.Space := condition977
  have _h2056 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact61 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact997 : ¬(Countable (sp61)) :=
  have _h2059 : Nonempty TopologyByExample.FortTwoToC.Space := condition977
  have _h2060 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact59 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact998 : ¬(FirstCountableTopology (sp61)) :=
  have _h2063 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic26 _ _ fact50 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact999 : ¬(SecondCountableTopology (sp61)) :=
  have _h2066 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic26 _ _ fact14 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1000 : BaireSpace (sp61) :=
  have _h2069 : Nonempty TopologyByExample.FortTwoToC.Space := condition977
  have _h2070 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic81 _ _ _ _ _ _ _ fact972 Shared03.fact52 Shared03.fact54 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1001 : T0Space (sp61) :=
  propLogic32 _ _ _ fact54 Shared03.fact68 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1002 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic16 _ _ _ Shared01.fact733 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1003 : ¬(T1Space (sp16)) :=
  propLogic12 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1004 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic12 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1005 : ¬(T2Space (sp16)) :=
  propLogic12 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1006 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic16 _ _ _ Shared01.fact724 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1007 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic16 _ _ _ Shared01.fact738 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1008 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic16 _ _ _ Shared01.fact731 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1009 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic16 _ _ _ Shared01.fact705 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1010 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic16 _ _ _ Shared01.fact729 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1011 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic16 _ _ _ Shared01.fact708 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1012 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic16 _ _ _ Shared01.fact715 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1013 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic23 _ _ _ Shared02.fact226 Shared01.fact722 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1014 : CompactSpace (sp16) :=
  propLogic23 _ _ _ Shared02.fact217 Shared01.fact719 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1015 : LocallyCompactSpace (sp16) :=
  propLogic23 _ _ _ Shared02.fact242 Shared01.fact728 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1016 : PrespectralSpace (sp16) :=
  propLogic23 _ _ _ Shared02.fact221 Shared01.fact720 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1017 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic23 _ _ _ Shared03.fact1118 Shared01.fact717 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1018 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic12 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1019 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic12 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1020 : ¬(Finite (sp16)) :=
  propLogic12 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1021 : ¬(Countable (sp16)) :=
  propLogic12 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1022 : ¬(FirstCountableTopology (sp16)) :=
  propLogic16 _ _ _ Shared01.fact726 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1023 : ¬(SecondCountableTopology (sp16)) :=
  propLogic12 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1024 : BaireSpace (sp16) :=
  propLogic23 _ _ _ Shared02.fact210 Shared01.fact714 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1025 : T0Space (sp16) :=
  propLogic23 _ _ _ Shared03.fact1143 Shared01.fact735 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1026 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic25 _ _ _ Shared03.fact819 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1027 : ¬(T1Space (sp54)) :=
  propLogic14 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1028 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic14 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1029 : ¬(T2Space (sp54)) :=
  propLogic14 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1030 : TopologyByExample.DSpace (sp54) :=
  propLogic70 _ _ _ Shared02.fact229 Shared03.fact805 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1031 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic70 _ _ _ Shared02.fact267 Shared03.fact785 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1032 : TopologyByExample.SoberSpace (sp54) :=
  propLogic70 _ _ _ Shared02.fact253 Shared03.fact784 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1033 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic25 _ _ _ Shared03.fact1046 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1034 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic25 _ _ _ Shared03.fact1051 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1035 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic25 _ _ _ Shared03.fact1048 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1036 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic25 _ _ _ Shared03.fact1047 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1037 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic70 _ _ _ Shared02.fact226 Shared03.fact798 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1038 : CompactSpace (sp54) :=
  propLogic70 _ _ _ Shared02.fact217 Shared03.fact792 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1039 : LocallyCompactSpace (sp54) :=
  propLogic70 _ _ _ Shared02.fact242 Shared03.fact783 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1040 : PrespectralSpace (sp54) :=
  propLogic70 _ _ _ Shared02.fact221 Shared03.fact782 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1041 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic70 _ _ _ Shared03.fact1118 Shared03.fact1050 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1042 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic14 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1043 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic14 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1044 : ¬(Finite (sp54)) :=
  propLogic14 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1045 : ¬(Countable (sp54)) :=
  propLogic14 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1046 : ¬(FirstCountableTopology (sp54)) :=
  propLogic25 _ _ _ Shared03.fact1045 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1047 : ¬(SecondCountableTopology (sp54)) :=
  propLogic14 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1048 : BaireSpace (sp54) :=
  propLogic70 _ _ _ Shared02.fact210 Shared03.fact1049 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1049 : T0Space (sp54) :=
  propLogic70 _ _ _ Shared03.fact1143 Shared03.fact804 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1050 : TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1051 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1052 : TopologyByExample.TDSpace (sp34) :=
  propLogic24 _ _ fact313 («conditional_rule.closed-extension-t-d» (X := (sp56)))
private theorem fact1053 : ¬(T1Space (sp34)) :=
  have _h2177 : Nonempty (sp56) := condition339
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact1054 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h2180 : Nonempty (sp56) := condition339
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact1055 : ¬(T2Space (sp34)) :=
  have _h2183 : Nonempty (sp56) := condition339
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact1056 : TopologyByExample.DSpace (sp34) :=
  propLogic24 _ _ fact317 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact1057 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic24 _ _ fact318 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact1058 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic17 _ _ fact319 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact1059 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic13 _ _ fact320 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact1060 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic29 _ _ _ fact321 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact1061 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic17 _ _ fact322 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact1062 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic17 _ _ fact323 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact1063 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic17 _ _ fact324 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact1064 : ¬(CompactSpace (sp34)) :=
  propLogic17 _ _ fact325 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact1065 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic17 _ _ fact326 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact1066 : ¬(PrespectralSpace (sp34)) :=
  propLogic17 _ _ fact327 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact1067 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic17 _ _ fact328 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact1068 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic17 _ _ fact329 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact1069 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h2212 : Nonempty (sp56) := condition339
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1070 : ¬(Finite (sp34)) :=
  propLogic17 _ _ fact331 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact1071 : Countable (sp34) :=
  propLogic24 _ _ fact332 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact1072 : ¬(FirstCountableTopology (sp34)) :=
  propLogic17 _ _ fact333 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact1073 : ¬(SecondCountableTopology (sp34)) :=
  propLogic17 _ _ fact334 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact1074 : BaireSpace (sp34) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact1075 : T0Space (sp34) :=
  propLogic24 _ _ fact336 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact1076 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic73 _ _ Shared03.fact565 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1077 : ¬(T1Space (sp1)) :=
  propLogic2 _ _ fact1076 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1078 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic73 _ _ Shared03.fact534 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1079 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic2 _ _ fact1078 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1080 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1081 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h2241 : Nonempty TopologyByExample.PosetTwoZeros := condition338
  let : Nonempty TopologyByExample.PosetTwoZeros := h2241
  have h2242 : Nonempty TopologyByExample.NatTopScottSpace := condition388
  let : Nonempty TopologyByExample.NatTopScottSpace := h2242
  have h2240 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1082 : Nonempty ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) := by
  have h2243 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition1081
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2243
  have h2239 : Nonempty ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) := inferInstance
  exact h2239
private theorem fact1083 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h2244 : Nonempty ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) := condition1082
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1084 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic26 _ _ fact1083 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1085 : ¬(T2Space (sp1)) :=
  propLogic37 _ _ _ fact1080 fact1084 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1086 : TopologyByExample.DSpace (sp1) :=
  propLogic47 _ _ Shared03.fact548 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1087 : TopologyByExample.WellFilteredSpace (sp1) :=
  propLogic47 _ _ Shared03.fact579 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1088 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic73 _ _ Shared03.fact562 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1089 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic26 _ _ Shared03.fact525 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1090 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic98 _ _ _ Shared03.fact558 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1091 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic73 _ _ Shared03.fact527 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1092 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic73 _ _ Shared03.fact529 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1093 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic73 _ _ Shared03.fact539 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1094 : CompactSpace (sp1) :=
  propLogic47 _ _ Shared03.fact535 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1095 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic73 _ _ Shared03.fact554 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1096 : ¬(PrespectralSpace (sp1)) :=
  propLogic73 _ _ Shared03.fact537 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1097 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic73 _ _ Shared03.fact556 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1098 : LocallyPathConnectedSpace (sp1) :=
  propLogic18 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1099 : LocallyConnectedSpace (sp1) :=
  propLogic0 _ _ fact1098 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1100 : CountablyCompactSpace (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic18 _ («conditional_rule.open-extension-countably-compact» (X := ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1101 : CountablyCompactSpace (sp1) :=
  propLogic47 _ _ fact1100 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1102 : ¬(FirstCountableTopology (sp1)) :=
  propLogic73 _ _ Shared03.fact552 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1103 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic40 _ _ _ fact1101 fact1102 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact1104 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic40 _ _ _ fact1099 fact1103 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1105 : ¬(Finite (sp1)) :=
  propLogic73 _ _ Shared03.fact550 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1106 : Countable (sp1) :=
  propLogic47 _ _ Shared03.fact543 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1107 : ¬(SecondCountableTopology (sp1)) :=
  propLogic73 _ _ Shared03.fact560 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1108 : BaireSpace (sp1) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1109 : T0Space (sp1) :=
  propLogic47 _ _ Shared03.fact570 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((sp67) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1110 : TopologyByExample.TDSpace (sp9) :=
  propLogic47 _ _ fact337 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1111 : Countable (sp9) :=
  propLogic47 _ _ fact358 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1112 : TopologyByExample.UltraconnectedSpace (sp35) :=
  propLogic18 _ («conditional_rule.open-extension-ultraconnected» (X := (sp56)))
private theorem fact1113 : TopologyByExample.UltraconnectedSpace (sp9) :=
  propLogic47 _ _ fact1112 («conditional_rule.closed-extension-ultraconnected» (X := (sp35)))
private theorem fact1114 : NormalSpace (sp9) :=
  propLogic0 _ _ fact1113 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp9)))
private theorem fact1115 : CountablyCompactSpace (sp35) :=
  propLogic18 _ («conditional_rule.open-extension-countably-compact» (X := (sp56)))
private theorem fact1116 : CountablyCompactSpace (sp9) :=
  propLogic47 _ _ fact1115 («conditional_rule.closed-extension-countably-compact» (X := (sp35)))
private theorem fact1117 : ¬(FirstCountableTopology (sp9)) :=
  propLogic73 _ _ fact359 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1118 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic40 _ _ _ fact1116 fact1117 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp9)))
private theorem fact1119 : ¬(T1Space (sp9)) :=
  propLogic54 _ _ _ _ fact1111 fact1114 fact1118 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp9)))
private theorem fact1120 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic73 _ _ fact354 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1121 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic2 _ _ fact1120 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp9)))
private theorem fact1122 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1123 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have _h2325 : Nonempty (sp56) := condition339
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp56)))
private theorem fact1124 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic26 _ _ fact1123 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1125 : ¬(T2Space (sp9)) :=
  propLogic37 _ _ _ fact1122 fact1124 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1126 : TopologyByExample.DSpace (sp9) :=
  propLogic47 _ _ fact343 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1127 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic47 _ _ fact344 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1128 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic73 _ _ fact345 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1129 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic26 _ _ fact346 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1130 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic98 _ _ _ fact347 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1131 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic73 _ _ fact348 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1132 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic73 _ _ fact349 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1133 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic73 _ _ fact350 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1134 : CompactSpace (sp9) :=
  propLogic47 _ _ fact351 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1135 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic73 _ _ fact352 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1136 : ¬(PrespectralSpace (sp9)) :=
  propLogic73 _ _ fact353 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1137 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic73 _ _ fact355 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1138 : LocallyPathConnectedSpace (sp9) :=
  propLogic18 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp35)))
private theorem fact1139 : LocallyConnectedSpace (sp9) :=
  propLogic0 _ _ fact1138 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp9)))
private theorem fact1140 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic40 _ _ _ fact1139 fact1118 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp9)))
private theorem fact1141 : ¬(Finite (sp9)) :=
  propLogic73 _ _ fact357 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1142 : ¬(SecondCountableTopology (sp9)) :=
  propLogic73 _ _ fact360 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1143 : BaireSpace (sp9) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1144 : T0Space (sp9) :=
  propLogic47 _ _ fact362 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1145 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic17 _ _ fact363 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1146 : ¬(T1Space (sp28)) :=
  have _h2370 : Nonempty (sp52) := condition389
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1147 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2373 : Nonempty (sp52) := condition389
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1148 : ¬(T2Space (sp28)) :=
  have _h2376 : Nonempty (sp52) := condition389
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1149 : TopologyByExample.DSpace (sp28) :=
  propLogic24 _ _ fact367 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1150 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic24 _ _ fact368 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1151 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic17 _ _ fact369 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1152 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic13 _ _ fact370 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1153 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic29 _ _ _ fact371 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1154 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic17 _ _ fact372 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1155 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic17 _ _ fact373 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1156 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic17 _ _ fact374 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1157 : ¬(CompactSpace (sp28)) :=
  propLogic17 _ _ fact375 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1158 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic17 _ _ fact376 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1159 : ¬(PrespectralSpace (sp28)) :=
  propLogic17 _ _ fact377 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1160 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic24 _ _ fact378 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1161 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic17 _ _ fact379 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1162 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2405 : Nonempty (sp52) := condition389
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1163 : ¬(Finite (sp28)) :=
  propLogic17 _ _ fact381 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1164 : Countable (sp28) :=
  propLogic24 _ _ fact382 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1165 : ¬(FirstCountableTopology (sp28)) :=
  propLogic17 _ _ fact383 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1166 : ¬(SecondCountableTopology (sp28)) :=
  propLogic17 _ _ fact384 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1167 : BaireSpace (sp28) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1168 : T0Space (sp28) :=
  propLogic24 _ _ fact386 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1169 : TopologyByExample.TDSpace (sp57) :=
  propLogic47 _ _ Shared03.fact511 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1170 : TopologyByExample.PathPreconnectedSpace (sp57) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp67)))
private theorem fact1171 : PreconnectedSpace (sp57) :=
  propLogic0 _ _ fact1170 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp57)))
private theorem fact1172 : TopologyByExample.HasIsolatedPoint (sp57) :=
  propLogic18 _ («conditional_rule.closed-extension-isolated-point» (X := (sp67)))
private theorem fact1173 : ¬(Finite (sp57)) :=
  propLogic73 _ _ Shared03.fact487 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1174 : ¬(Subsingleton (sp57)) :=
  propLogic2 _ _ fact1173 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp57)))
private theorem fact1175 : ¬(T1Space (sp57)) :=
  propLogic54 _ _ _ _ fact1171 fact1172 fact1174 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp57)))
private theorem fact1176 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp57)) :=
  propLogic2 _ _ fact1175 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp57)))
private theorem fact1177 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic1 _ _ fact1176 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp57)))
private theorem fact1178 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic73 _ _ Shared03.fact516 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1179 : ¬(T2Space (sp57)) :=
  propLogic2 _ _ fact1178 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp57)))
private theorem fact1180 : TopologyByExample.DSpace (sp57) :=
  propLogic47 _ _ Shared03.fact485 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1181 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic47 _ _ Shared03.fact481 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1182 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic26 _ _ Shared03.fact451 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1183 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic98 _ _ _ Shared03.fact512 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1184 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic73 _ _ Shared03.fact455 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1185 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic73 _ _ Shared03.fact454 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1186 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic73 _ _ Shared03.fact482 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1187 : ¬(CompactSpace (sp57)) :=
  propLogic73 _ _ Shared03.fact462 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1188 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic73 _ _ Shared03.fact453 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1189 : ¬(PrespectralSpace (sp57)) :=
  propLogic73 _ _ Shared03.fact474 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1190 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic47 _ _ Shared03.fact471 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1191 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic73 _ _ Shared03.fact504 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1192 : ¬(SecondCountableTopology (sp57)) :=
  propLogic73 _ _ Shared03.fact514 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1193 : ¬(IndiscreteTopology (sp57)) :=
  propLogic1 _ _ fact1192 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp57)))
private theorem fact1194 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic40 _ _ _ fact1171 fact1193 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp57)))
private theorem fact1195 : Countable (sp57) :=
  propLogic47 _ _ Shared03.fact458 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1196 : ¬(FirstCountableTopology (sp57)) :=
  propLogic73 _ _ Shared03.fact491 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1197 : BaireSpace (sp57) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1198 : T0Space (sp57) :=
  propLogic47 _ _ Shared03.fact519 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1199 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic73 _ _ fact387 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact1200 : ¬(T1Space (sp7)) :=
  propLogic2 _ _ fact1199 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp7)))
private theorem fact1201 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic2 _ _ fact1200 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp7)))
private theorem fact1202 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic1 _ _ fact1201 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp7)))
private theorem fact1203 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp32)))
private theorem fact1204 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp32)) :=
  have _h2492 : Nonempty (sp52) := condition389
  propLogic27 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp52)))
private theorem fact1205 : ¬(TopologyByExample.ArcConnectedSpace (sp7)) :=
  propLogic26 _ _ fact1204 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp32)))
private theorem fact1206 : ¬(T2Space (sp7)) :=
  propLogic37 _ _ _ fact1203 fact1205 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp7)))
private theorem fact1207 : TopologyByExample.DSpace (sp7) :=
  propLogic47 _ _ fact393 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1208 : TopologyByExample.WellFilteredSpace (sp7) :=
  propLogic47 _ _ fact394 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1209 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic73 _ _ fact395 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1210 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic26 _ _ fact396 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1211 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic98 _ _ _ fact397 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1212 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic73 _ _ fact398 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1213 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic73 _ _ fact399 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1214 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic73 _ _ fact400 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1215 : CompactSpace (sp7) :=
  propLogic47 _ _ fact401 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1216 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic73 _ _ fact402 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1217 : ¬(PrespectralSpace (sp7)) :=
  propLogic73 _ _ fact403 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1218 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic47 _ _ fact404 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1219 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic73 _ _ fact405 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1220 : LocallyPathConnectedSpace (sp7) :=
  propLogic18 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp32)))
private theorem fact1221 : LocallyConnectedSpace (sp7) :=
  propLogic0 _ _ fact1220 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp7)))
private theorem fact1222 : CountablyCompactSpace (sp32) :=
  propLogic18 _ («conditional_rule.open-extension-countably-compact» (X := (sp52)))
private theorem fact1223 : CountablyCompactSpace (sp7) :=
  propLogic47 _ _ fact1222 («conditional_rule.closed-extension-countably-compact» (X := (sp32)))
private theorem fact1224 : ¬(FirstCountableTopology (sp7)) :=
  propLogic73 _ _ fact409 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1225 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic40 _ _ _ fact1223 fact1224 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp7)))
private theorem fact1226 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic40 _ _ _ fact1221 fact1225 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp7)))
private theorem fact1227 : ¬(Finite (sp7)) :=
  propLogic73 _ _ fact407 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1228 : Countable (sp7) :=
  propLogic47 _ _ fact408 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1229 : ¬(SecondCountableTopology (sp7)) :=
  propLogic73 _ _ fact410 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1230 : BaireSpace (sp7) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1231 : T0Space (sp7) :=
  propLogic47 _ _ fact412 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1232 : TopologyByExample.TDSpace (sp36) :=
  propLogic47 _ _ Shared03.fact518 («conditional_rule.closed-extension-t-d» (X := (sp58)))
private theorem fact1233 : Countable (sp36) :=
  propLogic47 _ _ Shared03.fact484 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1234 : TopologyByExample.UltraconnectedSpace (sp58) :=
  propLogic18 _ («conditional_rule.open-extension-ultraconnected» (X := (sp67)))
private theorem fact1235 : TopologyByExample.UltraconnectedSpace (sp36) :=
  propLogic47 _ _ fact1234 («conditional_rule.closed-extension-ultraconnected» (X := (sp58)))
private theorem fact1236 : NormalSpace (sp36) :=
  propLogic0 _ _ fact1235 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp36)))
private theorem fact1237 : CountablyCompactSpace (sp58) :=
  propLogic18 _ («conditional_rule.open-extension-countably-compact» (X := (sp67)))
private theorem fact1238 : CountablyCompactSpace (sp36) :=
  propLogic47 _ _ fact1237 («conditional_rule.closed-extension-countably-compact» (X := (sp58)))
private theorem fact1239 : ¬(FirstCountableTopology (sp36)) :=
  propLogic73 _ _ Shared03.fact492 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1240 : ¬(PerfectlyNormalSpace (sp36)) :=
  propLogic40 _ _ _ fact1238 fact1239 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp36)))
private theorem fact1241 : ¬(T1Space (sp36)) :=
  propLogic54 _ _ _ _ fact1233 fact1236 fact1240 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp36)))
private theorem fact1242 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp36)) :=
  propLogic2 _ _ fact1241 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp36)))
private theorem fact1243 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic1 _ _ fact1242 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp36)))
private theorem fact1244 : TopologyByExample.PathPreconnectedSpace (sp36) :=
  propLogic18 _ («conditional_rule.closed-extension-path-connected» (X := (sp58)))
private theorem fact1245 : TopologyByExample.PathPreconnectedSpace (sp58) :=
  propLogic18 _ («conditional_rule.open-extension-path-connected» (X := (sp67)))
private theorem fact1246 : ¬(Subsingleton (sp58)) :=
  propLogic2 _ _ Shared03.fact488 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp58)))
private theorem fact1247 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp58)) :=
  propLogic7 _ _ _ fact1245 fact1246 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp58)))
private theorem fact1248 : ¬(TopologyByExample.ArcConnectedSpace (sp36)) :=
  propLogic26 _ _ fact1247 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp58)))
private theorem fact1249 : ¬(T2Space (sp36)) :=
  propLogic37 _ _ _ fact1244 fact1248 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp36)))
private theorem fact1250 : TopologyByExample.DSpace (sp36) :=
  propLogic47 _ _ Shared03.fact486 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1251 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic47 _ _ Shared03.fact522 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1252 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic73 _ _ Shared03.fact517 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1253 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic26 _ _ Shared03.fact452 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1254 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic98 _ _ _ Shared03.fact513 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1255 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic73 _ _ Shared03.fact456 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1256 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic73 _ _ Shared03.fact468 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1257 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic73 _ _ Shared03.fact483 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1258 : CompactSpace (sp36) :=
  propLogic47 _ _ Shared03.fact473 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1259 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic73 _ _ Shared03.fact498 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1260 : ¬(PrespectralSpace (sp36)) :=
  propLogic73 _ _ Shared03.fact475 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1261 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic47 _ _ Shared03.fact472 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1262 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic73 _ _ Shared03.fact505 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1263 : LocallyPathConnectedSpace (sp36) :=
  propLogic18 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp58)))
private theorem fact1264 : LocallyConnectedSpace (sp36) :=
  propLogic0 _ _ fact1263 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp36)))
private theorem fact1265 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic40 _ _ _ fact1264 fact1240 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp36)))
private theorem fact1266 : ¬(Finite (sp36)) :=
  propLogic73 _ _ Shared03.fact488 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1267 : ¬(SecondCountableTopology (sp36)) :=
  propLogic73 _ _ Shared03.fact515 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1268 : BaireSpace (sp36) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1269 : T0Space (sp36) :=
  propLogic47 _ _ Shared03.fact520 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1270 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic15 _ _ _ Shared02.fact993 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1271 : ¬(T1Space (sp27)) :=
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1272 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic20 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1273 : ¬(T2Space (sp27)) :=
  propLogic20 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1274 : TopologyByExample.DSpace (sp27) :=
  propLogic22 _ _ _ Shared02.fact229 Shared02.fact979 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1275 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic22 _ _ _ Shared02.fact267 Shared02.fact999 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1276 : TopologyByExample.SoberSpace (sp27) :=
  propLogic22 _ _ _ Shared02.fact253 Shared02.fact992 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1277 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic15 _ _ _ Shared02.fact962 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1278 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic15 _ _ _ Shared02.fact989 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1279 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic15 _ _ _ Shared02.fact965 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1280 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic15 _ _ _ Shared02.fact970 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1281 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic22 _ _ _ Shared02.fact226 Shared02.fact977 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1282 : CompactSpace (sp27) :=
  propLogic22 _ _ _ Shared02.fact217 Shared02.fact973 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1283 : LocallyCompactSpace (sp27) :=
  propLogic22 _ _ _ Shared02.fact242 Shared02.fact985 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1284 : ¬(PrespectralSpace (sp27)) :=
  propLogic15 _ _ _ Shared02.fact974 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1285 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic15 _ _ _ Shared02.fact971 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1286 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1287 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic20 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1288 : ¬(Finite (sp27)) :=
  propLogic20 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1289 : ¬(Countable (sp27)) :=
  propLogic20 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1290 : FirstCountableTopology (sp27) :=
  propLogic22 _ _ _ Shared03.fact1126 Shared02.fact982 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1291 : ¬(SecondCountableTopology (sp27)) :=
  propLogic20 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1292 : BaireSpace (sp27) :=
  propLogic22 _ _ _ Shared02.fact210 Shared02.fact967 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1293 : T0Space (sp27) :=
  propLogic22 _ _ _ Shared03.fact1143 Shared02.fact994 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1294 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic15 _ _ _ Shared01.fact1268 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1295 : ¬(T1Space (sp3)) :=
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1296 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic20 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1297 : ¬(T2Space (sp3)) :=
  propLogic20 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1298 : TopologyByExample.DSpace (sp3) :=
  propLogic22 _ _ _ Shared02.fact229 Shared01.fact1258 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1299 : TopologyByExample.WellFilteredSpace (sp3) :=
  propLogic22 _ _ _ Shared02.fact267 Shared01.fact1272 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1300 : TopologyByExample.SoberSpace (sp3) :=
  propLogic22 _ _ _ Shared02.fact253 Shared01.fact1265 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1301 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic15 _ _ _ Shared01.fact1240 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1302 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic22 _ _ _ Shared03.fact1132 Shared01.fact1262 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1303 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic15 _ _ _ Shared01.fact1244 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1304 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic15 _ _ _ Shared01.fact1246 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1305 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic22 _ _ _ Shared02.fact226 Shared01.fact1256 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1306 : CompactSpace (sp3) :=
  propLogic22 _ _ _ Shared02.fact217 Shared01.fact1251 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1307 : LocallyCompactSpace (sp3) :=
  propLogic22 _ _ _ Shared02.fact242 Shared01.fact1261 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1308 : ¬(PrespectralSpace (sp3)) :=
  propLogic15 _ _ _ Shared01.fact1253 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1309 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic15 _ _ _ Shared01.fact1247 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1310 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1311 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic20 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1312 : ¬(Finite (sp3)) :=
  propLogic20 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1313 : ¬(Countable (sp3)) :=
  propLogic20 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1314 : FirstCountableTopology (sp3) :=
  propLogic22 _ _ _ Shared03.fact1126 Shared01.fact1259 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1315 : ¬(SecondCountableTopology (sp3)) :=
  propLogic20 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1316 : BaireSpace (sp3) :=
  propLogic22 _ _ _ Shared02.fact210 Shared01.fact1245 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1317 : T0Space (sp3) :=
  propLogic22 _ _ _ Shared03.fact1143 Shared01.fact1269 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1318 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic15 _ _ _ Shared03.fact928 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1319 : ¬(T1Space (sp22)) :=
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1320 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic20 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1321 : ¬(T2Space (sp22)) :=
  propLogic20 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1322 : TopologyByExample.DSpace (sp22) :=
  propLogic22 _ _ _ Shared02.fact229 Shared03.fact917 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1323 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic22 _ _ _ Shared02.fact267 Shared03.fact930 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1324 : TopologyByExample.SoberSpace (sp22) :=
  propLogic22 _ _ _ Shared02.fact253 Shared03.fact926 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1325 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic15 _ _ _ Shared03.fact899 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1326 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic22 _ _ _ Shared03.fact1132 Shared03.fact923 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1327 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic15 _ _ _ Shared03.fact902 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1328 : TopologyByExample.CSpace (sp22) :=
  propLogic22 _ _ _ Shared02.fact213 Shared03.fact909 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1329 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic22 _ _ _ Shared02.fact226 Shared03.fact916 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1330 : CompactSpace (sp22) :=
  propLogic22 _ _ _ Shared02.fact217 Shared03.fact913 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1331 : LocallyCompactSpace (sp22) :=
  propLogic22 _ _ _ Shared02.fact242 Shared03.fact920 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1332 : ¬(PrespectralSpace (sp22)) :=
  propLogic15 _ _ _ Shared03.fact914 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1333 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic15 _ _ _ Shared03.fact910 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1334 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1335 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic20 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1336 : ¬(Finite (sp22)) :=
  propLogic20 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1337 : ¬(Countable (sp22)) :=
  propLogic20 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1338 : FirstCountableTopology (sp22) :=
  propLogic22 _ _ _ Shared03.fact1126 Shared03.fact919 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1339 : ¬(SecondCountableTopology (sp22)) :=
  propLogic20 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1340 : BaireSpace (sp22) :=
  propLogic22 _ _ _ Shared02.fact210 Shared03.fact908 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1341 : T0Space (sp22) :=
  propLogic22 _ _ _ Shared03.fact1143 Shared03.fact929 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1342 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic17 _ _ fact461 («conditional_rule.closed-extension-t-d» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1343 : Nonempty (sp46) := by
  have h2771 : Nonempty (sp65) := condition482
  let : Nonempty (sp65) := h2771
  have h2772 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2772
  have h2770 : Nonempty (sp46) := inferInstance
  exact h2770
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1344 : Nonempty (sp6) := by
  have h2773 : Nonempty (sp46) := condition1343
  let : Nonempty (sp46) := h2773
  have h2769 : Nonempty (sp6) := inferInstance
  exact h2769
private theorem fact1345 : ¬(T1Space (sp0)) :=
  have _h2774 : Nonempty (sp6) := condition1344
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp6)))
private theorem fact1346 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2777 : Nonempty (sp6) := condition1344
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp6)))
private theorem fact1347 : ¬(T2Space (sp0)) :=
  have _h2780 : Nonempty (sp6) := condition1344
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp6)))
private theorem fact1348 : TopologyByExample.DSpace (sp0) :=
  propLogic24 _ _ fact466 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1349 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic17 _ _ fact467 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1350 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic17 _ _ fact468 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1351 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic13 _ _ fact469 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1352 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic29 _ _ _ fact470 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1353 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic17 _ _ fact471 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1354 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic17 _ _ fact472 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1355 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic24 _ _ fact474 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1356 : CompactSpace (sp0) :=
  propLogic24 _ _ fact476 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1357 : LocallyCompactSpace (sp0) :=
  propLogic24 _ _ fact478 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1358 : PrespectralSpace (sp0) :=
  propLogic24 _ _ fact480 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1359 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic17 _ _ fact485 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1360 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic17 _ _ fact487 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1361 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2809 : Nonempty (sp6) := condition1344
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact1362 : ¬(Finite (sp0)) :=
  propLogic17 _ _ fact489 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1363 : ¬(Countable (sp0)) :=
  propLogic17 _ _ fact491 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1364 : FirstCountableTopology (sp0) :=
  propLogic24 _ _ fact493 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1365 : ¬(SecondCountableTopology (sp0)) :=
  propLogic17 _ _ fact495 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1366 : BaireSpace (sp0) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1367 : T0Space (sp0) :=
  propLogic24 _ _ fact498 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1368 : TopologyByExample.TDSpace (sp8) :=
  propLogic24 _ _ fact499 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1369 : Nonempty (sp33) := by
  have h2827 : Nonempty (sp65) := condition482
  let : Nonempty (sp65) := h2827
  have h2826 : Nonempty (sp33) := inferInstance
  exact h2826
private theorem fact1370 : ¬(T1Space (sp8)) :=
  have _h2828 : Nonempty (sp33) := condition1369
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1371 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2831 : Nonempty (sp33) := condition1369
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1372 : ¬(T2Space (sp8)) :=
  have _h2834 : Nonempty (sp33) := condition1369
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1373 : TopologyByExample.DSpace (sp8) :=
  propLogic24 _ _ fact503 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1374 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic17 _ _ fact504 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1375 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic17 _ _ fact505 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1376 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic13 _ _ fact506 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1377 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic29 _ _ _ fact507 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1378 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic17 _ _ fact508 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1379 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic17 _ _ fact509 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1380 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic24 _ _ fact510 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1381 : CompactSpace (sp8) :=
  propLogic24 _ _ fact511 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1382 : LocallyCompactSpace (sp8) :=
  propLogic24 _ _ fact512 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1383 : PrespectralSpace (sp8) :=
  propLogic24 _ _ fact513 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1384 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic17 _ _ fact514 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1385 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic17 _ _ fact515 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1386 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2863 : Nonempty (sp33) := condition1369
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1387 : ¬(Finite (sp8)) :=
  propLogic17 _ _ fact517 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1388 : ¬(Countable (sp8)) :=
  propLogic17 _ _ fact518 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1389 : FirstCountableTopology (sp8) :=
  propLogic24 _ _ fact519 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1390 : ¬(SecondCountableTopology (sp8)) :=
  propLogic17 _ _ fact520 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1391 : BaireSpace (sp8) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1392 : T0Space (sp8) :=
  propLogic24 _ _ fact522 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1393 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic16 _ _ _ Shared03.fact615 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1394 : ¬(T1Space (sp19)) :=
  propLogic12 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1395 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic12 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1396 : ¬(T2Space (sp19)) :=
  propLogic12 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1397 : TopologyByExample.DSpace (sp19) :=
  propLogic23 _ _ _ Shared02.fact229 Shared03.fact608 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1398 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic23 _ _ _ Shared02.fact267 Shared03.fact617 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1399 : TopologyByExample.SoberSpace (sp19) :=
  propLogic23 _ _ _ Shared02.fact253 Shared03.fact614 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1400 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic16 _ _ _ Shared03.fact599 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1401 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic16 _ _ _ Shared03.fact613 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1402 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic16 _ _ _ Shared03.fact600 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1403 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic16 _ _ _ Shared03.fact603 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1404 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic23 _ _ _ Shared02.fact226 Shared03.fact607 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1405 : CompactSpace (sp19) :=
  propLogic23 _ _ _ Shared02.fact217 Shared03.fact605 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1406 : LocallyCompactSpace (sp19) :=
  propLogic23 _ _ _ Shared02.fact242 Shared03.fact612 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1407 : PrespectralSpace (sp19) :=
  propLogic23 _ _ _ Shared02.fact221 Shared03.fact606 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1408 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic16 _ _ _ Shared03.fact604 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1409 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic12 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1410 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic12 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1411 : ¬(Finite (sp19)) :=
  propLogic12 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1412 : ¬(Countable (sp19)) :=
  propLogic12 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1413 : FirstCountableTopology (sp19) :=
  propLogic23 _ _ _ Shared03.fact1126 Shared03.fact611 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1414 : ¬(SecondCountableTopology (sp19)) :=
  propLogic12 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1415 : BaireSpace (sp19) :=
  propLogic23 _ _ _ Shared02.fact210 Shared03.fact602 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1416 : T0Space (sp19) :=
  propLogic23 _ _ _ Shared03.fact1143 Shared03.fact616 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1417 : TopologyByExample.TDSpace (sp46) :=
  propLogic32 _ _ _ Shared02.fact259 Shared03.fact67 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1418 : ¬(T1Space (sp46)) :=
  have _h2928 : Nonempty (sp65) := condition482
  have _h2929 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.product-t1» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1419 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h2932 : Nonempty (sp65) := condition482
  have _h2933 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic65 _ _ _ Shared03.fact64 («conditional_rule.product-kc-space-factors» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1420 : ¬(T2Space (sp46)) :=
  have _h2936 : Nonempty (sp65) := condition482
  have _h2937 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact69 («conditional_rule.product-t2» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1421 : TopologyByExample.SoberSpace (sp46) :=
  propLogic32 _ _ _ Shared02.fact253 Shared03.fact53 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1422 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic3 _ _ fact1421 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp46)))
private theorem fact1423 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h2944 : Nonempty (sp65) := condition482
  have _h2945 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact48 («conditional_rule.product-alexandrov» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1424 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h2948 : Nonempty (sp65) := condition482
  have _h2949 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic66 _ _ _ _ _ Shared03.fact66 («conditional_rule.product-scott-transfers» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1425 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h2952 : Nonempty (sp65) := condition482
  have _h2953 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact50 («conditional_rule.product-b-space» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1426 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h2956 : Nonempty (sp65) := condition482
  have _h2957 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact49 («conditional_rule.product-c-space» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1427 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h2960 : Nonempty (sp65) := condition482
  have _h2961 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact46 («conditional_rule.product-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1428 : ¬(Finite (sp46)) :=
  have _h2964 : Nonempty (sp65) := condition482
  have _h2965 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic15 _ _ _ Shared03.fact61 («conditional_rule.product-finite» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1429 : BaireSpace (sp46) :=
  have _h2968 : Nonempty (sp65) := condition482
  have _h2969 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic81 _ _ _ _ _ _ _ Shared02.fact210 Shared03.fact52 Shared03.fact54 («conditional_rule.product-baire-transfers» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1430 : ¬(T1Space (sp43)) :=
  have _h2973 : Nonempty (sp65) := condition482
  have _h2974 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.product-t1» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1431 : ¬(T1Space (sp12)) :=
  propLogic16 _ _ _ fact1430 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1432 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h2979 : Nonempty (sp65) := condition482
  have _h2980 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic100 _ _ _ Shared02.fact241 («conditional_rule.product-kc-space-factors» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1433 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic16 _ _ _ fact1432 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1434 : ¬(T2Space (sp43)) :=
  have _h2985 : Nonempty (sp65) := condition482
  have _h2986 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic20 _ _ _ Shared02.fact263 («conditional_rule.product-t2» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1435 : ¬(T2Space (sp12)) :=
  propLogic16 _ _ _ fact1434 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1436 : TopologyByExample.DSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact1375 fact558 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1437 : TopologyByExample.SoberSpace (sp43) :=
  propLogic32 _ _ _ Shared02.fact253 Shared03.fact412 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1438 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic3 _ _ fact1437 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp43)))
private theorem fact1439 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact691 fact1438 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1440 : TopologyByExample.SoberSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact690 fact1437 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1441 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h3001 : Nonempty (sp65) := condition482
  have _h3002 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic20 _ _ _ Shared02.fact274 («conditional_rule.product-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1442 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic16 _ _ _ fact1441 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1443 : ¬(Finite (sp43)) :=
  have _h3007 : Nonempty (sp65) := condition482
  have _h3008 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic20 _ _ _ Shared02.fact231 («conditional_rule.product-finite» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1444 : ¬(Finite (sp12)) :=
  propLogic16 _ _ _ fact1443 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1445 : BaireSpace (sp43) :=
  have _h3013 : Nonempty (sp65) := condition482
  have _h3014 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition578
  propLogic81 _ _ _ _ _ _ _ Shared02.fact210 Shared03.fact403 Shared03.fact418 («conditional_rule.product-baire-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1446 : BaireSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact1093 fact1445 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1447 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic15 _ _ _ Shared03.fact563 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1448 : ¬(T1Space (sp25)) :=
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1449 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic20 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1450 : ¬(T2Space (sp25)) :=
  propLogic20 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1451 : TopologyByExample.DSpace (sp25) :=
  propLogic22 _ _ _ Shared02.fact229 Shared03.fact546 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1452 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic22 _ _ _ Shared02.fact267 Shared03.fact577 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1453 : TopologyByExample.SoberSpace (sp25) :=
  propLogic22 _ _ _ Shared02.fact253 Shared03.fact576 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1454 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic15 _ _ _ Shared02.fact1229 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1455 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic22 _ _ _ Shared03.fact1132 Shared02.fact1254 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1456 : TopologyByExample.BSpace (sp25) :=
  propLogic22 _ _ _ Shared02.fact203 Shared02.fact1231 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1457 : TopologyByExample.CSpace (sp25) :=
  propLogic22 _ _ _ Shared02.fact213 Shared02.fact1234 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1458 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic22 _ _ _ Shared02.fact226 Shared02.fact1242 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1459 : CompactSpace (sp25) :=
  propLogic22 _ _ _ Shared02.fact217 Shared02.fact1238 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1460 : LocallyCompactSpace (sp25) :=
  propLogic22 _ _ _ Shared02.fact242 Shared02.fact1251 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1461 : PrespectralSpace (sp25) :=
  propLogic22 _ _ _ Shared02.fact221 Shared02.fact1240 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1462 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic15 _ _ _ Shared03.fact532 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1463 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1464 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic20 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1465 : ¬(Finite (sp25)) :=
  propLogic20 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1466 : ¬(Countable (sp25)) :=
  propLogic20 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1467 : FirstCountableTopology (sp25) :=
  propLogic22 _ _ _ Shared03.fact1126 Shared02.fact1246 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1468 : ¬(SecondCountableTopology (sp25)) :=
  propLogic20 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1469 : BaireSpace (sp25) :=
  propLogic22 _ _ _ Shared02.fact210 Shared01.fact858 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1470 : T0Space (sp25) :=
  propLogic22 _ _ _ Shared03.fact1143 Shared03.fact568 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1471 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic15 _ _ _ Shared02.fact1434 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1472 : ¬(T1Space (sp14)) :=
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1473 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic20 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1474 : ¬(T2Space (sp14)) :=
  propLogic20 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1475 : TopologyByExample.DSpace (sp14) :=
  propLogic22 _ _ _ Shared02.fact229 Shared02.fact1428 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1476 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic22 _ _ _ Shared02.fact267 Shared02.fact1437 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1477 : TopologyByExample.SoberSpace (sp14) :=
  propLogic22 _ _ _ Shared02.fact253 Shared02.fact1433 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1478 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic15 _ _ _ Shared02.fact1417 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1479 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic22 _ _ _ Shared03.fact1132 Shared02.fact1431 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1480 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic15 _ _ _ Shared02.fact1418 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1481 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic15 _ _ _ Shared02.fact1420 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1482 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic22 _ _ _ Shared02.fact226 Shared02.fact1426 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1483 : CompactSpace (sp14) :=
  propLogic22 _ _ _ Shared02.fact217 Shared02.fact1422 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1484 : LocallyCompactSpace (sp14) :=
  propLogic22 _ _ _ Shared02.fact242 Shared02.fact1430 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1485 : ¬(PrespectralSpace (sp14)) :=
  propLogic15 _ _ _ Shared02.fact1424 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1486 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic22 _ _ _ Shared03.fact1118 Shared02.fact1421 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1487 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1488 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic20 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1489 : ¬(Finite (sp14)) :=
  propLogic20 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1490 : ¬(Countable (sp14)) :=
  propLogic20 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1491 : FirstCountableTopology (sp14) :=
  propLogic22 _ _ _ Shared03.fact1126 Shared02.fact1429 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1492 : ¬(SecondCountableTopology (sp14)) :=
  propLogic20 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1493 : BaireSpace (sp14) :=
  propLogic22 _ _ _ Shared02.fact210 Shared02.fact1419 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1494 : T0Space (sp14) :=
  propLogic22 _ _ _ Shared03.fact1143 Shared02.fact1435 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1495 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic25 _ _ _ Shared03.fact927 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1496 : ¬(T1Space (sp45)) :=
  propLogic14 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1497 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic14 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1498 : ¬(T2Space (sp45)) :=
  propLogic14 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1499 : TopologyByExample.DSpace (sp45) :=
  propLogic70 _ _ _ Shared02.fact229 Shared03.fact905 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1500 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic70 _ _ _ Shared02.fact267 Shared03.fact907 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1501 : TopologyByExample.SoberSpace (sp45) :=
  propLogic70 _ _ _ Shared02.fact253 Shared03.fact906 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1502 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic25 _ _ _ Shared03.fact897 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1503 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact1132 Shared03.fact1364 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1504 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic25 _ _ _ Shared03.fact901 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1505 : TopologyByExample.CSpace (sp45) :=
  propLogic70 _ _ _ Shared02.fact213 Shared03.fact903 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1506 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic70 _ _ _ Shared02.fact226 Shared03.fact915 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1507 : CompactSpace (sp45) :=
  propLogic70 _ _ _ Shared02.fact217 Shared03.fact912 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1508 : LocallyCompactSpace (sp45) :=
  propLogic70 _ _ _ Shared02.fact242 Shared03.fact904 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1509 : ¬(PrespectralSpace (sp45)) :=
  propLogic25 _ _ _ Shared03.fact900 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1510 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic70 _ _ _ Shared03.fact1118 Shared03.fact1359 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1511 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic14 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1512 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic14 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1513 : ¬(Finite (sp45)) :=
  propLogic14 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1514 : ¬(Countable (sp45)) :=
  propLogic14 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1515 : FirstCountableTopology (sp45) :=
  propLogic70 _ _ _ Shared03.fact1126 Shared03.fact918 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1516 : ¬(SecondCountableTopology (sp45)) :=
  propLogic14 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1517 : BaireSpace (sp45) :=
  propLogic70 _ _ _ Shared02.fact210 Shared03.fact1357 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1518 : T0Space (sp45) :=
  propLogic70 _ _ _ Shared03.fact1143 Shared03.fact894 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1519 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic16 _ _ _ Shared03.fact708 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1520 : ¬(T1Space (sp10)) :=
  propLogic12 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1521 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic12 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1522 : ¬(T2Space (sp10)) :=
  propLogic12 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1523 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic16 _ _ _ Shared03.fact701 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1524 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic16 _ _ _ Shared03.fact710 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1525 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic16 _ _ _ Shared03.fact707 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1526 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic16 _ _ _ Shared03.fact682 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1527 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic16 _ _ _ Shared03.fact706 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1528 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic16 _ _ _ Shared03.fact685 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1529 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic16 _ _ _ Shared03.fact693 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1530 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic23 _ _ _ Shared02.fact226 Shared03.fact700 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1531 : CompactSpace (sp10) :=
  propLogic23 _ _ _ Shared02.fact217 Shared03.fact697 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1532 : LocallyCompactSpace (sp10) :=
  propLogic23 _ _ _ Shared02.fact242 Shared03.fact705 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1533 : PrespectralSpace (sp10) :=
  propLogic23 _ _ _ Shared02.fact221 Shared03.fact698 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1534 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic23 _ _ _ Shared03.fact1118 Shared03.fact695 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1535 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic12 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1536 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic12 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1537 : ¬(Finite (sp10)) :=
  propLogic12 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1538 : ¬(Countable (sp10)) :=
  propLogic12 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1539 : FirstCountableTopology (sp10) :=
  propLogic23 _ _ _ Shared03.fact1126 Shared03.fact704 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1540 : ¬(SecondCountableTopology (sp10)) :=
  propLogic12 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1541 : BaireSpace (sp10) :=
  propLogic23 _ _ _ Shared02.fact210 Shared03.fact692 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1542 : T0Space (sp10) :=
  propLogic23 _ _ _ Shared03.fact1143 Shared03.fact709 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1543 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic17 _ _ fact733 («conditional_rule.closed-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1544 : Nonempty (sp37) := by
  have h3213 : Nonempty (sp65) := condition482
  let : Nonempty (sp65) := h3213
  have h3212 : Nonempty (sp37) := inferInstance
  exact h3212
private theorem fact1545 : ¬(T1Space (sp11)) :=
  have _h3214 : Nonempty (sp37) := condition1544
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1546 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h3217 : Nonempty (sp37) := condition1544
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1547 : ¬(T2Space (sp11)) :=
  have _h3220 : Nonempty (sp37) := condition1544
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1548 : TopologyByExample.DSpace (sp11) :=
  propLogic24 _ _ fact737 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1549 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic17 _ _ fact738 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1550 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic17 _ _ fact739 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1551 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic13 _ _ fact740 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1552 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic29 _ _ _ fact741 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1553 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic17 _ _ fact742 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1554 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic17 _ _ fact743 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1555 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic24 _ _ fact744 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1556 : CompactSpace (sp11) :=
  propLogic24 _ _ fact745 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1557 : LocallyCompactSpace (sp11) :=
  propLogic24 _ _ fact746 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1558 : PrespectralSpace (sp11) :=
  propLogic24 _ _ fact747 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1559 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic24 _ _ fact748 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1560 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic17 _ _ fact749 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1561 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h3249 : Nonempty (sp37) := condition1544
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1562 : ¬(Finite (sp11)) :=
  propLogic17 _ _ fact751 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1563 : ¬(Countable (sp11)) :=
  propLogic17 _ _ fact752 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1564 : FirstCountableTopology (sp11) :=
  propLogic24 _ _ fact753 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1565 : ¬(SecondCountableTopology (sp11)) :=
  propLogic17 _ _ fact754 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1566 : BaireSpace (sp11) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1567 : T0Space (sp11) :=
  propLogic24 _ _ fact756 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1568 : TopologyByExample.TDSpace (sp39) :=
  propLogic24 _ _ fact757 («conditional_rule.closed-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1569 : Nonempty (sp59) := by
  have h3267 : Nonempty (sp65) := condition482
  let : Nonempty (sp65) := h3267
  have h3266 : Nonempty (sp59) := inferInstance
  exact h3266
private theorem fact1570 : ¬(T1Space (sp39)) :=
  have _h3268 : Nonempty (sp59) := condition1569
  propLogic27 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact1571 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h3271 : Nonempty (sp59) := condition1569
  propLogic27 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact1572 : ¬(T2Space (sp39)) :=
  have _h3274 : Nonempty (sp59) := condition1569
  propLogic27 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact1573 : TopologyByExample.DSpace (sp39) :=
  propLogic24 _ _ fact761 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact1574 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic17 _ _ fact762 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact1575 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic17 _ _ fact763 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact1576 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic13 _ _ fact764 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact1577 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic29 _ _ _ fact765 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact1578 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic17 _ _ fact766 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact1579 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic17 _ _ fact767 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact1580 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic24 _ _ fact768 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact1581 : CompactSpace (sp39) :=
  propLogic24 _ _ fact769 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact1582 : LocallyCompactSpace (sp39) :=
  propLogic24 _ _ fact770 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact1583 : PrespectralSpace (sp39) :=
  propLogic24 _ _ fact771 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact1584 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic24 _ _ fact772 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact1585 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic17 _ _ fact773 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact1586 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h3303 : Nonempty (sp59) := condition1569
  propLogic27 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1587 : ¬(Finite (sp39)) :=
  propLogic17 _ _ fact775 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact1588 : ¬(Countable (sp39)) :=
  propLogic17 _ _ fact776 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact1589 : FirstCountableTopology (sp39) :=
  propLogic24 _ _ fact777 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact1590 : ¬(SecondCountableTopology (sp39)) :=
  propLogic17 _ _ fact778 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact1591 : BaireSpace (sp39) :=
  propLogic18 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact1592 : T0Space (sp39) :=
  propLogic24 _ _ fact780 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact1593 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic15 _ _ _ Shared00.fact1286 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1594 : ¬(T1Space (sp17)) :=
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1595 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic20 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1596 : ¬(T2Space (sp17)) :=
  propLogic20 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1597 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic15 _ _ _ Shared02.fact1351 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1598 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic15 _ _ _ Shared02.fact1371 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1599 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic15 _ _ _ Shared02.fact1365 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1600 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic15 _ _ _ Shared00.fact1265 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1601 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic22 _ _ _ Shared03.fact1132 Shared02.fact1360 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1602 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic15 _ _ _ Shared00.fact1268 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1603 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic15 _ _ _ Shared00.fact1269 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1604 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic22 _ _ _ Shared02.fact226 Shared00.fact1279 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1605 : CompactSpace (sp17) :=
  propLogic22 _ _ _ Shared02.fact217 Shared00.fact1271 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1606 : LocallyCompactSpace (sp17) :=
  propLogic22 _ _ _ Shared02.fact242 Shared00.fact1284 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1607 : PrespectralSpace (sp17) :=
  propLogic22 _ _ _ Shared02.fact221 Shared00.fact1274 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1608 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic22 _ _ _ Shared03.fact1118 Shared02.fact1349 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1609 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1610 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic20 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1611 : ¬(Finite (sp17)) :=
  propLogic20 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1612 : ¬(Countable (sp17)) :=
  propLogic20 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1613 : FirstCountableTopology (sp17) :=
  propLogic22 _ _ _ Shared03.fact1126 Shared02.fact1356 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1614 : ¬(SecondCountableTopology (sp17)) :=
  propLogic20 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1615 : BaireSpace (sp17) :=
  propLogic22 _ _ _ Shared02.fact210 Shared02.fact1344 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1616 : T0Space (sp17) :=
  propLogic22 _ _ _ Shared03.fact1143 Shared02.fact1369 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1617 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic25 _ _ _ Shared03.fact679 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1618 : ¬(T1Space (sp44)) :=
  propLogic14 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1619 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic14 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1620 : ¬(T2Space (sp44)) :=
  propLogic14 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1621 : TopologyByExample.DSpace (sp44) :=
  propLogic70 _ _ _ Shared02.fact229 Shared03.fact1375 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1622 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic70 _ _ _ Shared02.fact267 Shared03.fact691 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1623 : TopologyByExample.SoberSpace (sp44) :=
  propLogic70 _ _ _ Shared02.fact253 Shared03.fact690 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1624 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic25 _ _ _ Shared03.fact680 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1625 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic70 _ _ _ Shared03.fact1132 Shared03.fact1106 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1626 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic25 _ _ _ Shared03.fact684 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1627 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic25 _ _ _ Shared03.fact683 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1628 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic70 _ _ _ Shared02.fact226 Shared03.fact699 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1629 : CompactSpace (sp44) :=
  propLogic70 _ _ _ Shared02.fact217 Shared03.fact696 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1630 : LocallyCompactSpace (sp44) :=
  propLogic70 _ _ _ Shared02.fact242 Shared03.fact689 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1631 : PrespectralSpace (sp44) :=
  propLogic70 _ _ _ Shared02.fact221 Shared03.fact688 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1632 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic70 _ _ _ Shared03.fact1118 Shared03.fact1120 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1633 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic14 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1634 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic14 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1635 : ¬(Finite (sp44)) :=
  propLogic14 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1636 : ¬(Countable (sp44)) :=
  propLogic14 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1637 : FirstCountableTopology (sp44) :=
  propLogic70 _ _ _ Shared03.fact1126 Shared03.fact703 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1638 : ¬(SecondCountableTopology (sp44)) :=
  propLogic14 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1639 : BaireSpace (sp44) :=
  propLogic70 _ _ _ Shared02.fact210 Shared03.fact1093 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1640 : T0Space (sp44) :=
  propLogic70 _ _ _ Shared03.fact1143 Shared03.fact678 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1641 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic16 _ _ _ Shared02.fact710 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1642 : ¬(T1Space (sp13)) :=
  propLogic12 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1643 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic12 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1644 : ¬(T2Space (sp13)) :=
  propLogic12 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1645 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic16 _ _ _ Shared02.fact692 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1646 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic16 _ _ _ Shared02.fact716 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1647 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic16 _ _ _ Shared02.fact709 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1648 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic16 _ _ _ Shared02.fact666 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1649 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic16 _ _ _ Shared02.fact705 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1650 : TopologyByExample.BSpace (sp13) :=
  propLogic23 _ _ _ Shared02.fact203 Shared02.fact669 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1651 : TopologyByExample.CSpace (sp13) :=
  propLogic23 _ _ _ Shared02.fact213 Shared02.fact676 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1652 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic23 _ _ _ Shared02.fact226 Shared02.fact687 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1653 : CompactSpace (sp13) :=
  propLogic23 _ _ _ Shared02.fact217 Shared02.fact681 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1654 : LocallyCompactSpace (sp13) :=
  propLogic23 _ _ _ Shared02.fact242 Shared02.fact704 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1655 : PrespectralSpace (sp13) :=
  propLogic23 _ _ _ Shared02.fact221 Shared02.fact684 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1656 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact1118 Shared02.fact679 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1657 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic12 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1658 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic12 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1659 : ¬(Finite (sp13)) :=
  propLogic12 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1660 : ¬(Countable (sp13)) :=
  propLogic12 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1661 : FirstCountableTopology (sp13) :=
  propLogic23 _ _ _ Shared03.fact1126 Shared02.fact699 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1662 : ¬(SecondCountableTopology (sp13)) :=
  propLogic12 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1663 : BaireSpace (sp13) :=
  propLogic23 _ _ _ Shared02.fact210 Shared02.fact674 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1664 : T0Space (sp13) :=
  propLogic23 _ _ _ Shared03.fact1143 Shared02.fact711 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1665 : TopologyByExample.TDSpace (sp41) :=
  propLogic22 _ _ _ Shared02.fact259 Shared03.fact662 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1666 : ¬(T1Space (sp41)) :=
  propLogic15 _ _ _ Shared03.fact666 («conditional_rule.sum-t1» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1667 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic15 _ _ _ Shared03.fact654 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1668 : ¬(T2Space (sp41)) :=
  propLogic15 _ _ _ Shared03.fact668 («conditional_rule.sum-t2» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1669 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic15 _ _ _ Shared03.fact644 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1670 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic15 _ _ _ Shared03.fact653 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1671 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic15 _ _ _ Shared03.fact660 («conditional_rule.sum-sober» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1672 : AlexandrovDiscrete (sp41) :=
  propLogic22 _ _ _ fact632 Shared03.fact618 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1673 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic15 _ _ _ Shared03.fact646 («conditional_rule.sum-scott» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1674 : TopologyByExample.BSpace (sp41) :=
  propLogic22 _ _ _ Shared02.fact203 Shared03.fact620 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1675 : TopologyByExample.CSpace (sp41) :=
  propLogic22 _ _ _ Shared02.fact213 Shared03.fact626 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1676 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic22 _ _ _ Shared02.fact226 Shared03.fact639 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1677 : CompactSpace (sp41) :=
  propLogic22 _ _ _ Shared02.fact217 Shared03.fact632 («conditional_rule.sum-compact» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1678 : LocallyCompactSpace (sp41) :=
  propLogic22 _ _ _ Shared02.fact242 Shared03.fact638 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1679 : PrespectralSpace (sp41) :=
  propLogic22 _ _ _ Shared02.fact221 Shared03.fact635 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1680 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact1118 Shared01.fact229 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1681 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1682 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic15 _ _ _ Shared03.fact676 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1683 : ¬(Finite (sp41)) :=
  propLogic15 _ _ _ Shared03.fact647 («conditional_rule.sum-finite» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1684 : ¬(Countable (sp41)) :=
  propLogic15 _ _ _ Shared03.fact642 («conditional_rule.sum-countable» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1685 : FirstCountableTopology (sp41) :=
  propLogic22 _ _ _ Shared03.fact1126 Shared03.fact649 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1686 : ¬(SecondCountableTopology (sp41)) :=
  propLogic15 _ _ _ Shared03.fact658 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1687 : BaireSpace (sp41) :=
  propLogic22 _ _ _ Shared02.fact210 Shared03.fact686 («conditional_rule.sum-baire» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1688 : T0Space (sp41) :=
  propLogic22 _ _ _ Shared03.fact1143 Shared03.fact652 («conditional_rule.sum-t0» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1689 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic15 _ _ _ Shared03.fact158 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1690 : ¬(T1Space (sp50)) :=
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1691 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic20 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1692 : ¬(T2Space (sp50)) :=
  propLogic20 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1693 : TopologyByExample.DSpace (sp50) :=
  propLogic22 _ _ _ Shared02.fact229 Shared03.fact545 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1694 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic22 _ _ _ Shared02.fact267 Shared03.fact601 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1695 : TopologyByExample.SoberSpace (sp50) :=
  propLogic22 _ _ _ Shared02.fact253 Shared03.fact575 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1696 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic15 _ _ _ Shared03.fact159 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1697 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic22 _ _ _ Shared03.fact1132 Shared01.fact396 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1698 : TopologyByExample.BSpace (sp50) :=
  propLogic22 _ _ _ Shared02.fact203 Shared03.fact191 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1699 : TopologyByExample.CSpace (sp50) :=
  propLogic22 _ _ _ Shared02.fact213 Shared03.fact192 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1700 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic22 _ _ _ Shared02.fact226 Shared03.fact194 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1701 : CompactSpace (sp50) :=
  propLogic22 _ _ _ Shared02.fact217 Shared03.fact587 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1702 : LocallyCompactSpace (sp50) :=
  propLogic22 _ _ _ Shared02.fact242 Shared03.fact193 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1703 : PrespectralSpace (sp50) :=
  propLogic22 _ _ _ Shared02.fact221 Shared03.fact589 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1704 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic22 _ _ _ Shared03.fact1118 Shared03.fact176 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1705 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1706 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic20 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1707 : ¬(Finite (sp50)) :=
  propLogic20 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1708 : ¬(Countable (sp50)) :=
  propLogic20 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1709 : FirstCountableTopology (sp50) :=
  propLogic22 _ _ _ Shared03.fact1126 Shared03.fact610 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1710 : ¬(SecondCountableTopology (sp50)) :=
  propLogic20 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1711 : BaireSpace (sp50) :=
  propLogic22 _ _ _ Shared02.fact210 Shared01.fact389 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1712 : T0Space (sp50) :=
  propLogic22 _ _ _ Shared03.fact1143 Shared03.fact157 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1713 : TopologyByExample.TDSpace (sp47) :=
  propLogic22 _ _ _ Shared02.fact259 Shared02.fact399 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1714 : ¬(T1Space (sp47)) :=
  propLogic20 _ _ _ Shared02.fact261 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1715 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic20 _ _ _ Shared02.fact241 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1716 : ¬(T2Space (sp47)) :=
  propLogic20 _ _ _ Shared02.fact263 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1717 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic15 _ _ _ Shared03.fact1065 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1718 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic15 _ _ _ Shared03.fact1079 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1719 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic15 _ _ _ Shared03.fact1080 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1720 : AlexandrovDiscrete (sp47) :=
  propLogic22 _ _ _ fact632 Shared03.fact1060 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1721 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic22 _ _ _ Shared03.fact1132 Shared03.fact1075 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1722 : TopologyByExample.BSpace (sp47) :=
  propLogic22 _ _ _ Shared02.fact203 Shared02.fact380 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1723 : TopologyByExample.CSpace (sp47) :=
  propLogic22 _ _ _ Shared02.fact213 Shared02.fact382 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1724 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic22 _ _ _ Shared02.fact226 Shared03.fact1062 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1725 : CompactSpace (sp47) :=
  propLogic22 _ _ _ Shared02.fact217 Shared02.fact385 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1726 : LocallyCompactSpace (sp47) :=
  propLogic22 _ _ _ Shared02.fact242 Shared03.fact1061 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1727 : PrespectralSpace (sp47) :=
  propLogic22 _ _ _ Shared02.fact221 Shared02.fact386 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1728 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic22 _ _ _ Shared03.fact1118 Shared02.fact384 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1729 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic20 _ _ _ Shared02.fact230 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1730 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic20 _ _ _ Shared02.fact274 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1731 : ¬(Finite (sp47)) :=
  propLogic20 _ _ _ Shared02.fact231 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1732 : ¬(Countable (sp47)) :=
  propLogic20 _ _ _ Shared02.fact228 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1733 : FirstCountableTopology (sp47) :=
  propLogic22 _ _ _ Shared03.fact1126 Shared03.fact1317 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1734 : ¬(SecondCountableTopology (sp47)) :=
  propLogic20 _ _ _ Shared03.fact1136 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1735 : BaireSpace (sp47) :=
  propLogic22 _ _ _ Shared02.fact210 Shared03.fact1057 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1736 : T0Space (sp47) :=
  propLogic22 _ _ _ Shared03.fact1143 Shared03.fact1078 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1737 : TopologyByExample.DSpace Bool :=
  propLogic0 _ _ Shared03.fact8 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Bool)))
private theorem fact1738 : TopologyByExample.CoherentSpace Bool :=
  propLogic0 _ _ Shared02.fact219 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Bool)))
private theorem fact1739 : Countable Bool :=
  propLogic0 _ _ Shared03.fact19 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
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
-- 10001100000000000001000: sum(poset-two-zeros, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524337 : Nat).testBit i.val) :=
  Core.mk_realises 524337 (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact336, realises137⟩
-- 10001100000010000001000: open-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact337, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (528433 : Nat).testBit i.val) :=
  Core.mk_realises 528433 (dec_true fact337) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_true fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact362, realises150⟩
-- 00001100000000010001000: sum(nat-top-scott, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557104 : Nat).testBit i.val) :=
  Core.mk_realises 557104 (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_true fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_true fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557104 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact386, realises171⟩
-- 11101100000000010001000: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨Shared03.fact511, Shared03.fact448, Shared03.fact470, Shared00.fact244, Shared03.fact485, Shared03.fact481, Shared03.fact516, Shared03.fact451, Shared03.fact512, Shared03.fact455, Shared03.fact454, Shared03.fact482, Shared03.fact462, Shared03.fact453, Shared03.fact474, Shared03.fact471, Shared03.fact504, Shared00.fact246, Shared03.fact487, Shared03.fact458, Shared03.fact491, Shared03.fact514, Shared03.fact466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (557111 : Nat).testBit i.val) :=
  Core.mk_realises 557111 (dec_true Shared03.fact511) (dec_true Shared03.fact448) (dec_true Shared03.fact470) (dec_false Shared00.fact244) (dec_true Shared03.fact485) (dec_true Shared03.fact481) (dec_false Shared03.fact516) (dec_false Shared03.fact451) (dec_false Shared03.fact512) (dec_false Shared03.fact455) (dec_false Shared03.fact454) (dec_false Shared03.fact482) (dec_false Shared03.fact462) (dec_false Shared03.fact453) (dec_false Shared03.fact474) (dec_true Shared03.fact471) (dec_false Shared03.fact504) (dec_false Shared00.fact246) (dec_false Shared03.fact487) (dec_true Shared03.fact458) (dec_false Shared03.fact491) (dec_false Shared03.fact514) (dec_false Shared03.fact466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, Shared03.fact519, realises174⟩
-- 00001100000010010001000: open-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact387, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (561200 : Nat).testBit i.val) :=
  Core.mk_realises 561200 (dec_false fact387) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_true fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_true fact401) (dec_false fact402) (dec_false fact403) (dec_true fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_true fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact412, realises187⟩
-- 10001100000010010001000: open-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared03.fact518, Shared03.fact495, Shared03.fact497, Shared03.fact521, Shared03.fact486, Shared03.fact522, Shared03.fact517, Shared03.fact452, Shared03.fact513, Shared03.fact456, Shared03.fact468, Shared03.fact483, Shared03.fact473, Shared03.fact498, Shared03.fact475, Shared03.fact472, Shared03.fact505, Shared03.fact523, Shared03.fact488, Shared03.fact484, Shared03.fact492, Shared03.fact515, Shared03.fact467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (561201 : Nat).testBit i.val) :=
  Core.mk_realises 561201 (dec_true Shared03.fact518) (dec_false Shared03.fact495) (dec_false Shared03.fact497) (dec_false Shared03.fact521) (dec_true Shared03.fact486) (dec_true Shared03.fact522) (dec_false Shared03.fact517) (dec_false Shared03.fact452) (dec_false Shared03.fact513) (dec_false Shared03.fact456) (dec_false Shared03.fact468) (dec_false Shared03.fact483) (dec_true Shared03.fact473) (dec_false Shared03.fact498) (dec_false Shared03.fact475) (dec_true Shared03.fact472) (dec_false Shared03.fact505) (dec_false Shared03.fact523) (dec_false Shared03.fact488) (dec_true Shared03.fact484) (dec_false Shared03.fact492) (dec_false Shared03.fact515) (dec_false Shared03.fact467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared03.fact520, realises188⟩
-- 10000000000111000000100: sum(either-or, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  Core.mk_realises 1062913 (dec_true fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_true fact425) (dec_true fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact436, realises236⟩
-- 10000000000111100000100: sum(either-or, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness254 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises254 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  Core.mk_realises 1079297 (dec_true fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_true fact448) (dec_true fact449) (dec_true fact450) (dec_true fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow254 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact460, realises254⟩
-- 00001000000111100000100: sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness255 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact461, fact462, fact463, fact464, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact474, fact476, fact478, fact480, fact485, fact487, fact488, fact489, fact491, fact493, fact495, fact496⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises255 : Core.studyRow (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  Core.mk_realises 1079312 (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_true fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_true fact474) (dec_true fact476) (dec_true fact478) (dec_true fact480) (dec_false fact485) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact491) (dec_true fact493) (dec_false fact495) (dec_false fact496)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow255 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact498, realises255⟩
-- 10001000000111100000100: sum(either-or, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness256 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises256 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  Core.mk_realises 1079313 (dec_true fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_true fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_true fact510) (dec_true fact511) (dec_true fact512) (dec_true fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_true fact519) (dec_false fact520) (dec_false fact521)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow256 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact522, realises256⟩
-- 11001000000111100000100: sum(double-arrow, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness257 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises257 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  Core.mk_realises 1079315 (dec_true fact523) (dec_true fact524) (dec_false fact525) (dec_false fact526) (dec_true fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_true fact534) (dec_true fact535) (dec_true fact536) (dec_true fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_true fact543) (dec_false fact544) (dec_false fact545)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact546, realises257⟩
-- 00000000100111100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness258 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact556, fact561, fact563, fact565, fact568, fact571, fact574, fact577, fact581, fact584, fact585, fact586, fact589, fact592, fact595, fact596⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises258 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  Core.mk_realises 1079552 (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact556) (dec_true fact561) (dec_false fact563) (dec_false fact565) (dec_true fact568) (dec_true fact571) (dec_true fact574) (dec_true fact577) (dec_false fact581) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact589) (dec_true fact592) (dec_false fact595) (dec_false fact596)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact599, realises258⟩
-- 00000000111111100000100: sum(either-or, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  Core.mk_realises 1081088 (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_true fact608) (dec_true fact609) (dec_true fact610) (dec_true fact611) (dec_true fact612) (dec_true fact613) (dec_true fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_true fact620) (dec_false fact621) (dec_false fact622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact623, realises261⟩
-- 10000001111111100000100: sum(nat-upper-alexandrov, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness262 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact634, fact635, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises262 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  Core.mk_realises 1081217 (dec_true fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_true fact634) (dec_true fact635) (dec_true fact637) (dec_true fact638) (dec_true fact639) (dec_true fact640) (dec_true fact641) (dec_true fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_true fact648) (dec_false fact649) (dec_false fact650)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact651, realises262⟩
-- 00000000100101010000100: sum(either-or, sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness284 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact652, fact653, fact654, fact655, Shared03.fact1125, Shared03.fact1147, Shared03.fact1142, fact656, Shared03.fact1135, fact657, fact658, fact659, fact660, fact661, fact662, Shared03.fact1122, fact663, fact664, fact665, fact666, Shared03.fact1130, Shared03.fact1137, fact667⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises284 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  Core.mk_realises 1091840 (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false Shared03.fact1125) (dec_false Shared03.fact1147) (dec_false Shared03.fact1142) (dec_false fact656) (dec_true Shared03.fact1135) (dec_false fact657) (dec_false fact658) (dec_true fact659) (dec_false fact660) (dec_true fact661) (dec_false fact662) (dec_true Shared03.fact1122) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_true Shared03.fact1130) (dec_false Shared03.fact1137) (dec_false fact667)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow284 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, Shared03.fact1145, realises284⟩
-- 00000000101101010000100: sum(either-or, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness286 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises286 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  Core.mk_realises 1092864 (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_true fact676) (dec_false fact677) (dec_true fact678) (dec_true fact679) (dec_false fact680) (dec_true fact681) (dec_false fact682) (dec_true fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_true fact688) (dec_false fact689) (dec_false fact690)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow286 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact691, realises286⟩
-- 00000000100111010000100: open-extension(sum(either-or, sum(real-scott, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness292 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact692, fact694, fact695, fact696, Shared01.fact550, Shared01.fact592, Shared01.fact583, fact697, Shared01.fact570, fact698, fact699, fact700, Shared01.fact546, fact701, fact702, Shared01.fact545, fact703, fact704, fact705, fact706, Shared01.fact560, Shared01.fact577, fact707⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises292 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  Core.mk_realises 1095936 (dec_false fact692) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false Shared01.fact550) (dec_false Shared01.fact592) (dec_false Shared01.fact583) (dec_false fact697) (dec_true Shared01.fact570) (dec_false fact698) (dec_false fact699) (dec_true fact700) (dec_true Shared01.fact546) (dec_true fact701) (dec_false fact702) (dec_true Shared01.fact545) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true Shared01.fact560) (dec_false Shared01.fact577) (dec_false fact707)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow292 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, Shared01.fact589, realises292⟩
-- 00000000101111010000100: open-extension(sum(either-or, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness294 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact708, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises294 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  Core.mk_realises 1096960 (dec_false fact708) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_true fact717) (dec_false fact718) (dec_true fact719) (dec_true fact720) (dec_true fact721) (dec_true fact722) (dec_false fact723) (dec_true fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow294 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact732, realises294⟩
-- 00001000000111110000100: sum(either-or, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness307 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises307 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  Core.mk_realises 1112080 (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_true fact744) (dec_true fact745) (dec_true fact746) (dec_true fact747) (dec_true fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow307 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact756, realises307⟩
-- 10001000000111110000100: sum(either-or, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness308 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises308 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  Core.mk_realises 1112081 (dec_true fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768) (dec_true fact769) (dec_true fact770) (dec_true fact771) (dec_true fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_false fact779)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow308 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact780, realises308⟩
-- 11001000000111110000100: sum(double-arrow, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness309 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) := ⟨fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises309 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  Core.mk_realises 1112083 (dec_true fact781) (dec_true fact782) (dec_false fact783) (dec_false fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792) (dec_true fact793) (dec_true fact794) (dec_true fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow309 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)), inferInstance, fact804, realises309⟩
-- 00000000100111110000100: sum(either-or, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness310 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises310 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  Core.mk_realises 1112320 (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_true fact813) (dec_false fact814) (dec_false fact815) (dec_true fact816) (dec_true fact817) (dec_true fact818) (dec_true fact819) (dec_true fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow310 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact828, realises310⟩
-- 10000001011111110000100: sum(either-or, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness312 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises312 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  Core.mk_realises 1113729 (dec_true fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_true fact836) (dec_false fact837) (dec_true fact838) (dec_true fact839) (dec_true fact840) (dec_true fact841) (dec_true fact842) (dec_true fact843) (dec_true fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow312 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact852, realises312⟩
-- 00000000111111110000100: sum(either-or, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness313 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises313 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  Core.mk_realises 1113856 (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact861) (dec_true fact862) (dec_true fact863) (dec_true fact864) (dec_true fact865) (dec_true fact866) (dec_true fact867) (dec_true fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow313 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact876, realises313⟩
-- 10000001111111110000100: sum(either-or, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness314 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises314 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  Core.mk_realises 1113985 (dec_true fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884) (dec_true fact885) (dec_true fact886) (dec_true fact887) (dec_true fact888) (dec_true fact889) (dec_true fact890) (dec_true fact891) (dec_true fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_true fact897) (dec_false fact898) (dec_false fact899)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow314 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact900, realises314⟩
-- 10001110000000000000110: product(erdos-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness329 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact901, fact903, fact904, fact905, fact906, fact908, fact907, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises329 : Core.studyRow ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  Core.mk_realises 3145841 (dec_true fact901) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_true fact908) (dec_true fact907) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922) (dec_true fact923) (dec_false fact924)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow329 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact925, realises329⟩
-- 11111110000000010000110: erdos-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness378 : (TopologyByExample.TDSpace TopologyByExample.ErdosSpace) ∧ (T1Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ErdosSpace) ∧ (T2Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ErdosSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(CompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ErdosSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace)) ∧ (¬(Finite TopologyByExample.ErdosSpace)) ∧ (¬(Countable TopologyByExample.ErdosSpace)) ∧ (FirstCountableTopology TopologyByExample.ErdosSpace) ∧ (SecondCountableTopology TopologyByExample.ErdosSpace) ∧ (¬(BaireSpace TopologyByExample.ErdosSpace)) := ⟨Shared02.fact302, Shared02.fact277, Shared02.fact281, Shared02.fact276, Shared02.fact298, Shared02.fact305, Shared02.fact295, Shared02.fact280, Shared02.fact303, Shared02.fact283, Shared02.fact292, Shared02.fact296, Shared02.fact294, Shared02.fact291, Shared02.fact282, Shared02.fact293, Shared02.fact301, Shared02.fact278, Shared02.fact299, Shared02.fact297, Shared02.fact300, Shared02.fact287, Shared02.fact286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises378 : Core.studyRow (TopologyByExample.ErdosSpace) = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  Core.mk_realises 3178623 (dec_true Shared02.fact302) (dec_true Shared02.fact277) (dec_true Shared02.fact281) (dec_true Shared02.fact276) (dec_true Shared02.fact298) (dec_true Shared02.fact305) (dec_true Shared02.fact295) (dec_false Shared02.fact280) (dec_false Shared02.fact303) (dec_false Shared02.fact283) (dec_false Shared02.fact292) (dec_false Shared02.fact296) (dec_false Shared02.fact294) (dec_false Shared02.fact291) (dec_false Shared02.fact282) (dec_true Shared02.fact293) (dec_false Shared02.fact301) (dec_false Shared02.fact278) (dec_false Shared02.fact299) (dec_false Shared02.fact297) (dec_true Shared02.fact300) (dec_true Shared02.fact287) (dec_false Shared02.fact286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow378 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosSpace), inferInstance, Shared02.fact304, realises378⟩
-- 10001110000010010000110: open-extension(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness385 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) := ⟨fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises385 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)) = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  Core.mk_realises 3182705 (dec_true fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_true fact930) (dec_true fact931) (dec_true fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_true fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_true fact946) (dec_true fact947) (dec_false fact948)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow385 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)), inferInstance, fact949, realises385⟩
-- 10000000000111100000001: sum(fort-two-to-c, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness566 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact973⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises566 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  Core.mk_realises 4225025 (dec_true fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_true fact961) (dec_true fact962) (dec_true fact963) (dec_true fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_true fact973)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow566 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact974, realises566⟩
-- 11001110000111100000001: product(fort-two-to-c, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness572 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact975, fact976, fact978, fact979, fact981, fact984, fact983, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises572 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  Core.mk_realises 4225139 (dec_true fact975) (dec_true fact976) (dec_false fact978) (dec_false fact979) (dec_true fact981) (dec_true fact984) (dec_true fact983) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact989) (dec_true fact990) (dec_true fact991) (dec_true fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_true fact1000)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow572 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1001, realises572⟩
-- 00000000000111110000001: sum(either-or, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness647 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises647 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  Core.mk_realises 4257792 (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_true fact1014) (dec_true fact1015) (dec_true fact1016) (dec_true fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_true fact1024)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow647 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1025, realises647⟩
-- 00001110000111110000001: sum(either-or, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness652 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises652 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  Core.mk_realises 4257904 (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_true fact1030) (dec_true fact1031) (dec_true fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037) (dec_true fact1038) (dec_true fact1039) (dec_true fact1040) (dec_true fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_true fact1048)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow652 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1049, realises652⟩
-- 11111110000111110100001: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness672 : (TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (LocallyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (PrespectralSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (BaireSpace TopologyByExample.FortTwoToC.Space) := ⟨fact4, fact3, fact39, fact2, fact980, fact1050, fact982, fact17, fact19, fact22, fact21, fact28, fact12, fact27, fact36, fact1051, fact40, fact35, fact15, fact48, fact50, fact14, fact972⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises672 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  Core.mk_realises 4388991 (dec_true fact4) (dec_true fact3) (dec_true fact39) (dec_true fact2) (dec_true fact980) (dec_true fact1050) (dec_true fact982) (dec_false fact17) (dec_false fact19) (dec_false fact22) (dec_false fact21) (dec_true fact28) (dec_true fact12) (dec_true fact27) (dec_true fact36) (dec_true fact1051) (dec_false fact40) (dec_true fact35) (dec_false fact15) (dec_false fact48) (dec_false fact50) (dec_false fact14) (dec_true fact972)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow672 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact54, realises672⟩
-- 10001100000000000001001: closed-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness678 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises678 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  Core.mk_realises 4718641 (dec_true fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056) (dec_true fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_true fact1071) (dec_false fact1072) (dec_false fact1073) (dec_true fact1074)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow678 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1075, realises678⟩
-- 00001100000010000001001: closed-extension(open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness688 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1076, fact1077, fact1079, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1078, fact1097, fact1104, fact1105, fact1106, fact1102, fact1107, fact1108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises688 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  Core.mk_realises 4722736 (dec_false fact1076) (dec_false fact1077) (dec_false fact1079) (dec_false fact1085) (dec_true fact1086) (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_true fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1078) (dec_false fact1097) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_false fact1102) (dec_false fact1107) (dec_true fact1108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow688 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1109, realises688⟩
-- 10001100000010000001001: closed-extension(open-extension(sum(poset-two-zeros, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness689 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1110, fact1119, fact1121, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1120, fact1137, fact1140, fact1141, fact1111, fact1117, fact1142, fact1143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises689 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  Core.mk_realises 4722737 (dec_true fact1110) (dec_false fact1119) (dec_false fact1121) (dec_false fact1125) (dec_true fact1126) (dec_true fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1120) (dec_false fact1137) (dec_false fact1140) (dec_false fact1141) (dec_true fact1111) (dec_false fact1117) (dec_false fact1142) (dec_true fact1143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow689 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1144, realises689⟩
-- 00001100000000010001001: closed-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness707 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises707 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  Core.mk_realises 4751408 (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_true fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_true fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow707 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1168, realises707⟩
-- 10001100000000010001001: closed-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness708 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact1169, fact1175, fact1177, fact1179, fact1180, fact1181, fact1178, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1194, fact1173, fact1195, fact1196, fact1192, fact1197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises708 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  Core.mk_realises 4751409 (dec_true fact1169) (dec_false fact1175) (dec_false fact1177) (dec_false fact1179) (dec_true fact1180) (dec_true fact1181) (dec_false fact1178) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_true fact1190) (dec_false fact1191) (dec_false fact1194) (dec_false fact1173) (dec_true fact1195) (dec_false fact1196) (dec_false fact1192) (dec_true fact1197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow708 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact1198, realises708⟩
-- 00001100000010010001001: closed-extension(open-extension(sum(nat-top-scott, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness720 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1199, fact1200, fact1202, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1226, fact1227, fact1228, fact1224, fact1229, fact1230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises720 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  Core.mk_realises 4755504 (dec_false fact1199) (dec_false fact1200) (dec_false fact1202) (dec_false fact1206) (dec_true fact1207) (dec_true fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_true fact1215) (dec_false fact1216) (dec_false fact1217) (dec_true fact1218) (dec_false fact1219) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228) (dec_false fact1224) (dec_false fact1229) (dec_true fact1230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow720 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1231, realises720⟩
-- 10001100000010010001001: closed-extension(open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness721 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1232, fact1241, fact1243, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1265, fact1266, fact1233, fact1239, fact1267, fact1268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises721 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  Core.mk_realises 4755505 (dec_true fact1232) (dec_false fact1241) (dec_false fact1243) (dec_false fact1249) (dec_true fact1250) (dec_true fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_true fact1261) (dec_false fact1262) (dec_false fact1265) (dec_false fact1266) (dec_true fact1233) (dec_false fact1239) (dec_false fact1267) (dec_true fact1268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow721 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1269, realises721⟩
-- 00001110000111000000101: sum(either-or, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness772 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises772 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  Core.mk_realises 5257328 (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_true fact1274) (dec_true fact1275) (dec_true fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_true fact1281) (dec_true fact1282) (dec_true fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_true fact1290) (dec_false fact1291) (dec_true fact1292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow772 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1293, realises772⟩
-- 00001110100111000000101: sum(either-or, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness776 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises776 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257584 : Nat).testBit i.val) :=
  Core.mk_realises 5257584 (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_true fact1298) (dec_true fact1299) (dec_true fact1300) (dec_false fact1301) (dec_true fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_true fact1306) (dec_true fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_true fact1314) (dec_false fact1315) (dec_true fact1316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow776 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1317, realises776⟩
-- 00001110101111000000101: sum(either-or, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness779 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises779 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258608 : Nat).testBit i.val) :=
  Core.mk_realises 5258608 (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_true fact1323) (dec_true fact1324) (dec_false fact1325) (dec_true fact1326) (dec_false fact1327) (dec_true fact1328) (dec_true fact1329) (dec_true fact1330) (dec_true fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_true fact1338) (dec_false fact1339) (dec_true fact1340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow779 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258608 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1341, realises779⟩
-- 00001000000111100000101: closed-extension(sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness797 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1342, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises797 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  Core.mk_realises 5273616 (dec_false fact1342) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_true fact1355) (dec_true fact1356) (dec_true fact1357) (dec_true fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_true fact1364) (dec_false fact1365) (dec_true fact1366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow797 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1367, realises797⟩
-- 10001000000111100000101: closed-extension(sum(either-or, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness798 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1368, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises798 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  Core.mk_realises 5273617 (dec_true fact1368) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_true fact1380) (dec_true fact1381) (dec_true fact1382) (dec_true fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_true fact1389) (dec_false fact1390) (dec_true fact1391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow798 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1392, realises798⟩
-- 00001110000111100000101: sum(either-or, product(cantor-two-origins, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness799 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises799 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  Core.mk_realises 5273712 (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact1397) (dec_true fact1398) (dec_true fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_true fact1404) (dec_true fact1405) (dec_true fact1406) (dec_true fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_true fact1413) (dec_false fact1414) (dec_true fact1415)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow799 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1416, realises799⟩
-- 10001110000111100000101: product(either-or, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness800 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1417, fact1418, fact1419, fact1420, fact465, fact1422, fact1421, fact1423, fact1424, fact1425, fact1426, fact473, fact475, fact477, fact479, fact484, fact486, fact1427, fact1428, fact490, fact492, fact494, fact1429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises800 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  Core.mk_realises 5273713 (dec_true fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_true fact465) (dec_true fact1422) (dec_true fact1421) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_true fact473) (dec_true fact475) (dec_true fact477) (dec_true fact479) (dec_false fact484) (dec_false fact486) (dec_false fact1427) (dec_false fact1428) (dec_false fact490) (dec_true fact492) (dec_false fact494) (dec_true fact1429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow800 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact497, realises800⟩
-- 00001110100111100000101: sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness803 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact547, fact1431, fact1433, fact1435, fact1436, fact1439, fact1440, fact555, fact560, fact562, fact564, fact567, fact570, fact573, fact576, fact580, fact583, fact1442, fact1444, fact588, fact591, fact594, fact1446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises803 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  Core.mk_realises 5273968 (dec_false fact547) (dec_false fact1431) (dec_false fact1433) (dec_false fact1435) (dec_true fact1436) (dec_true fact1439) (dec_true fact1440) (dec_false fact555) (dec_true fact560) (dec_false fact562) (dec_false fact564) (dec_true fact567) (dec_true fact570) (dec_true fact573) (dec_true fact576) (dec_false fact580) (dec_false fact583) (dec_false fact1442) (dec_false fact1444) (dec_false fact588) (dec_true fact591) (dec_false fact594) (dec_true fact1446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow803 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact598, realises803⟩
-- 00001110111111100000101: sum(either-or, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness807 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises807 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  Core.mk_realises 5275504 (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_true fact1451) (dec_true fact1452) (dec_true fact1453) (dec_false fact1454) (dec_true fact1455) (dec_true fact1456) (dec_true fact1457) (dec_true fact1458) (dec_true fact1459) (dec_true fact1460) (dec_true fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_true fact1467) (dec_false fact1468) (dec_true fact1469)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow807 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1470, realises807⟩
-- 10001111111111100000101: product(either-or, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness809 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact624, fact1430, fact1432, fact1434, fact558, fact1438, fact1437, fact633, fact559, fact636, fact557, fact566, fact569, fact572, fact575, fact579, fact582, fact1441, fact1443, fact587, fact590, fact593, fact1445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises809 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  Core.mk_realises 5275633 (dec_true fact624) (dec_false fact1430) (dec_false fact1432) (dec_false fact1434) (dec_true fact558) (dec_true fact1438) (dec_true fact1437) (dec_true fact633) (dec_true fact559) (dec_true fact636) (dec_true fact557) (dec_true fact566) (dec_true fact569) (dec_true fact572) (dec_true fact575) (dec_false fact579) (dec_false fact582) (dec_false fact1441) (dec_false fact1443) (dec_false fact587) (dec_true fact590) (dec_false fact593) (dec_true fact1445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow809 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact597, realises809⟩
-- 00001110100111010000101: sum(either-or, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness845 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises845 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5290352 : Nat).testBit i.val) :=
  Core.mk_realises 5290352 (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_true fact1475) (dec_true fact1476) (dec_true fact1477) (dec_false fact1478) (dec_true fact1479) (dec_false fact1480) (dec_false fact1481) (dec_true fact1482) (dec_true fact1483) (dec_true fact1484) (dec_false fact1485) (dec_true fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact1491) (dec_false fact1492) (dec_true fact1493)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow845 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1494, realises845⟩
-- 00001110101111010000101: sum(either-or, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness848 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises848 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (5291376 : Nat).testBit i.val) :=
  Core.mk_realises 5291376 (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_true fact1499) (dec_true fact1500) (dec_true fact1501) (dec_false fact1502) (dec_true fact1503) (dec_false fact1504) (dec_true fact1505) (dec_true fact1506) (dec_true fact1507) (dec_true fact1508) (dec_false fact1509) (dec_true fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_true fact1515) (dec_false fact1516) (dec_true fact1517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow848 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291376 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, fact1518, realises848⟩
-- 00000000000111110000101: sum(either-or, product(closed-ray-omega-one, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness863 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises863 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  Core.mk_realises 5306368 (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_true fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1533) (dec_true fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_false fact1540) (dec_true fact1541)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow863 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1542, realises863⟩
-- 00001000000111110000101: closed-extension(sum(either-or, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness865 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1543, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises865 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  Core.mk_realises 5306384 (dec_false fact1543) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_true fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_true fact1555) (dec_true fact1556) (dec_true fact1557) (dec_true fact1558) (dec_true fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_false fact1565) (dec_true fact1566)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow865 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1567, realises865⟩
-- 10001000000111110000101: closed-extension(sum(either-or, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness866 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1568, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises866 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  Core.mk_realises 5306385 (dec_true fact1568) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_true fact1580) (dec_true fact1581) (dec_true fact1582) (dec_true fact1583) (dec_true fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_true fact1589) (dec_false fact1590) (dec_true fact1591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow866 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1592, realises866⟩
-- 00000000100111110000101: sum(either-or, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness869 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises869 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  Core.mk_realises 5306624 (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_true fact1601) (dec_false fact1602) (dec_false fact1603) (dec_true fact1604) (dec_true fact1605) (dec_true fact1606) (dec_true fact1607) (dec_true fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_true fact1613) (dec_false fact1614) (dec_true fact1615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow869 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1616, realises869⟩
-- 00001110100111110000101: sum(either-or, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness870 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises870 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  Core.mk_realises 5306736 (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621) (dec_true fact1622) (dec_true fact1623) (dec_false fact1624) (dec_true fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_true fact1629) (dec_true fact1630) (dec_true fact1631) (dec_true fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_true fact1637) (dec_false fact1638) (dec_true fact1639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow870 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1640, realises870⟩
-- 00000000011111110000101: sum(either-or, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness871 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises871 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  Core.mk_realises 5307904 (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652) (dec_true fact1653) (dec_true fact1654) (dec_true fact1655) (dec_true fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_true fact1661) (dec_false fact1662) (dec_true fact1663)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow871 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1664, realises871⟩
-- 10000001011111110000101: sum(either-or, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness872 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises872 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  Core.mk_realises 5308033 (dec_true fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_true fact1672) (dec_false fact1673) (dec_true fact1674) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677) (dec_true fact1678) (dec_true fact1679) (dec_true fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_true fact1685) (dec_false fact1686) (dec_true fact1687)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow872 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1688, realises872⟩
-- 00001110111111110000101: sum(either-or, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness874 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises874 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  Core.mk_realises 5308272 (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693) (dec_true fact1694) (dec_true fact1695) (dec_false fact1696) (dec_true fact1697) (dec_true fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702) (dec_true fact1703) (dec_true fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_true fact1709) (dec_false fact1710) (dec_true fact1711)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow874 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1712, realises874⟩
-- 10000001111111110000101: sum(either-or, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness875 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises875 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  Core.mk_realises 5308289 (dec_true fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_true fact1720) (dec_true fact1721) (dec_true fact1722) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725) (dec_true fact1726) (dec_true fact1727) (dec_true fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_true fact1733) (dec_false fact1734) (dec_true fact1735)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow875 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1736, realises875⟩
-- 10001111111111110000101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness876 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared02.fact259, Shared02.fact261, Shared02.fact241, Shared02.fact263, Shared02.fact229, Shared02.fact267, Shared02.fact253, fact632, Shared03.fact1132, Shared02.fact203, Shared02.fact213, Shared02.fact226, Shared02.fact217, Shared02.fact242, Shared02.fact221, Shared03.fact1118, Shared02.fact230, Shared02.fact274, Shared02.fact231, Shared02.fact228, Shared03.fact1126, Shared03.fact1136, Shared02.fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises876 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  Core.mk_realises 5308401 (dec_true Shared02.fact259) (dec_false Shared02.fact261) (dec_false Shared02.fact241) (dec_false Shared02.fact263) (dec_true Shared02.fact229) (dec_true Shared02.fact267) (dec_true Shared02.fact253) (dec_true fact632) (dec_true Shared03.fact1132) (dec_true Shared02.fact203) (dec_true Shared02.fact213) (dec_true Shared02.fact226) (dec_true Shared02.fact217) (dec_true Shared02.fact242) (dec_true Shared02.fact221) (dec_true Shared03.fact1118) (dec_false Shared02.fact230) (dec_false Shared02.fact274) (dec_false Shared02.fact231) (dec_false Shared02.fact228) (dec_true Shared03.fact1126) (dec_false Shared03.fact1136) (dec_true Shared02.fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow876 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, Shared03.fact1143, realises876⟩
-- 11111111111111111111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1116 : (TopologyByExample.TDSpace Bool) ∧ (T1Space Bool) ∧ (TopologyByExample.KCSpace Bool) ∧ (T2Space Bool) ∧ (TopologyByExample.DSpace Bool) ∧ (TopologyByExample.WellFilteredSpace Bool) ∧ (TopologyByExample.SoberSpace Bool) ∧ (AlexandrovDiscrete Bool) ∧ (TopologyByExample.ScottTopologySpace Bool) ∧ (TopologyByExample.BSpace Bool) ∧ (TopologyByExample.CSpace Bool) ∧ (TopologyByExample.CoreCompactSpace Bool) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (PrespectralSpace Bool) ∧ (TopologyByExample.CoherentSpace Bool) ∧ (TopologicalSpace.NoetherianSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (Finite Bool) ∧ (Countable Bool) ∧ (FirstCountableTopology Bool) ∧ (SecondCountableTopology Bool) ∧ (BaireSpace Bool) := ⟨Shared02.fact258, Shared03.fact8, Shared02.fact265, Shared03.fact7, fact1737, Shared02.fact266, Shared02.fact252, Shared02.fact201, Shared03.fact1131, Shared02.fact202, Shared02.fact212, Shared02.fact225, Shared03.fact20, Shared02.fact224, Shared02.fact220, fact1738, Shared02.fact219, Shared03.fact22, Shared03.fact19, fact1739, Shared03.fact35, Shared03.fact34, Shared02.fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1116 : Core.studyRow (Bool) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared02.fact258) (dec_true Shared03.fact8) (dec_true Shared02.fact265) (dec_true Shared03.fact7) (dec_true fact1737) (dec_true Shared02.fact266) (dec_true Shared02.fact252) (dec_true Shared02.fact201) (dec_true Shared03.fact1131) (dec_true Shared02.fact202) (dec_true Shared02.fact212) (dec_true Shared02.fact225) (dec_true Shared03.fact20) (dec_true Shared02.fact224) (dec_true Shared02.fact220) (dec_true fact1738) (dec_true Shared02.fact219) (dec_true Shared03.fact22) (dec_true Shared03.fact19) (dec_true fact1739) (dec_true Shared03.fact35) (dec_true Shared03.fact34) (dec_true Shared02.fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared03.fact38, realises1116⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
