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
private noncomputable abbrev sp55 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp56 := TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp57 := TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp58 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp59 := (OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))
private noncomputable abbrev sp60 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp61 := (TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp62 := (ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp63 := (TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp66 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev sp67 := (TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := OnePoint (TopologyByExample.ErdosSpace)
private theorem fact0 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
private theorem fact1 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4 : TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5 : TopologyByExample.TDSpace (sp40) :=
  propLogic78 _ _ _ fact4 Shared01.fact632 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(T1Space (sp40)) :=
  propLogic77 _ _ _ Shared01.fact634 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic77 _ _ _ Shared01.fact623 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(T2Space (sp40)) :=
  propLogic77 _ _ _ Shared01.fact636 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic77 _ _ _ Shared01.fact618 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic77 _ _ _ Shared01.fact637 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic77 _ _ _ Shared01.fact631 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact13 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
private theorem fact14 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact15 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact16 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic64 _ _ _ fact12 fact15 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact17 : ¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space) :=
  propLogic21 _ _ _ fact3 fact16 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact18 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic79 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space) :=
  propLogic10 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact20 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic79 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic10 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact22 : ¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact23 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic79 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic79 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact26 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic16 _ _ _ fact2 fact25 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact27 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic16 _ _ _ fact26 fact25 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact28 : TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact29 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic78 _ _ _ fact28 Shared01.fact616 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : CompactSpace (sp40) :=
  propLogic78 _ _ _ fact12 Shared01.fact610 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : LocallyCompactSpace (sp40) :=
  propLogic78 _ _ _ fact27 Shared01.fact624 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact33 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
private theorem fact35 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic109 _ _ _ _ fact33 fact2 fact34 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact36 : PrespectralSpace TopologyByExample.FortTwoToC.Space :=
  propLogic27 _ _ _ fact35 fact27 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact37 : PrespectralSpace (sp40) :=
  propLogic78 _ _ _ fact36 Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic77 _ _ _ Shared01.fact608 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic33 _ _ _ fact39 fact15 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic79 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic77 _ _ _ Shared01.fact638 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : ¬(Finite (sp40)) :=
  propLogic79 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact45 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact46 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic110 _ _ _ _ fact12 fact2 fact13 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
private theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic80 _ _ _ _ fact2 fact45 fact46 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact48 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact49 : ¬(Countable (sp40)) :=
  propLogic79 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic111 _ _ _ _ fact12 fact3 fact46 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact51 : ¬(FirstCountableTopology (sp40)) :=
  propLogic79 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(SecondCountableTopology (sp40)) :=
  propLogic79 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : ¬(BaireSpace (sp40)) :=
  propLogic77 _ _ _ Shared01.fact606 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact55 : T0Space (sp40) :=
  propLogic78 _ _ _ fact54 Shared01.fact633 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : TopologyByExample.TDSpace (sp48) :=
  propLogic17 _ _ _ Shared03.fact649 Shared03.fact560 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact57 : ¬(T1Space (sp48)) :=
  propLogic12 _ _ _ Shared03.fact537 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact58 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic12 _ _ _ Shared03.fact539 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact59 : ¬(T2Space (sp48)) :=
  propLogic12 _ _ _ Shared03.fact563 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact60 : TopologyByExample.DSpace (sp48) :=
  propLogic17 _ _ _ Shared03.fact635 Shared03.fact528 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact61 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic17 _ _ _ Shared03.fact653 Shared03.fact564 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact62 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic12 _ _ _ Shared03.fact559 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact63 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic12 _ _ _ Shared03.fact494 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic12 _ _ _ Shared03.fact555 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact65 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic12 _ _ _ Shared03.fact498 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact66 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic12 _ _ _ Shared03.fact510 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact67 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic12 _ _ _ Shared03.fact525 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact68 : ¬(CompactSpace (sp48)) :=
  propLogic20 _ _ _ Shared03.fact627 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact69 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic12 _ _ _ Shared03.fact540 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact70 : ¬(PrespectralSpace (sp48)) :=
  propLogic12 _ _ _ Shared03.fact517 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic17 _ _ _ Shared03.fact626 Shared03.fact514 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact72 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic12 _ _ _ Shared03.fact547 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic12 _ _ _ Shared03.fact565 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact74 : ¬(Finite (sp48)) :=
  propLogic12 _ _ _ Shared03.fact530 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact75 : ¬(Countable (sp48)) :=
  propLogic20 _ _ _ Shared03.fact633 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact76 : ¬(FirstCountableTopology (sp48)) :=
  propLogic12 _ _ _ Shared03.fact534 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact77 : ¬(SecondCountableTopology (sp48)) :=
  propLogic12 _ _ _ Shared03.fact557 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact78 : ¬(BaireSpace (sp48)) :=
  propLogic12 _ _ _ Shared03.fact509 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact79 : T0Space (sp48) :=
  propLogic17 _ _ _ Shared03.fact651 Shared03.fact562 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp57)))
private theorem fact80 : TopologyByExample.TDSpace (sp62) :=
  propLogic17 _ _ _ Shared03.fact649 Shared03.fact553 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact81 : T1Space (sp62) :=
  propLogic17 _ _ _ Shared03.fact652 Shared03.fact490 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact82 : TopologyByExample.KCSpace (sp62) :=
  propLogic17 _ _ _ Shared03.fact625 Shared03.fact512 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact83 : ¬(T2Space (sp62)) :=
  propLogic12 _ _ _ Shared00.fact307 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact84 : TopologyByExample.DSpace (sp62) :=
  propLogic17 _ _ _ Shared03.fact635 Shared03.fact527 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact85 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic17 _ _ _ Shared03.fact653 Shared03.fact523 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact86 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic12 _ _ _ Shared03.fact558 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact87 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic12 _ _ _ Shared03.fact493 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact88 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic12 _ _ _ Shared03.fact554 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact89 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic12 _ _ _ Shared03.fact497 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact90 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic12 _ _ _ Shared03.fact496 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact91 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic12 _ _ _ Shared03.fact524 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact92 : ¬(CompactSpace (sp62)) :=
  propLogic12 _ _ _ Shared03.fact504 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact93 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic12 _ _ _ Shared03.fact495 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact94 : ¬(PrespectralSpace (sp62)) :=
  propLogic12 _ _ _ Shared03.fact516 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact95 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic17 _ _ _ Shared03.fact626 Shared03.fact513 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact96 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic12 _ _ _ Shared03.fact546 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact97 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic12 _ _ _ Shared00.fact309 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact98 : ¬(Finite (sp62)) :=
  propLogic12 _ _ _ Shared03.fact529 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact99 : ¬(Countable (sp62)) :=
  propLogic20 _ _ _ Shared03.fact633 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact100 : ¬(FirstCountableTopology (sp62)) :=
  propLogic12 _ _ _ Shared03.fact533 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact101 : ¬(SecondCountableTopology (sp62)) :=
  propLogic12 _ _ _ Shared03.fact556 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact102 : ¬(BaireSpace (sp62)) :=
  propLogic12 _ _ _ Shared03.fact508 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact103 : T0Space (sp62) :=
  propLogic17 _ _ _ Shared03.fact651 Shared03.fact561 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp66)))
private theorem fact104 : TopologyByExample.TDSpace (sp63) :=
  propLogic17 _ _ _ Shared00.fact258 Shared00.fact467 («conditional_rule.sum-t-d» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact105 : T1Space (sp63) :=
  propLogic17 _ _ _ Shared00.fact233 Shared00.fact457 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact106 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic12 _ _ _ Shared00.fact463 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact107 : ¬(T2Space (sp63)) :=
  propLogic12 _ _ _ Shared00.fact470 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact108 : TopologyByExample.DSpace (sp63) :=
  propLogic17 _ _ _ Shared00.fact254 Shared00.fact458 («conditional_rule.sum-d-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact109 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic17 _ _ _ Shared00.fact261 Shared00.fact471 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact110 : TopologyByExample.SoberSpace (sp63) :=
  propLogic17 _ _ _ Shared00.fact251 Shared00.fact466 («conditional_rule.sum-sober» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact111 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic20 _ _ _ Shared00.fact236 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact112 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic20 _ _ _ Shared00.fact259 («conditional_rule.sum-scott» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact113 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic20 _ _ _ Shared00.fact239 («conditional_rule.sum-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact114 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic20 _ _ _ Shared00.fact248 («conditional_rule.sum-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact115 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic20 _ _ _ Shared00.fact252 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact116 : ¬(CompactSpace (sp63)) :=
  propLogic20 _ _ _ Shared00.fact250 («conditional_rule.sum-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact117 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic20 _ _ _ Shared00.fact247 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact118 : ¬(PrespectralSpace (sp63)) :=
  propLogic20 _ _ _ Shared00.fact238 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact119 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic17 _ _ _ Shared00.fact249 Shared00.fact447 («conditional_rule.sum-coherent» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact120 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic20 _ _ _ Shared00.fact257 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact121 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic20 _ _ _ Shared00.fact234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact122 : ¬(Finite (sp63)) :=
  propLogic20 _ _ _ Shared00.fact255 («conditional_rule.sum-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact123 : ¬(Countable (sp63)) :=
  propLogic20 _ _ _ Shared00.fact253 («conditional_rule.sum-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact124 : ¬(FirstCountableTopology (sp63)) :=
  propLogic12 _ _ _ Shared00.fact462 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact125 : ¬(SecondCountableTopology (sp63)) :=
  propLogic12 _ _ _ Shared00.fact465 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact126 : ¬(BaireSpace (sp63)) :=
  propLogic20 _ _ _ Shared00.fact242 («conditional_rule.sum-baire» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact127 : T0Space (sp63) :=
  propLogic17 _ _ _ Shared00.fact260 Shared00.fact469 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact128 : TopologyByExample.TDSpace (sp49) :=
  propLogic18 _ _ fact80 («conditional_rule.open-extension-t-d» (X := (sp62)))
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
private theorem condition131 : Nonempty (sp62) := by
  have h257 : Nonempty (ℝ × ℝ) := condition130
  let : Nonempty (ℝ × ℝ) := h257
  have h252 : Nonempty (sp62) := inferInstance
  exact h252
private theorem fact132 : ¬(T1Space (sp49)) :=
  have _h258 : Nonempty (sp62) := condition131
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact133 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h261 : Nonempty (sp62) := condition131
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact134 : ¬(T2Space (sp49)) :=
  have _h264 : Nonempty (sp62) := condition131
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact135 : TopologyByExample.DSpace (sp49) :=
  propLogic18 _ _ fact84 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact136 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic18 _ _ fact85 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact137 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic14 _ _ fact86 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact138 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic14 _ _ fact87 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact139 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic14 _ _ fact88 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact140 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic14 _ _ fact89 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact141 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic14 _ _ fact90 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact142 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic14 _ _ fact91 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact143 : CompactSpace (sp49) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact144 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic14 _ _ fact93 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact145 : ¬(PrespectralSpace (sp49)) :=
  propLogic14 _ _ fact94 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact146 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic18 _ _ fact95 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact147 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic14 _ _ fact96 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact148 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h293 : Nonempty (sp62) := condition131
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact149 : ¬(Finite (sp49)) :=
  propLogic14 _ _ fact98 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact150 : ¬(Countable (sp49)) :=
  propLogic14 _ _ fact99 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact151 : ¬(FirstCountableTopology (sp49)) :=
  propLogic14 _ _ fact100 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact152 : ¬(SecondCountableTopology (sp49)) :=
  propLogic14 _ _ fact101 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact153 : ¬(BaireSpace (sp49)) :=
  propLogic14 _ _ fact102 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact154 : T0Space (sp49) :=
  propLogic18 _ _ fact103 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact155 : T1Space (sp68) :=
  propLogic45 _ _ Shared00.fact233 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact156 : TopologyByExample.TDSpace (sp68) :=
  propLogic3 _ _ fact155 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp68)))
private theorem fact157 : TopologyByExample.TDSpace (sp59) :=
  propLogic17 _ _ _ Shared00.fact467 fact156 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact158 : T1Space (sp59) :=
  propLogic17 _ _ _ Shared00.fact457 fact155 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact159 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic20 _ _ _ Shared00.fact463 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact160 : ¬(T2Space (sp68)) :=
  propLogic47 _ _ _ Shared00.fact246 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact161 : ¬(T2Space (sp59)) :=
  propLogic12 _ _ _ fact160 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact162 : TopologyByExample.DSpace (sp68) :=
  propLogic3 _ _ fact155 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp68)))
private theorem fact163 : TopologyByExample.DSpace (sp59) :=
  propLogic17 _ _ _ Shared00.fact458 fact162 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact164 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic48 _ _ _ _ _ _ _ _ _ _ Shared00.fact232 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact165 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic17 _ _ _ Shared00.fact471 fact164 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact166 : TopologyByExample.SoberSpace (sp68) :=
  propLogic46 _ _ _ _ _ _ _ _ _ _ Shared00.fact232 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact167 : TopologyByExample.SoberSpace (sp59) :=
  propLogic17 _ _ _ Shared00.fact466 fact166 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact168 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact169 : TotallyDisconnectedSpace TopologyByExample.ErdosSpace :=
  propLogic3 _ _ fact168 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact170 : ¬(LocallyConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic94 _ _ _ fact169 Shared00.fact235 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
private theorem fact171 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact172 : ¬(LocallyPathConnectedSpace (sp68)) :=
  propLogic22 _ _ fact171 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact173 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp68)))
private theorem fact174 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic12 _ _ _ fact173 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact175 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic10 _ _ _ fact156 fact173 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp68)))
private theorem fact176 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic12 _ _ _ fact175 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact177 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ Shared00.fact247 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact178 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp68)))
private theorem fact179 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp68)))
private theorem fact180 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic12 _ _ _ fact179 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact181 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic12 _ _ _ fact178 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact182 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic9 _ _ _ fact166 fact177 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp68)))
private theorem fact183 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic12 _ _ _ fact182 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact184 : CompactSpace (sp68) :=
  propLogic15 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact185 : CompactSpace (sp59) :=
  propLogic17 _ _ _ Shared00.fact448 fact184 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact186 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic12 _ _ _ fact177 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact187 : ¬(PrespectralSpace (sp68)) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp68)))
private theorem fact188 : ¬(PrespectralSpace (sp59)) :=
  propLogic12 _ _ _ fact187 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact189 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic42 _ _ _ _ _ _ _ _ _ _ Shared00.fact232 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact190 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic17 _ _ _ Shared00.fact447 fact189 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact191 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic22 _ _ Shared00.fact257 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ErdosSpace)))
private theorem fact192 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic12 _ _ _ fact191 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic22 _ _ Shared00.fact234 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact194 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic12 _ _ _ fact193 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact195 : ¬(Finite (sp68)) :=
  propLogic50 _ _ Shared00.fact255 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact196 : ¬(Finite (sp59)) :=
  propLogic12 _ _ _ fact195 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact197 : ¬(Countable (sp68)) :=
  propLogic50 _ _ Shared00.fact253 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact198 : ¬(Countable (sp59)) :=
  propLogic12 _ _ _ fact197 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact199 : TopologyByExample.KCSpace (sp68) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ Shared00.fact232 Shared00.fact256 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact200 : TopologyByExample.UniqueSequentialLimitsSpace (sp68) :=
  propLogic4 _ _ fact199 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp68)))
private theorem fact201 : ¬(FirstCountableTopology (sp68)) :=
  propLogic21 _ _ _ fact200 fact160 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp68)))
private theorem fact202 : ¬(FirstCountableTopology (sp59)) :=
  propLogic12 _ _ _ fact201 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact203 : ¬(SecondCountableTopology (sp68)) :=
  propLogic1 _ _ fact201 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp68)))
private theorem fact204 : ¬(SecondCountableTopology (sp59)) :=
  propLogic12 _ _ _ fact203 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact205 : ¬(BaireSpace (sp68)) :=
  propLogic113 _ _ _ _ _ _ _ _ _ _ Shared00.fact242 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact206 : ¬(BaireSpace (sp59)) :=
  propLogic12 _ _ _ fact205 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact207 : T0Space (sp68) :=
  propLogic45 _ _ Shared00.fact260 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact208 : T0Space (sp59) :=
  propLogic17 _ _ _ Shared00.fact469 fact207 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp68)))
private theorem fact209 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic77 _ _ _ Shared01.fact802 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact210 : ¬(T1Space (sp26)) :=
  propLogic79 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact211 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic79 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact212 : ¬(T2Space (sp26)) :=
  propLogic79 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact213 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic77 _ _ _ Shared01.fact791 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact214 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic77 _ _ _ Shared01.fact807 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact215 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic77 _ _ _ Shared01.fact801 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact216 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic77 _ _ _ Shared01.fact779 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact217 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic77 _ _ _ Shared01.fact799 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact218 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic77 _ _ _ Shared01.fact782 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact219 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic77 _ _ _ Shared01.fact784 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact220 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic78 _ _ _ Shared00.fact182 Shared01.fact789 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact221 : CompactSpace (sp26) :=
  propLogic78 _ _ _ Shared00.fact173 Shared01.fact787 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact222 : LocallyCompactSpace (sp26) :=
  propLogic78 _ _ _ Shared00.fact198 Shared01.fact797 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact223 : PrespectralSpace (sp26) :=
  propLogic78 _ _ _ Shared00.fact177 Shared01.fact788 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact224 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic78 _ _ _ Shared01.fact474 Shared01.fact786 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact225 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact226 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic79 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact227 : ¬(Finite (sp26)) :=
  propLogic79 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact228 : ¬(Countable (sp26)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact229 : ¬(FirstCountableTopology (sp26)) :=
  propLogic77 _ _ _ Shared01.fact794 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact230 : ¬(SecondCountableTopology (sp26)) :=
  propLogic79 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact231 : ¬(BaireSpace (sp26)) :=
  propLogic77 _ _ _ Shared01.fact783 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact232 : T0Space (sp26) :=
  propLogic78 _ _ _ Shared01.fact528 Shared01.fact803 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact233 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic77 _ _ _ Shared01.fact756 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact234 : ¬(T1Space (sp38)) :=
  propLogic79 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact235 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic79 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact236 : ¬(T2Space (sp38)) :=
  propLogic79 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact237 : TopologyByExample.DSpace (sp38) :=
  propLogic78 _ _ _ Shared00.fact185 Shared01.fact745 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact238 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic77 _ _ _ Shared01.fact761 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact239 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic77 _ _ _ Shared01.fact754 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact240 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic77 _ _ _ Shared01.fact725 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact241 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic77 _ _ _ Shared01.fact751 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact242 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic77 _ _ _ Shared01.fact726 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact243 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic77 _ _ _ Shared01.fact728 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact244 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic78 _ _ _ Shared00.fact182 Shared01.fact738 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact245 : CompactSpace (sp38) :=
  propLogic78 _ _ _ Shared00.fact173 Shared01.fact733 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact246 : LocallyCompactSpace (sp38) :=
  propLogic78 _ _ _ Shared00.fact198 Shared01.fact750 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact247 : PrespectralSpace (sp38) :=
  propLogic78 _ _ _ Shared00.fact177 Shared01.fact735 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact248 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic78 _ _ _ Shared01.fact474 Shared01.fact731 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact249 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact250 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic79 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact251 : ¬(Finite (sp38)) :=
  propLogic79 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact252 : ¬(Countable (sp38)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact253 : ¬(FirstCountableTopology (sp38)) :=
  propLogic77 _ _ _ Shared01.fact748 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact254 : ¬(SecondCountableTopology (sp38)) :=
  propLogic79 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact255 : ¬(BaireSpace (sp38)) :=
  propLogic77 _ _ _ Shared01.fact727 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact256 : T0Space (sp38) :=
  propLogic78 _ _ _ Shared01.fact528 Shared01.fact757 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact257 : TopologyByExample.TDSpace (sp42) :=
  propLogic17 _ _ _ Shared00.fact215 Shared03.fact483 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact258 : ¬(T1Space (sp42)) :=
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact259 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic12 _ _ _ Shared02.fact561 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact260 : ¬(T2Space (sp42)) :=
  propLogic12 _ _ _ Shared02.fact570 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact261 : TopologyByExample.DSpace (sp42) :=
  propLogic17 _ _ _ Shared00.fact185 Shared03.fact473 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact262 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic12 _ _ _ Shared03.fact243 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact263 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic12 _ _ _ Shared03.fact244 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact264 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic12 _ _ _ Shared03.fact462 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact265 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic12 _ _ _ Shared03.fact233 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact266 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic12 _ _ _ Shared03.fact156 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact267 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic12 _ _ _ Shared03.fact155 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact268 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic17 _ _ _ Shared00.fact182 Shared03.fact193 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact269 : CompactSpace (sp42) :=
  propLogic17 _ _ _ Shared00.fact173 Shared02.fact127 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact270 : LocallyCompactSpace (sp42) :=
  propLogic17 _ _ _ Shared00.fact198 Shared03.fact192 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact271 : PrespectralSpace (sp42) :=
  propLogic17 _ _ _ Shared00.fact177 Shared03.fact191 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact272 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic17 _ _ _ Shared01.fact474 Shared03.fact468 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact273 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact274 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic12 _ _ _ Shared02.fact574 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact275 : ¬(Finite (sp42)) :=
  propLogic12 _ _ _ Shared03.fact475 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact276 : ¬(Countable (sp42)) :=
  propLogic20 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact277 : ¬(FirstCountableTopology (sp42)) :=
  propLogic12 _ _ _ Shared03.fact217 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact278 : ¬(SecondCountableTopology (sp42)) :=
  propLogic12 _ _ _ Shared03.fact238 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact279 : ¬(BaireSpace (sp42)) :=
  propLogic12 _ _ _ Shared03.fact465 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact280 : T0Space (sp42) :=
  propLogic17 _ _ _ Shared01.fact528 Shared03.fact254 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact281 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact282 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact283 : TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact282 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact284 : TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact285 : TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact282 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact286 : TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact287 : TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact288 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
private theorem fact289 : ¬(DiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact288 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact290 : ¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic21 _ _ _ fact282 fact289 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact291 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic10 _ _ _ fact283 fact290 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact292 : ¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic10 _ _ _ fact283 fact290 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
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
  propLogic94 _ _ _ fact286 fact296 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact298 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic9 _ _ _ fact287 fact297 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact299 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic21 _ _ _ fact281 fact288 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact300 : ¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic0 _ _ fact297 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact301 : TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic3 _ _ fact284 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact302 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact299 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact303 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact304 : ¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact288 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact305 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
private theorem fact306 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic1 _ _ fact305 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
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
  propLogic3 _ _ fact282 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact313 : TopologyByExample.TDSpace (sp55) :=
  propLogic76 _ _ _ Shared01.fact583 Shared03.fact553 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact314 : ¬(T1Space (sp55)) :=
  propLogic11 _ _ _ Shared03.fact984 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact315 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic11 _ _ _ Shared03.fact965 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact316 : ¬(T2Space (sp55)) :=
  propLogic26 _ _ _ Shared00.fact307 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact317 : TopologyByExample.DSpace (sp55) :=
  propLogic76 _ _ _ Shared03.fact957 Shared03.fact527 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact318 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic76 _ _ _ Shared01.fact586 Shared03.fact523 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact319 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic26 _ _ _ Shared03.fact558 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact320 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic26 _ _ _ Shared03.fact493 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact321 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic26 _ _ _ Shared03.fact554 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact322 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic26 _ _ _ Shared03.fact497 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact323 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic26 _ _ _ Shared03.fact496 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact324 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic26 _ _ _ Shared03.fact524 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact325 : ¬(CompactSpace (sp55)) :=
  propLogic26 _ _ _ Shared03.fact504 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact326 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic26 _ _ _ Shared03.fact495 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact327 : ¬(PrespectralSpace (sp55)) :=
  propLogic26 _ _ _ Shared03.fact516 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact328 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic11 _ _ _ Shared03.fact943 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact329 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic26 _ _ _ Shared03.fact546 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact330 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic26 _ _ _ Shared00.fact309 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact331 : ¬(Finite (sp55)) :=
  propLogic26 _ _ _ Shared03.fact529 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact332 : Countable (sp55) :=
  propLogic76 _ _ _ Shared03.fact980 Shared03.fact500 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact333 : ¬(FirstCountableTopology (sp55)) :=
  propLogic26 _ _ _ Shared03.fact533 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact334 : ¬(SecondCountableTopology (sp55)) :=
  propLogic26 _ _ _ Shared03.fact556 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact335 : ¬(BaireSpace (sp55)) :=
  propLogic26 _ _ _ Shared03.fact508 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact336 : T0Space (sp55) :=
  propLogic76 _ _ _ Shared03.fact977 Shared03.fact561 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp66)))
private theorem fact337 : TopologyByExample.TDSpace (sp35) :=
  propLogic18 _ _ fact313 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition338 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h661 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition339 : Nonempty (sp55) := by
  have h662 : Nonempty TopologyByExample.PosetTwoZeros := condition338
  let : Nonempty TopologyByExample.PosetTwoZeros := h662
  have h660 : Nonempty (sp55) := inferInstance
  exact h660
private theorem fact340 : ¬(T1Space (sp35)) :=
  have _h663 : Nonempty (sp55) := condition339
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact341 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h666 : Nonempty (sp55) := condition339
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact342 : ¬(T2Space (sp35)) :=
  have _h669 : Nonempty (sp55) := condition339
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact343 : TopologyByExample.DSpace (sp35) :=
  propLogic18 _ _ fact317 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact344 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic18 _ _ fact318 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact345 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic14 _ _ fact319 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact346 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic14 _ _ fact320 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact347 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic14 _ _ fact321 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact348 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic14 _ _ fact322 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact349 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic14 _ _ fact323 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact350 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic14 _ _ fact324 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact351 : CompactSpace (sp35) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact352 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic14 _ _ fact326 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact353 : ¬(PrespectralSpace (sp35)) :=
  propLogic14 _ _ fact327 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact354 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic14 _ _ fact328 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact355 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic14 _ _ fact329 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact356 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h698 : Nonempty (sp55) := condition339
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact357 : ¬(Finite (sp35)) :=
  propLogic14 _ _ fact331 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact358 : Countable (sp35) :=
  propLogic18 _ _ fact332 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact359 : ¬(FirstCountableTopology (sp35)) :=
  propLogic14 _ _ fact333 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact360 : ¬(SecondCountableTopology (sp35)) :=
  propLogic14 _ _ fact334 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact361 : ¬(BaireSpace (sp35)) :=
  propLogic14 _ _ fact335 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact362 : T0Space (sp35) :=
  propLogic18 _ _ fact336 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact363 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic11 _ _ _ Shared03.fact151 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact364 : ¬(T1Space (sp52)) :=
  propLogic11 _ _ _ Shared03.fact400 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact365 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic11 _ _ _ Shared03.fact398 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact366 : ¬(T2Space (sp52)) :=
  propLogic26 _ _ _ Shared00.fact307 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact367 : TopologyByExample.DSpace (sp52) :=
  propLogic76 _ _ _ Shared03.fact390 Shared03.fact527 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact368 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic76 _ _ _ Shared03.fact392 Shared03.fact523 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact369 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact558 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact370 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic26 _ _ _ Shared03.fact493 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact371 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact554 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact372 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact497 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact373 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact496 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact374 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact524 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact375 : ¬(CompactSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact504 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact376 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact495 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact377 : ¬(PrespectralSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact516 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact378 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic76 _ _ _ Shared03.fact169 Shared03.fact513 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact379 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact546 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic26 _ _ _ Shared00.fact309 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact381 : ¬(Finite (sp52)) :=
  propLogic26 _ _ _ Shared03.fact529 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact382 : Countable (sp52) :=
  propLogic76 _ _ _ Shared03.fact201 Shared03.fact500 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact383 : ¬(FirstCountableTopology (sp52)) :=
  propLogic26 _ _ _ Shared03.fact533 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact384 : ¬(SecondCountableTopology (sp52)) :=
  propLogic26 _ _ _ Shared03.fact556 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact385 : ¬(BaireSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact508 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact386 : T0Space (sp52) :=
  propLogic76 _ _ _ Shared03.fact150 Shared03.fact561 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact387 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic14 _ _ fact363 («conditional_rule.open-extension-t-d» (X := (sp52)))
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
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact391 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h769 : Nonempty (sp52) := condition389
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact392 : ¬(T2Space (sp32)) :=
  have _h772 : Nonempty (sp52) := condition389
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact393 : TopologyByExample.DSpace (sp32) :=
  propLogic18 _ _ fact367 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact394 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic18 _ _ fact368 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact395 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic14 _ _ fact369 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact396 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic14 _ _ fact370 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact397 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic14 _ _ fact371 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact398 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic14 _ _ fact372 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact399 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic14 _ _ fact373 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact400 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic14 _ _ fact374 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact401 : CompactSpace (sp32) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact402 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic14 _ _ fact376 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact403 : ¬(PrespectralSpace (sp32)) :=
  propLogic14 _ _ fact377 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact404 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic18 _ _ fact378 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact405 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic14 _ _ fact379 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact406 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h801 : Nonempty (sp52) := condition389
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact407 : ¬(Finite (sp32)) :=
  propLogic14 _ _ fact381 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact408 : Countable (sp32) :=
  propLogic18 _ _ fact382 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact409 : ¬(FirstCountableTopology (sp32)) :=
  propLogic14 _ _ fact383 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact410 : ¬(SecondCountableTopology (sp32)) :=
  propLogic14 _ _ fact384 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact411 : ¬(BaireSpace (sp32)) :=
  propLogic14 _ _ fact385 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact412 : T0Space (sp32) :=
  propLogic18 _ _ fact386 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact413 : TopologyByExample.TDSpace (sp31) :=
  propLogic17 _ _ _ Shared00.fact215 Shared03.fact1047 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(T1Space (sp31)) :=
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic20 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact416 : ¬(T2Space (sp31)) :=
  propLogic20 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact417 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic12 _ _ _ Shared03.fact1033 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact418 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic12 _ _ _ Shared03.fact1054 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact419 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic12 _ _ _ Shared03.fact1046 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact420 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic12 _ _ _ Shared03.fact1013 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact421 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic12 _ _ _ Shared03.fact1044 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact422 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic12 _ _ _ Shared03.fact1014 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact423 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic12 _ _ _ Shared03.fact1019 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact424 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic17 _ _ _ Shared00.fact182 Shared03.fact1027 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact425 : CompactSpace (sp31) :=
  propLogic17 _ _ _ Shared00.fact173 Shared03.fact1023 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact426 : LocallyCompactSpace (sp31) :=
  propLogic17 _ _ _ Shared00.fact198 Shared03.fact1040 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact427 : ¬(PrespectralSpace (sp31)) :=
  propLogic12 _ _ _ Shared03.fact1024 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact428 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic12 _ _ _ Shared03.fact1021 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic20 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact431 : ¬(Finite (sp31)) :=
  propLogic20 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact432 : ¬(Countable (sp31)) :=
  propLogic20 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact433 : FirstCountableTopology (sp31) :=
  propLogic17 _ _ _ Shared01.fact491 Shared03.fact1037 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact434 : ¬(SecondCountableTopology (sp31)) :=
  propLogic20 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact435 : ¬(BaireSpace (sp31)) :=
  propLogic12 _ _ _ Shared03.fact1015 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact436 : T0Space (sp31) :=
  propLogic17 _ _ _ Shared01.fact528 Shared03.fact1049 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact437 : TopologyByExample.TDSpace (sp23) :=
  propLogic78 _ _ _ Shared00.fact215 Shared01.fact632 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact438 : ¬(T1Space (sp23)) :=
  propLogic79 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact439 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic79 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact440 : ¬(T2Space (sp23)) :=
  propLogic79 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact441 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic77 _ _ _ Shared01.fact618 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact442 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic77 _ _ _ Shared01.fact637 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact443 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic77 _ _ _ Shared01.fact631 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact444 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic77 _ _ _ Shared01.fact603 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact445 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic77 _ _ _ Shared01.fact626 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact446 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic77 _ _ _ Shared01.fact604 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact447 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic77 _ _ _ Shared01.fact607 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact448 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic78 _ _ _ Shared00.fact182 Shared01.fact616 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact449 : CompactSpace (sp23) :=
  propLogic78 _ _ _ Shared00.fact173 Shared01.fact610 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : LocallyCompactSpace (sp23) :=
  propLogic78 _ _ _ Shared00.fact198 Shared01.fact624 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact451 : PrespectralSpace (sp23) :=
  propLogic78 _ _ _ Shared00.fact177 Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact452 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic77 _ _ _ Shared01.fact608 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact453 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact454 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic79 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact455 : ¬(Finite (sp23)) :=
  propLogic79 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact456 : ¬(Countable (sp23)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact457 : FirstCountableTopology (sp23) :=
  propLogic78 _ _ _ Shared01.fact491 Shared01.fact621 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact458 : ¬(SecondCountableTopology (sp23)) :=
  propLogic79 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact459 : ¬(BaireSpace (sp23)) :=
  propLogic77 _ _ _ Shared01.fact606 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : T0Space (sp23) :=
  propLogic78 _ _ _ Shared01.fact528 Shared01.fact633 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact461 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact820 («conditional_rule.sum-t-d» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact462 : ¬(T1Space (sp6)) :=
  propLogic12 _ _ _ Shared03.fact823 («conditional_rule.sum-t1» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact463 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact813 («conditional_rule.sum-kc-space» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact464 : ¬(T2Space (sp6)) :=
  propLogic12 _ _ _ Shared03.fact825 («conditional_rule.sum-t2» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact465 : TopologyByExample.DSpace (sp46) :=
  propLogic27 _ _ _ Shared00.fact185 Shared03.fact678 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact466 : TopologyByExample.DSpace (sp6) :=
  propLogic17 _ _ _ fact465 Shared03.fact804 («conditional_rule.sum-d-space» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact467 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact826 («conditional_rule.sum-well-filtered» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact468 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact819 («conditional_rule.sum-sober» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact469 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic12 _ _ _ Shared03.fact779 («conditional_rule.sum-alexandrov» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact470 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact817 («conditional_rule.sum-scott» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact471 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact786 («conditional_rule.sum-b-space» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact472 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact792 («conditional_rule.sum-c-space» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic27 _ _ _ Shared00.fact182 Shared03.fact676 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact474 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic17 _ _ _ fact473 Shared03.fact802 («conditional_rule.sum-core-compact» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact475 : CompactSpace (sp46) :=
  propLogic27 _ _ _ Shared00.fact173 Shared03.fact673 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact476 : CompactSpace (sp6) :=
  propLogic17 _ _ _ fact475 Shared03.fact797 («conditional_rule.sum-compact» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact477 : LocallyCompactSpace (sp46) :=
  propLogic27 _ _ _ Shared00.fact198 Shared03.fact665 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact478 : LocallyCompactSpace (sp6) :=
  propLogic17 _ _ _ fact477 Shared03.fact814 («conditional_rule.sum-locally-compact» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact479 : PrespectralSpace (sp46) :=
  propLogic27 _ _ _ Shared00.fact177 Shared03.fact664 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact480 : PrespectralSpace (sp6) :=
  propLogic17 _ _ _ fact479 Shared03.fact799 («conditional_rule.sum-compact-open-basis» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition481 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h954 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h954
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition482 : Nonempty (sp64) := by
  have h955 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition481
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h955
  have h953 : Nonempty (sp64) := inferInstance
  exact h953
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition483 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h957 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h957
private theorem fact484 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  have _h956 : Nonempty (sp64) := condition482
  have _h958 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic66 _ _ _ _ _ Shared03.fact671 («conditional_rule.product-coherent-transfers» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact485 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic20 _ _ _ fact484 («conditional_rule.sum-coherent» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact486 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  have _h963 : Nonempty (sp64) := condition482
  have _h964 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared02.fact65 («conditional_rule.product-noetherian» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact487 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic20 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact488 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact829 («conditional_rule.sum-zero-dimensional» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact489 : ¬(Finite (sp6)) :=
  propLogic12 _ _ _ Shared03.fact808 («conditional_rule.sum-finite» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact490 : ¬(Countable (sp46)) :=
  have _h973 : Nonempty (sp64) := condition482
  have _h974 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared02.fact59 («conditional_rule.product-countable» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact491 : ¬(Countable (sp6)) :=
  propLogic20 _ _ _ fact490 («conditional_rule.sum-countable» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact492 : FirstCountableTopology (sp46) :=
  propLogic27 _ _ _ Shared01.fact491 Shared03.fact681 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact493 : FirstCountableTopology (sp6) :=
  propLogic17 _ _ _ fact492 Shared03.fact811 («conditional_rule.sum-first-countable» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact494 : ¬(SecondCountableTopology (sp46)) :=
  have _h983 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic22 _ _ Shared01.fact515 («conditional_rule.product-second-countable-first-factor» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact495 : ¬(SecondCountableTopology (sp6)) :=
  propLogic20 _ _ _ fact494 («conditional_rule.sum-second-countable» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact496 : ¬(BaireSpace (sp6)) :=
  propLogic12 _ _ _ Shared03.fact791 («conditional_rule.sum-baire» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact497 : T0Space (sp46) :=
  propLogic27 _ _ _ Shared01.fact528 Shared03.fact688 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact498 : T0Space (sp6) :=
  propLogic17 _ _ _ fact497 Shared03.fact822 («conditional_rule.sum-t0» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact499 : TopologyByExample.TDSpace (sp33) :=
  propLogic78 _ _ _ Shared00.fact215 Shared01.fact464 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact500 : ¬(T1Space (sp33)) :=
  propLogic79 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact501 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic79 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact502 : ¬(T2Space (sp33)) :=
  propLogic79 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact503 : TopologyByExample.DSpace (sp33) :=
  propLogic78 _ _ _ Shared00.fact185 Shared01.fact442 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact504 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic77 _ _ _ Shared01.fact471 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact505 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic77 _ _ _ Shared01.fact461 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact506 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic77 _ _ _ Shared01.fact425 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact507 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic77 _ _ _ Shared01.fact457 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact508 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic77 _ _ _ Shared01.fact429 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact509 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic77 _ _ _ Shared01.fact433 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact510 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic78 _ _ _ Shared00.fact182 Shared00.fact640 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact511 : CompactSpace (sp33) :=
  propLogic78 _ _ _ Shared00.fact173 Shared00.fact631 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact512 : LocallyCompactSpace (sp33) :=
  propLogic78 _ _ _ Shared00.fact198 Shared00.fact655 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact513 : PrespectralSpace (sp33) :=
  propLogic78 _ _ _ Shared00.fact177 Shared00.fact635 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact514 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic77 _ _ _ Shared01.fact436 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact515 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact516 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic79 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact517 : ¬(Finite (sp33)) :=
  propLogic79 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact518 : ¬(Countable (sp33)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact519 : FirstCountableTopology (sp33) :=
  propLogic78 _ _ _ Shared01.fact491 Shared01.fact449 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact520 : ¬(SecondCountableTopology (sp33)) :=
  propLogic79 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact521 : ¬(BaireSpace (sp33)) :=
  propLogic77 _ _ _ Shared01.fact431 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact522 : T0Space (sp33) :=
  propLogic78 _ _ _ Shared01.fact528 Shared01.fact467 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact523 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic79 _ _ _ Shared03.fact745 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact524 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic12 _ _ _ fact523 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact525 : ¬(T1Space (sp2)) :=
  propLogic20 _ _ _ Shared03.fact1050 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact526 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic20 _ _ _ Shared03.fact1038 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact527 : ¬(T2Space (sp2)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact528 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic20 _ _ _ Shared03.fact209 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact529 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic20 _ _ _ Shared03.fact429 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact530 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic20 _ _ _ Shared03.fact430 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact531 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic79 _ _ _ Shared03.fact746 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact532 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic12 _ _ _ fact531 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact533 : TopologyByExample.CSpace (sp43) :=
  propLogic27 _ _ _ Shared00.fact169 Shared03.fact441 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact534 : TopologyByExample.DSpace (sp43) :=
  propLogic27 _ _ _ Shared00.fact185 Shared03.fact448 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact535 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic32 _ _ _ fact533 fact534 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp43)))
private theorem fact536 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic78 _ _ _ Shared03.fact582 fact535 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact537 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic17 _ _ _ Shared03.fact1165 fact536 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact538 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic79 _ _ _ Shared03.fact750 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact539 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic12 _ _ _ fact538 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact540 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic79 _ _ _ Shared03.fact749 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact541 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic12 _ _ _ fact540 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact542 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic27 _ _ _ Shared00.fact182 Shared03.fact446 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact543 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic78 _ _ _ Shared03.fact764 fact542 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact544 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic17 _ _ _ Shared03.fact196 fact543 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact545 : CompactSpace (sp43) :=
  propLogic27 _ _ _ Shared00.fact173 Shared03.fact443 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact546 : CompactSpace (sp12) :=
  propLogic78 _ _ _ Shared03.fact761 fact545 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact547 : CompactSpace (sp2) :=
  propLogic17 _ _ _ Shared03.fact412 fact546 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact548 : LocallyCompactSpace (sp43) :=
  propLogic27 _ _ _ Shared00.fact198 Shared03.fact445 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact549 : LocallyCompactSpace (sp12) :=
  propLogic78 _ _ _ Shared03.fact754 fact548 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact550 : LocallyCompactSpace (sp2) :=
  propLogic17 _ _ _ Shared03.fact195 fact549 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact551 : PrespectralSpace (sp43) :=
  propLogic27 _ _ _ Shared00.fact177 Shared03.fact444 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact552 : PrespectralSpace (sp12) :=
  propLogic78 _ _ _ Shared03.fact753 fact551 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact553 : PrespectralSpace (sp2) :=
  propLogic17 _ _ _ Shared03.fact414 fact552 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition554 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1106 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1106
private theorem fact555 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have _h1105 : Nonempty (sp64) := condition482
  have _h1107 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic66 _ _ _ _ _ Shared03.fact442 («conditional_rule.product-coherent-transfers» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact556 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic77 _ _ _ fact555 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact557 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic12 _ _ _ fact556 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact558 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h1114 : Nonempty (sp64) := condition482
  have _h1115 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.product-noetherian» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact559 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic77 _ _ _ fact558 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact560 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic12 _ _ _ fact559 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact561 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic20 _ _ _ Shared03.fact1056 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact562 : ¬(Finite (sp2)) :=
  propLogic20 _ _ _ Shared03.fact419 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact563 : ¬(Countable (sp43)) :=
  have _h1126 : Nonempty (sp64) := condition482
  have _h1127 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic20 _ _ _ Shared00.fact184 («conditional_rule.product-countable» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact564 : ¬(Countable (sp12)) :=
  propLogic77 _ _ _ fact563 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact565 : ¬(Countable (sp2)) :=
  propLogic12 _ _ _ fact564 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact566 : FirstCountableTopology (sp43) :=
  propLogic27 _ _ _ Shared01.fact491 Shared03.fact450 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact567 : FirstCountableTopology (sp12) :=
  propLogic78 _ _ _ Shared03.fact578 fact566 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact568 : FirstCountableTopology (sp2) :=
  propLogic17 _ _ _ Shared03.fact421 fact567 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact569 : ¬(SecondCountableTopology (sp43)) :=
  have _h1140 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic22 _ _ Shared01.fact515 («conditional_rule.product-second-countable-first-factor» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact570 : ¬(SecondCountableTopology (sp12)) :=
  propLogic77 _ _ _ fact569 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact571 : ¬(SecondCountableTopology (sp2)) :=
  propLogic12 _ _ _ fact570 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact572 : ¬(BaireSpace (sp2)) :=
  propLogic20 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact573 : T0Space (sp43) :=
  propLogic27 _ _ _ Shared01.fact528 Shared03.fact455 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact574 : T0Space (sp12) :=
  propLogic78 _ _ _ Shared03.fact592 fact573 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact575 : T0Space (sp2) :=
  propLogic17 _ _ _ Shared03.fact255 fact574 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp12)))
private theorem fact576 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic77 _ _ _ Shared02.fact1041 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact577 : ¬(T1Space (sp5)) :=
  propLogic79 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact578 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic79 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact579 : ¬(T2Space (sp5)) :=
  propLogic79 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact580 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic77 _ _ _ Shared02.fact1027 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact581 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic77 _ _ _ Shared02.fact1047 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact582 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic77 _ _ _ Shared02.fact1040 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact583 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic77 _ _ _ Shared02.fact1014 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact584 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic78 _ _ _ Shared01.fact505 Shared02.fact1035 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact585 : TopologyByExample.BSpace (sp5) :=
  propLogic78 _ _ _ Shared00.fact159 Shared02.fact1016 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact586 : TopologyByExample.CSpace (sp5) :=
  propLogic78 _ _ _ Shared00.fact169 Shared02.fact1020 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact587 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic78 _ _ _ Shared00.fact182 Shared02.fact1025 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact588 : CompactSpace (sp5) :=
  propLogic78 _ _ _ Shared00.fact173 Shared02.fact1022 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact589 : LocallyCompactSpace (sp5) :=
  propLogic78 _ _ _ Shared00.fact198 Shared02.fact1033 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact590 : PrespectralSpace (sp5) :=
  propLogic78 _ _ _ Shared00.fact177 Shared02.fact1024 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact591 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic77 _ _ _ Shared02.fact1021 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact592 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact593 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic79 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact594 : ¬(Finite (sp5)) :=
  propLogic79 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact595 : ¬(Countable (sp5)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact596 : FirstCountableTopology (sp5) :=
  propLogic78 _ _ _ Shared01.fact491 Shared02.fact1029 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact597 : ¬(SecondCountableTopology (sp5)) :=
  propLogic79 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact598 : ¬(BaireSpace (sp5)) :=
  propLogic77 _ _ _ Shared02.fact1018 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact599 : T0Space (sp5) :=
  propLogic78 _ _ _ Shared01.fact528 Shared02.fact1042 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact600 : TopologyByExample.TDSpace (sp43) :=
  propLogic27 _ _ _ Shared00.fact215 Shared03.fact456 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact601 : TopologyByExample.TDSpace (sp18) :=
  propLogic17 _ _ _ Shared03.fact432 fact600 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact602 : ¬(T1Space (sp18)) :=
  propLogic20 _ _ _ Shared03.fact1050 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact603 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact1038 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact604 : ¬(T2Space (sp18)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact605 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact209 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact606 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact429 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact607 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact430 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact608 : AlexandrovDiscrete (sp64) :=
  propLogic28 _ _ _ Shared02.fact266 Shared03.fact298 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact609 : AlexandrovDiscrete (sp43) :=
  propLogic27 _ _ _ fact608 Shared03.fact439 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact610 : AlexandrovDiscrete (sp18) :=
  propLogic17 _ _ _ Shared03.fact194 fact609 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact611 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic17 _ _ _ Shared03.fact1165 fact535 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact612 : TopologyByExample.BSpace (sp43) :=
  propLogic27 _ _ _ Shared00.fact159 Shared03.fact440 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact613 : TopologyByExample.BSpace (sp18) :=
  propLogic17 _ _ _ Shared03.fact405 fact612 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact614 : TopologyByExample.CSpace (sp18) :=
  propLogic17 _ _ _ Shared03.fact408 fact533 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact615 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic17 _ _ _ Shared03.fact196 fact542 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact616 : CompactSpace (sp18) :=
  propLogic17 _ _ _ Shared03.fact412 fact545 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact617 : LocallyCompactSpace (sp18) :=
  propLogic17 _ _ _ Shared03.fact195 fact548 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact618 : PrespectralSpace (sp18) :=
  propLogic17 _ _ _ Shared03.fact414 fact551 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact619 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic12 _ _ _ fact555 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact620 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic12 _ _ _ fact558 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact621 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact1056 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact622 : ¬(Finite (sp18)) :=
  propLogic20 _ _ _ Shared03.fact419 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact623 : ¬(Countable (sp18)) :=
  propLogic12 _ _ _ fact563 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact624 : FirstCountableTopology (sp18) :=
  propLogic17 _ _ _ Shared03.fact421 fact566 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact625 : ¬(SecondCountableTopology (sp18)) :=
  propLogic12 _ _ _ fact569 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact626 : ¬(BaireSpace (sp18)) :=
  propLogic20 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact627 : T0Space (sp18) :=
  propLogic17 _ _ _ Shared03.fact255 fact573 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact628 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic12 _ _ _ Shared02.fact1089 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact629 : ¬(T1Space (sp20)) :=
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact630 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic20 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact631 : ¬(T2Space (sp20)) :=
  propLogic20 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact632 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic12 _ _ _ Shared02.fact1074 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact633 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic12 _ _ _ Shared02.fact1075 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact634 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic12 _ _ _ Shared02.fact1077 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact635 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic17 _ _ _ Shared00.fact182 Shared02.fact1082 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact636 : ¬(CompactSpace (sp20)) :=
  propLogic12 _ _ _ Shared02.fact1080 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact637 : LocallyCompactSpace (sp20) :=
  propLogic17 _ _ _ Shared00.fact198 Shared02.fact1085 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact638 : ¬(PrespectralSpace (sp20)) :=
  propLogic12 _ _ _ Shared02.fact1081 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact639 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact640 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic20 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact641 : ¬(Finite (sp20)) :=
  propLogic20 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact642 : ¬(Countable (sp20)) :=
  propLogic20 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact643 : ¬(BaireSpace (sp20)) :=
  propLogic12 _ _ _ Shared02.fact1076 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact644 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic26 _ _ _ Shared02.fact898 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact645 : ¬(T1Space (sp51)) :=
  propLogic11 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact646 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic11 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact647 : ¬(T2Space (sp51)) :=
  propLogic11 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact648 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact572 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact649 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact588 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact650 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact589 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact651 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic26 _ _ _ Shared02.fact886 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact652 : TopologyByExample.ScottTopologySpace (sp51) :=
  propLogic76 _ _ _ Shared01.fact505 Shared03.fact581 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact653 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic26 _ _ _ Shared02.fact888 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact654 : TopologyByExample.CSpace (sp51) :=
  propLogic76 _ _ _ Shared00.fact169 Shared02.fact890 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact655 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic76 _ _ _ Shared00.fact182 Shared02.fact894 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact656 : ¬(CompactSpace (sp51)) :=
  propLogic26 _ _ _ Shared02.fact892 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact657 : LocallyCompactSpace (sp51) :=
  propLogic76 _ _ _ Shared00.fact198 Shared02.fact893 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact658 : ¬(PrespectralSpace (sp51)) :=
  propLogic26 _ _ _ Shared02.fact887 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact659 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic76 _ _ _ Shared01.fact474 Shared03.fact566 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic11 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact661 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic11 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact662 : ¬(Finite (sp51)) :=
  propLogic11 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact663 : ¬(Countable (sp51)) :=
  propLogic11 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact664 : FirstCountableTopology (sp51) :=
  propLogic76 _ _ _ Shared01.fact491 Shared03.fact576 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact665 : ¬(SecondCountableTopology (sp51)) :=
  propLogic11 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact666 : ¬(BaireSpace (sp51)) :=
  propLogic26 _ _ _ Shared02.fact889 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact667 : T0Space (sp51) :=
  propLogic76 _ _ _ Shared01.fact528 Shared03.fact587 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact668 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic14 _ _ fact628 («conditional_rule.open-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition669 : Nonempty (sp20) := by
  have h1340 : Nonempty (sp64) := condition482
  let : Nonempty (sp64) := h1340
  have h1339 : Nonempty (sp20) := inferInstance
  exact h1339
private theorem fact670 : ¬(T1Space (sp4)) :=
  have _h1341 : Nonempty (sp20) := condition669
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp20)))
private theorem fact671 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1344 : Nonempty (sp20) := condition669
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp20)))
private theorem fact672 : ¬(T2Space (sp4)) :=
  have _h1347 : Nonempty (sp20) := condition669
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp20)))
private theorem fact673 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic14 _ _ fact632 («conditional_rule.open-extension-alexandrov» (X := (sp20)))
private theorem fact674 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic14 _ _ fact633 («conditional_rule.open-extension-b-space» (X := (sp20)))
private theorem fact675 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic14 _ _ fact634 («conditional_rule.open-extension-c-space» (X := (sp20)))
private theorem fact676 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic18 _ _ fact635 («conditional_rule.open-extension-core-compact» (X := (sp20)))
private theorem fact677 : LocallyCompactSpace (sp4) :=
  propLogic18 _ _ fact637 («conditional_rule.open-extension-locally-compact» (X := (sp20)))
private theorem fact678 : ¬(PrespectralSpace (sp4)) :=
  propLogic14 _ _ fact638 («conditional_rule.open-extension-compact-open-basis» (X := (sp20)))
private theorem fact679 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic14 _ _ fact639 («conditional_rule.open-extension-noetherian» (X := (sp20)))
private theorem fact680 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1364 : Nonempty (sp20) := condition669
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact681 : ¬(Finite (sp4)) :=
  propLogic14 _ _ fact641 («conditional_rule.open-extension-finite» (X := (sp20)))
private theorem fact682 : ¬(Countable (sp4)) :=
  propLogic14 _ _ fact642 («conditional_rule.open-extension-countable» (X := (sp20)))
private theorem fact683 : ¬(BaireSpace (sp4)) :=
  propLogic14 _ _ fact643 («conditional_rule.open-extension-baire» (X := (sp20)))
private theorem fact684 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic14 _ _ fact644 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition685 : Nonempty (sp51) := by
  have h1376 : Nonempty (sp64) := condition482
  let : Nonempty (sp64) := h1376
  have h1375 : Nonempty (sp51) := inferInstance
  exact h1375
private theorem fact686 : ¬(T1Space (sp29)) :=
  have _h1377 : Nonempty (sp51) := condition685
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact687 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1380 : Nonempty (sp51) := condition685
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact688 : ¬(T2Space (sp29)) :=
  have _h1383 : Nonempty (sp51) := condition685
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact689 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic14 _ _ fact648 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact690 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic14 _ _ fact649 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact691 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic14 _ _ fact650 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact692 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic14 _ _ fact651 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact693 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic18 _ _ fact652 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact694 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic14 _ _ fact653 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact695 : TopologyByExample.CSpace (sp29) :=
  propLogic18 _ _ fact654 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact696 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic18 _ _ fact655 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact697 : CompactSpace (sp29) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact698 : LocallyCompactSpace (sp29) :=
  propLogic18 _ _ fact657 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact699 : ¬(PrespectralSpace (sp29)) :=
  propLogic14 _ _ fact658 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact700 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic18 _ _ fact659 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact701 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic14 _ _ fact660 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact702 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1412 : Nonempty (sp51) := condition685
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact703 : ¬(Finite (sp29)) :=
  propLogic14 _ _ fact662 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact704 : ¬(Countable (sp29)) :=
  propLogic14 _ _ fact663 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact705 : FirstCountableTopology (sp29) :=
  propLogic18 _ _ fact664 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact706 : ¬(SecondCountableTopology (sp29)) :=
  propLogic14 _ _ fact665 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact707 : ¬(BaireSpace (sp29)) :=
  propLogic14 _ _ fact666 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact708 : T0Space (sp29) :=
  propLogic18 _ _ fact667 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact709 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic77 _ _ _ Shared03.fact820 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact710 : ¬(T1Space (sp37)) :=
  propLogic79 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact711 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic79 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact712 : ¬(T2Space (sp37)) :=
  propLogic79 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact713 : TopologyByExample.DSpace (sp37) :=
  propLogic78 _ _ _ Shared00.fact185 Shared03.fact804 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact714 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic77 _ _ _ Shared03.fact826 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact715 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic77 _ _ _ Shared03.fact819 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact716 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic77 _ _ _ Shared03.fact779 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact717 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic77 _ _ _ Shared03.fact817 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact718 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic77 _ _ _ Shared03.fact786 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact719 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic77 _ _ _ Shared03.fact792 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact720 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic78 _ _ _ Shared00.fact182 Shared03.fact802 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact721 : CompactSpace (sp37) :=
  propLogic78 _ _ _ Shared00.fact173 Shared03.fact797 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact722 : LocallyCompactSpace (sp37) :=
  propLogic78 _ _ _ Shared00.fact198 Shared03.fact814 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact723 : PrespectralSpace (sp37) :=
  propLogic78 _ _ _ Shared00.fact177 Shared03.fact799 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact724 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic78 _ _ _ Shared01.fact474 Shared03.fact795 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact725 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact726 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic79 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact727 : ¬(Finite (sp37)) :=
  propLogic79 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact728 : ¬(Countable (sp37)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact729 : FirstCountableTopology (sp37) :=
  propLogic78 _ _ _ Shared01.fact491 Shared03.fact811 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact730 : ¬(SecondCountableTopology (sp37)) :=
  propLogic79 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact731 : ¬(BaireSpace (sp37)) :=
  propLogic77 _ _ _ Shared03.fact791 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact732 : T0Space (sp37) :=
  propLogic78 _ _ _ Shared01.fact528 Shared03.fact822 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact733 : TopologyByExample.TDSpace (sp58) :=
  propLogic17 _ _ _ Shared00.fact215 Shared03.fact815 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact734 : ¬(T1Space (sp58)) :=
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact735 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic12 _ _ _ Shared03.fact812 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact736 : ¬(T2Space (sp58)) :=
  propLogic12 _ _ _ Shared03.fact824 («conditional_rule.sum-t2» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact737 : TopologyByExample.DSpace (sp58) :=
  propLogic17 _ _ _ Shared00.fact185 Shared03.fact781 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact738 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic12 _ _ _ Shared03.fact782 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact739 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic12 _ _ _ Shared03.fact783 («conditional_rule.sum-sober» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact740 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic12 _ _ _ Shared03.fact777 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact741 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic12 _ _ _ Shared03.fact816 («conditional_rule.sum-scott» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact742 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic12 _ _ _ Shared03.fact785 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact743 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic12 _ _ _ Shared03.fact784 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact744 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic17 _ _ _ Shared00.fact182 Shared03.fact801 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact745 : CompactSpace (sp58) :=
  propLogic17 _ _ _ Shared00.fact173 Shared03.fact796 («conditional_rule.sum-compact» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact746 : LocallyCompactSpace (sp58) :=
  propLogic17 _ _ _ Shared00.fact198 Shared03.fact800 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact747 : PrespectralSpace (sp58) :=
  propLogic17 _ _ _ Shared00.fact177 Shared03.fact798 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact748 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic17 _ _ _ Shared01.fact474 Shared01.fact226 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact749 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact750 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic12 _ _ _ Shared03.fact828 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact751 : ¬(Finite (sp58)) :=
  propLogic12 _ _ _ Shared03.fact807 («conditional_rule.sum-finite» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact752 : ¬(Countable (sp58)) :=
  propLogic20 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact753 : FirstCountableTopology (sp58) :=
  propLogic17 _ _ _ Shared01.fact491 Shared03.fact810 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact754 : ¬(SecondCountableTopology (sp58)) :=
  propLogic20 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact755 : ¬(BaireSpace (sp58)) :=
  propLogic12 _ _ _ Shared03.fact790 («conditional_rule.sum-baire» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact756 : T0Space (sp58) :=
  propLogic17 _ _ _ Shared01.fact528 Shared03.fact821 («conditional_rule.sum-t0» (X := (sp64)) (Y := (CofiniteTopology ℕ)))
private theorem fact757 : TopologyByExample.TDSpace (sp67) :=
  propLogic17 _ _ _ Shared02.fact264 Shared03.fact815 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact758 : T1Space (sp67) :=
  propLogic17 _ _ _ Shared02.fact258 Shared03.fact780 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact759 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic12 _ _ _ Shared03.fact812 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact760 : ¬(T2Space (sp67)) :=
  propLogic12 _ _ _ Shared03.fact824 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact761 : TopologyByExample.DSpace (sp67) :=
  propLogic17 _ _ _ Shared02.fact259 Shared03.fact781 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact762 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic12 _ _ _ Shared03.fact782 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact763 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic12 _ _ _ Shared03.fact783 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact764 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic12 _ _ _ Shared03.fact777 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact765 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic12 _ _ _ Shared03.fact816 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact766 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic12 _ _ _ Shared03.fact785 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact767 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic12 _ _ _ Shared03.fact784 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact768 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic17 _ _ _ Shared02.fact256 Shared03.fact801 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact769 : CompactSpace (sp67) :=
  propLogic17 _ _ _ Shared02.fact249 Shared03.fact796 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact770 : LocallyCompactSpace (sp67) :=
  propLogic17 _ _ _ Shared02.fact254 Shared03.fact800 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact771 : PrespectralSpace (sp67) :=
  propLogic17 _ _ _ Shared02.fact255 Shared03.fact798 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact772 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic17 _ _ _ Shared02.fact247 Shared01.fact226 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact773 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic20 _ _ _ Shared02.fact262 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact774 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic12 _ _ _ Shared03.fact828 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact775 : ¬(Finite (sp67)) :=
  propLogic12 _ _ _ Shared03.fact807 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact776 : ¬(Countable (sp67)) :=
  propLogic20 _ _ _ Shared02.fact257 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact777 : FirstCountableTopology (sp67) :=
  propLogic17 _ _ _ Shared02.fact260 Shared03.fact810 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact778 : ¬(SecondCountableTopology (sp67)) :=
  propLogic20 _ _ _ Shared02.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact779 : ¬(BaireSpace (sp67)) :=
  propLogic12 _ _ _ Shared03.fact790 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact780 : T0Space (sp67) :=
  propLogic17 _ _ _ Shared02.fact265 Shared03.fact821 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact781 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic77 _ _ _ Shared03.fact1235 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact782 : ¬(T1Space (sp21)) :=
  propLogic79 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact783 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic79 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact784 : ¬(T2Space (sp21)) :=
  propLogic79 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact785 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic77 _ _ _ Shared03.fact1228 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact786 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic77 _ _ _ Shared03.fact1239 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact787 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic77 _ _ _ Shared03.fact1234 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact788 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic77 _ _ _ Shared03.fact1220 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact789 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic78 _ _ _ Shared01.fact505 Shared03.fact1232 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact790 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic77 _ _ _ Shared03.fact1221 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact791 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic77 _ _ _ Shared03.fact1223 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact792 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic78 _ _ _ Shared00.fact182 Shared03.fact1227 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact793 : CompactSpace (sp21) :=
  propLogic78 _ _ _ Shared00.fact173 Shared03.fact1225 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact794 : LocallyCompactSpace (sp21) :=
  propLogic78 _ _ _ Shared00.fact198 Shared03.fact1231 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact795 : PrespectralSpace (sp21) :=
  propLogic78 _ _ _ Shared00.fact177 Shared03.fact1226 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact796 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic78 _ _ _ Shared01.fact474 Shared03.fact1224 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact797 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact798 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic79 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact799 : ¬(Finite (sp21)) :=
  propLogic79 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact800 : ¬(Countable (sp21)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact801 : FirstCountableTopology (sp21) :=
  propLogic78 _ _ _ Shared01.fact491 Shared03.fact1229 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact802 : ¬(SecondCountableTopology (sp21)) :=
  propLogic79 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact803 : ¬(BaireSpace (sp21)) :=
  propLogic77 _ _ _ Shared03.fact1222 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact804 : T0Space (sp21) :=
  propLogic78 _ _ _ Shared01.fact528 Shared03.fact1236 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact805 : TopologyByExample.TDSpace (sp15) :=
  propLogic78 _ _ _ Shared00.fact215 Shared03.fact731 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact806 : ¬(T1Space (sp15)) :=
  propLogic79 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact807 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic79 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact808 : ¬(T2Space (sp15)) :=
  propLogic79 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact809 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic77 _ _ _ Shared03.fact714 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact810 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic77 _ _ _ Shared03.fact737 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact811 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic77 _ _ _ Shared03.fact729 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact812 : AlexandrovDiscrete (sp15) :=
  propLogic78 _ _ _ fact608 Shared03.fact692 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact813 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic77 _ _ _ Shared03.fact725 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact814 : TopologyByExample.BSpace (sp15) :=
  propLogic78 _ _ _ Shared00.fact159 Shared03.fact694 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact815 : TopologyByExample.CSpace (sp15) :=
  propLogic78 _ _ _ Shared00.fact169 Shared03.fact699 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact816 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic78 _ _ _ Shared00.fact182 Shared03.fact709 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact817 : CompactSpace (sp15) :=
  propLogic78 _ _ _ Shared00.fact173 Shared03.fact704 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact818 : LocallyCompactSpace (sp15) :=
  propLogic78 _ _ _ Shared00.fact198 Shared03.fact724 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact819 : PrespectralSpace (sp15) :=
  propLogic78 _ _ _ Shared00.fact177 Shared03.fact706 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact820 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic78 _ _ _ Shared01.fact474 Shared03.fact702 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact821 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact822 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic79 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact823 : ¬(Finite (sp15)) :=
  propLogic79 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact824 : ¬(Countable (sp15)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact825 : FirstCountableTopology (sp15) :=
  propLogic78 _ _ _ Shared01.fact491 Shared03.fact719 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact826 : ¬(SecondCountableTopology (sp15)) :=
  propLogic79 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact827 : ¬(BaireSpace (sp15)) :=
  propLogic77 _ _ _ Shared03.fact697 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact828 : T0Space (sp15) :=
  propLogic78 _ _ _ Shared01.fact528 Shared03.fact732 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact829 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic77 _ _ _ Shared01.fact1111 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact830 : ¬(T1Space (sp24)) :=
  propLogic79 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact831 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic79 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact832 : ¬(T2Space (sp24)) :=
  propLogic79 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact833 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic77 _ _ _ Shared01.fact1098 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact834 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic77 _ _ _ Shared01.fact1117 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact835 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic77 _ _ _ Shared01.fact1110 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact836 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic77 _ _ _ Shared01.fact1084 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact837 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic78 _ _ _ Shared01.fact505 Shared01.fact1108 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact838 : TopologyByExample.BSpace (sp24) :=
  propLogic78 _ _ _ Shared00.fact159 Shared01.fact1086 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact839 : TopologyByExample.CSpace (sp24) :=
  propLogic78 _ _ _ Shared00.fact169 Shared01.fact1089 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact840 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic78 _ _ _ Shared00.fact182 Shared01.fact1096 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact841 : CompactSpace (sp24) :=
  propLogic78 _ _ _ Shared00.fact173 Shared01.fact1093 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact842 : LocallyCompactSpace (sp24) :=
  propLogic78 _ _ _ Shared00.fact198 Shared01.fact1104 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact843 : PrespectralSpace (sp24) :=
  propLogic78 _ _ _ Shared00.fact177 Shared01.fact1095 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact844 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic78 _ _ _ Shared01.fact474 Shared01.fact1092 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact845 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact846 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic79 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact847 : ¬(Finite (sp24)) :=
  propLogic79 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact848 : ¬(Countable (sp24)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact849 : FirstCountableTopology (sp24) :=
  propLogic78 _ _ _ Shared01.fact491 Shared01.fact1101 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact850 : ¬(SecondCountableTopology (sp24)) :=
  propLogic79 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact851 : ¬(BaireSpace (sp24)) :=
  propLogic77 _ _ _ Shared01.fact1087 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact852 : T0Space (sp24) :=
  propLogic78 _ _ _ Shared01.fact528 Shared01.fact1112 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact853 : TopologyByExample.TDSpace (sp53) :=
  propLogic17 _ _ _ Shared00.fact215 Shared03.fact432 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact854 : ¬(T1Space (sp53)) :=
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact855 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic20 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact856 : ¬(T2Space (sp53)) :=
  propLogic20 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact857 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic12 _ _ _ Shared03.fact209 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact858 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic12 _ _ _ Shared03.fact429 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact859 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic12 _ _ _ Shared03.fact430 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact860 : AlexandrovDiscrete (sp53) :=
  propLogic17 _ _ _ fact608 Shared03.fact194 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact861 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic17 _ _ _ Shared01.fact505 Shared03.fact1165 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact862 : TopologyByExample.BSpace (sp53) :=
  propLogic17 _ _ _ Shared00.fact159 Shared03.fact405 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact863 : TopologyByExample.CSpace (sp53) :=
  propLogic17 _ _ _ Shared00.fact169 Shared03.fact408 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact864 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic17 _ _ _ Shared00.fact182 Shared03.fact196 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact865 : CompactSpace (sp53) :=
  propLogic17 _ _ _ Shared00.fact173 Shared03.fact412 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact866 : LocallyCompactSpace (sp53) :=
  propLogic17 _ _ _ Shared00.fact198 Shared03.fact195 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact867 : PrespectralSpace (sp53) :=
  propLogic17 _ _ _ Shared00.fact177 Shared03.fact414 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact868 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic17 _ _ _ Shared01.fact474 Shared03.fact410 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact869 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact870 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic20 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact871 : ¬(Finite (sp53)) :=
  propLogic20 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact872 : ¬(Countable (sp53)) :=
  propLogic20 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact873 : FirstCountableTopology (sp53) :=
  propLogic17 _ _ _ Shared01.fact491 Shared03.fact421 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact874 : ¬(SecondCountableTopology (sp53)) :=
  propLogic20 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact875 : ¬(BaireSpace (sp53)) :=
  propLogic12 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact876 : T0Space (sp53) :=
  propLogic17 _ _ _ Shared01.fact528 Shared03.fact255 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact877 : TopologyByExample.TDSpace (sp61) :=
  propLogic16 _ _ _ Shared00.fact258 Shared03.fact456 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition878 : Nonempty TopologyByExample.ErdosSpace := by
  have h1765 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1765
private theorem fact879 : ¬(T1Space (sp61)) :=
  have _h1766 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1767 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic26 _ _ _ Shared03.fact457 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact880 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1770 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1771 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic60 _ _ _ Shared03.fact451 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact881 : ¬(T2Space (sp61)) :=
  have _h1774 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1775 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic26 _ _ _ Shared03.fact458 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact882 : TopologyByExample.DSpace (sp61) :=
  propLogic16 _ _ _ Shared00.fact254 Shared03.fact448 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact883 : TopologyByExample.SoberSpace (sp61) :=
  propLogic16 _ _ _ Shared00.fact251 Shared03.fact454 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact884 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic4 _ _ fact883 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp61)))
private theorem fact885 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h1784 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1785 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic11 _ _ _ Shared00.fact236 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact886 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h1788 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1789 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic56 _ _ _ _ _ Shared00.fact259 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact887 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h1792 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1793 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic11 _ _ _ Shared00.fact239 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact888 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h1796 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1797 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic11 _ _ _ Shared00.fact248 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact889 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h1800 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1801 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic11 _ _ _ Shared00.fact252 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact890 : ¬(CompactSpace (sp61)) :=
  have _h1804 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1805 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic11 _ _ _ Shared00.fact250 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact891 : ¬(LocallyCompactSpace (sp61)) :=
  have _h1808 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1809 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic55 _ _ _ Shared00.fact247 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact892 : ¬(PrespectralSpace (sp61)) :=
  have _h1812 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1813 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic11 _ _ _ Shared00.fact238 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact893 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h1816 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1817 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic59 _ _ _ _ _ Shared03.fact442 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact894 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h1820 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1821 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic11 _ _ _ Shared00.fact257 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact895 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1824 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1825 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic11 _ _ _ Shared00.fact234 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact896 : ¬(Finite (sp61)) :=
  have _h1828 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1829 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic11 _ _ _ Shared00.fact255 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact897 : ¬(Countable (sp61)) :=
  have _h1832 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1833 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic11 _ _ _ Shared00.fact253 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact898 : FirstCountableTopology (sp61) :=
  propLogic16 _ _ _ Shared00.fact256 Shared03.fact450 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact899 : SecondCountableTopology (sp61) :=
  propLogic16 _ _ _ Shared00.fact243 Shared03.fact453 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact900 : ¬(BaireSpace (sp61)) :=
  have _h1840 : Nonempty TopologyByExample.ErdosSpace := condition878
  have _h1841 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic58 _ _ _ _ _ _ _ Shared00.fact242 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact901 : T0Space (sp61) :=
  propLogic16 _ _ _ Shared00.fact260 Shared03.fact455 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact902 : TopologyByExample.TDSpace (sp65) :=
  propLogic18 _ _ Shared00.fact258 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ErdosSpace)))
private theorem fact903 : ¬(T1Space (sp65)) :=
  have _h1848 : Nonempty TopologyByExample.ErdosSpace := condition878
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact904 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1851 : Nonempty TopologyByExample.ErdosSpace := condition878
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact905 : ¬(T2Space (sp65)) :=
  have _h1854 : Nonempty TopologyByExample.ErdosSpace := condition878
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact906 : TopologyByExample.DSpace (sp65) :=
  propLogic18 _ _ Shared00.fact254 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact907 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic18 _ _ Shared00.fact261 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ErdosSpace)))
private theorem fact908 : TopologyByExample.SoberSpace (sp65) :=
  propLogic18 _ _ Shared00.fact251 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ErdosSpace)))
private theorem fact909 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic14 _ _ Shared00.fact236 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ErdosSpace)))
private theorem fact910 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic14 _ _ Shared00.fact259 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ErdosSpace)))
private theorem fact911 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic14 _ _ Shared00.fact239 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact912 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic14 _ _ Shared00.fact248 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact913 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic14 _ _ Shared00.fact252 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact914 : CompactSpace (sp65) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact915 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic14 _ _ Shared00.fact247 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact916 : ¬(PrespectralSpace (sp65)) :=
  propLogic14 _ _ Shared00.fact238 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
private theorem fact917 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic18 _ _ Shared00.fact249 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ErdosSpace)))
private theorem fact918 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic14 _ _ Shared00.fact257 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ErdosSpace)))
private theorem fact919 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1883 : Nonempty TopologyByExample.ErdosSpace := condition878
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact920 : ¬(Finite (sp65)) :=
  propLogic14 _ _ Shared00.fact255 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact921 : ¬(Countable (sp65)) :=
  propLogic14 _ _ Shared00.fact253 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact922 : FirstCountableTopology (sp65) :=
  propLogic18 _ _ Shared00.fact256 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact923 : SecondCountableTopology (sp65) :=
  propLogic18 _ _ Shared00.fact243 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact924 : ¬(BaireSpace (sp65)) :=
  propLogic14 _ _ Shared00.fact242 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ErdosSpace)))
private theorem fact925 : T0Space (sp65) :=
  propLogic18 _ _ Shared00.fact260 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact926 : TopologyByExample.TDSpace (sp30) :=
  propLogic78 _ _ _ fact4 Shared02.fact626 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact927 : ¬(T1Space (sp30)) :=
  propLogic77 _ _ _ Shared02.fact629 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact928 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic77 _ _ _ Shared02.fact614 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact929 : ¬(T2Space (sp30)) :=
  propLogic77 _ _ _ Shared02.fact630 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact930 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic77 _ _ _ Shared02.fact610 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact931 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic77 _ _ _ Shared02.fact631 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact932 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic77 _ _ _ Shared02.fact624 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact933 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic79 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact934 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic79 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact935 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic79 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact936 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic79 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact937 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic78 _ _ _ fact28 Shared02.fact607 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact938 : CompactSpace (sp30) :=
  propLogic78 _ _ _ fact12 Shared02.fact600 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact939 : LocallyCompactSpace (sp30) :=
  propLogic78 _ _ _ fact27 Shared02.fact615 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact940 : PrespectralSpace (sp30) :=
  propLogic78 _ _ _ fact36 Shared02.fact603 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact941 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic77 _ _ _ Shared02.fact598 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact942 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic79 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact943 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic77 _ _ _ Shared02.fact632 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact944 : ¬(Finite (sp30)) :=
  propLogic79 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact945 : ¬(Countable (sp30)) :=
  propLogic79 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact946 : ¬(FirstCountableTopology (sp30)) :=
  propLogic79 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact947 : ¬(SecondCountableTopology (sp30)) :=
  propLogic79 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact948 : BaireSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact949 : BaireSpace (sp30) :=
  propLogic78 _ _ _ fact948 Shared02.fact596 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact950 : T0Space (sp30) :=
  propLogic78 _ _ _ fact54 Shared02.fact627 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact951 : TopologyByExample.TDSpace (sp60) :=
  propLogic27 _ _ _ fact4 Shared02.fact67 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact952 : T1Space (sp60) :=
  propLogic27 _ _ _ fact3 Shared03.fact655 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition953 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h1952 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h1952
private theorem fact954 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1953 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1954 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic69 _ _ _ Shared02.fact64 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact955 : ¬(T2Space (sp60)) :=
  have _h1957 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1958 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared02.fact69 («conditional_rule.product-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact956 : TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact957 : TopologyByExample.DSpace (sp60) :=
  propLogic27 _ _ _ fact956 Shared03.fact678 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact958 : TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact959 : TopologyByExample.SoberSpace (sp60) :=
  propLogic27 _ _ _ fact958 Shared03.fact666 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact960 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic4 _ _ fact959 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp60)))
private theorem fact961 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h1971 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1972 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared03.fact658 («conditional_rule.product-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact962 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h1975 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1976 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic70 _ _ _ _ _ Shared03.fact684 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact963 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h1979 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1980 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared03.fact662 («conditional_rule.product-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact964 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h1983 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1984 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared03.fact661 («conditional_rule.product-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact965 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic27 _ _ _ fact28 Shared03.fact676 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact966 : CompactSpace (sp60) :=
  propLogic27 _ _ _ fact12 Shared03.fact673 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact967 : LocallyCompactSpace (sp60) :=
  propLogic27 _ _ _ fact27 Shared03.fact665 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact968 : PrespectralSpace (sp60) :=
  propLogic27 _ _ _ fact36 Shared03.fact664 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact969 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h1995 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h1996 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic66 _ _ _ _ _ Shared03.fact671 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact970 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h1999 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h2000 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared02.fact65 («conditional_rule.product-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact971 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2003 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h2004 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared03.fact656 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact972 : ¬(Finite (sp60)) :=
  have _h2007 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h2008 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared02.fact61 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact973 : ¬(Countable (sp60)) :=
  have _h2011 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h2012 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared02.fact59 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact974 : ¬(FirstCountableTopology (sp60)) :=
  have _h2015 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic22 _ _ fact50 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact975 : ¬(SecondCountableTopology (sp60)) :=
  have _h2018 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic22 _ _ fact14 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact976 : BaireSpace (sp60) :=
  have _h2021 : Nonempty TopologyByExample.FortTwoToC.Space := condition953
  have _h2022 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic65 _ _ _ _ _ _ _ fact948 Shared03.fact665 Shared03.fact667 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact977 : T0Space (sp60) :=
  propLogic27 _ _ _ fact54 Shared03.fact688 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact978 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic77 _ _ _ Shared02.fact668 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact979 : ¬(T1Space (sp16)) :=
  propLogic79 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact980 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic79 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact981 : ¬(T2Space (sp16)) :=
  propLogic79 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact982 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic77 _ _ _ Shared02.fact656 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact983 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic77 _ _ _ Shared02.fact674 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact984 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic77 _ _ _ Shared02.fact666 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact985 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic77 _ _ _ Shared02.fact636 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact986 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic77 _ _ _ Shared02.fact664 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact987 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic77 _ _ _ Shared02.fact639 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact988 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic77 _ _ _ Shared02.fact646 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact989 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic78 _ _ _ Shared00.fact182 Shared02.fact653 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact990 : CompactSpace (sp16) :=
  propLogic78 _ _ _ Shared00.fact173 Shared02.fact650 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact991 : LocallyCompactSpace (sp16) :=
  propLogic78 _ _ _ Shared00.fact198 Shared02.fact663 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact992 : PrespectralSpace (sp16) :=
  propLogic78 _ _ _ Shared00.fact177 Shared02.fact651 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact993 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic78 _ _ _ Shared01.fact474 Shared02.fact648 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact994 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact995 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic79 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact996 : ¬(Finite (sp16)) :=
  propLogic79 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact997 : ¬(Countable (sp16)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact998 : ¬(FirstCountableTopology (sp16)) :=
  propLogic77 _ _ _ Shared02.fact660 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact999 : ¬(SecondCountableTopology (sp16)) :=
  propLogic79 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1000 : BaireSpace (sp16) :=
  propLogic78 _ _ _ Shared00.fact166 Shared02.fact645 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1001 : T0Space (sp16) :=
  propLogic78 _ _ _ Shared01.fact528 Shared02.fact670 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1002 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic26 _ _ _ Shared03.fact900 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1003 : ¬(T1Space (sp54)) :=
  propLogic11 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1004 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic11 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1005 : ¬(T2Space (sp54)) :=
  propLogic11 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1006 : TopologyByExample.DSpace (sp54) :=
  propLogic76 _ _ _ Shared00.fact185 Shared03.fact886 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1007 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic76 _ _ _ Shared00.fact223 Shared03.fact866 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1008 : TopologyByExample.SoberSpace (sp54) :=
  propLogic76 _ _ _ Shared00.fact209 Shared03.fact865 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1009 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic26 _ _ _ Shared02.fact634 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1010 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic26 _ _ _ Shared02.fact908 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1011 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic26 _ _ _ Shared02.fact638 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1012 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic26 _ _ _ Shared02.fact637 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1013 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic76 _ _ _ Shared00.fact182 Shared03.fact879 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1014 : CompactSpace (sp54) :=
  propLogic76 _ _ _ Shared00.fact173 Shared03.fact873 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1015 : LocallyCompactSpace (sp54) :=
  propLogic76 _ _ _ Shared00.fact198 Shared03.fact864 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1016 : PrespectralSpace (sp54) :=
  propLogic76 _ _ _ Shared00.fact177 Shared03.fact863 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1017 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic76 _ _ _ Shared01.fact474 Shared02.fact903 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1018 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic11 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1019 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic11 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1020 : ¬(Finite (sp54)) :=
  propLogic11 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1021 : ¬(Countable (sp54)) :=
  propLogic11 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1022 : ¬(FirstCountableTopology (sp54)) :=
  propLogic26 _ _ _ Shared03.fact998 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1023 : ¬(SecondCountableTopology (sp54)) :=
  propLogic11 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1024 : BaireSpace (sp54) :=
  propLogic76 _ _ _ Shared00.fact166 Shared02.fact902 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1025 : T0Space (sp54) :=
  propLogic76 _ _ _ Shared01.fact528 Shared03.fact885 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1026 : TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1027 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1028 : TopologyByExample.TDSpace (sp34) :=
  propLogic18 _ _ fact313 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1029 : ¬(T1Space (sp34)) :=
  have _h2129 : Nonempty (sp55) := condition339
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact1030 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h2132 : Nonempty (sp55) := condition339
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact1031 : ¬(T2Space (sp34)) :=
  have _h2135 : Nonempty (sp55) := condition339
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact1032 : TopologyByExample.DSpace (sp34) :=
  propLogic18 _ _ fact317 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1033 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic18 _ _ fact318 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1034 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic14 _ _ fact319 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1035 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic13 _ _ fact320 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1036 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic24 _ _ _ fact321 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1037 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic14 _ _ fact322 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1038 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic14 _ _ fact323 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1039 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic14 _ _ fact324 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1040 : ¬(CompactSpace (sp34)) :=
  propLogic14 _ _ fact325 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1041 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic14 _ _ fact326 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1042 : ¬(PrespectralSpace (sp34)) :=
  propLogic14 _ _ fact327 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1043 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic14 _ _ fact328 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1044 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic14 _ _ fact329 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1045 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h2164 : Nonempty (sp55) := condition339
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1046 : ¬(Finite (sp34)) :=
  propLogic14 _ _ fact331 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1047 : Countable (sp34) :=
  propLogic18 _ _ fact332 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1048 : ¬(FirstCountableTopology (sp34)) :=
  propLogic14 _ _ fact333 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1049 : ¬(SecondCountableTopology (sp34)) :=
  propLogic14 _ _ fact334 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1050 : BaireSpace (sp34) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1051 : T0Space (sp34) :=
  propLogic18 _ _ fact336 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1052 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic50 _ _ Shared02.fact498 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1053 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact1052 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1054 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic50 _ _ Shared02.fact453 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1055 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact1054 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1056 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1057 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h2193 : Nonempty TopologyByExample.PosetTwoZeros := condition338
  let : Nonempty TopologyByExample.PosetTwoZeros := h2193
  have h2194 : Nonempty TopologyByExample.NatTopScottSpace := condition388
  let : Nonempty TopologyByExample.NatTopScottSpace := h2194
  have h2192 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1058 : Nonempty ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) := by
  have h2195 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition1057
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2195
  have h2191 : Nonempty ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) := inferInstance
  exact h2191
private theorem fact1059 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h2196 : Nonempty ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) := condition1058
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1060 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic22 _ _ fact1059 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1061 : ¬(T2Space (sp1)) :=
  propLogic33 _ _ _ fact1056 fact1060 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1062 : TopologyByExample.DSpace (sp1) :=
  propLogic45 _ _ Shared02.fact472 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1063 : TopologyByExample.WellFilteredSpace (sp1) :=
  propLogic45 _ _ Shared02.fact509 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1064 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic50 _ _ Shared02.fact496 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1065 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic22 _ _ Shared02.fact444 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1066 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic98 _ _ _ Shared02.fact490 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1067 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic50 _ _ Shared02.fact449 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1068 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic50 _ _ Shared02.fact451 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1069 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic50 _ _ Shared02.fact463 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1070 : CompactSpace (sp1) :=
  propLogic45 _ _ Shared02.fact454 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1071 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic50 _ _ Shared02.fact483 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1072 : ¬(PrespectralSpace (sp1)) :=
  propLogic50 _ _ Shared02.fact457 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1073 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic50 _ _ Shared02.fact486 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1074 : LocallyPathConnectedSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1075 : LocallyConnectedSpace (sp1) :=
  propLogic3 _ _ fact1074 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1076 : CountablyCompactSpace (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1077 : CountablyCompactSpace (sp1) :=
  propLogic45 _ _ fact1076 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1078 : ¬(FirstCountableTopology (sp1)) :=
  propLogic50 _ _ Shared02.fact481 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1079 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic31 _ _ _ fact1077 fact1078 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact1080 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic31 _ _ _ fact1075 fact1079 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1081 : ¬(Finite (sp1)) :=
  propLogic50 _ _ Shared02.fact476 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1082 : Countable (sp1) :=
  propLogic45 _ _ Shared02.fact466 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1083 : ¬(SecondCountableTopology (sp1)) :=
  propLogic50 _ _ Shared02.fact493 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1084 : BaireSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1085 : T0Space (sp1) :=
  propLogic45 _ _ Shared02.fact501 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((sp66) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1086 : TopologyByExample.TDSpace (sp9) :=
  propLogic45 _ _ fact337 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1087 : Countable (sp9) :=
  propLogic45 _ _ fact358 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1088 : TopologyByExample.UltraconnectedSpace (sp35) :=
  propLogic15 _ («conditional_rule.open-extension-ultraconnected» (X := (sp55)))
private theorem fact1089 : TopologyByExample.UltraconnectedSpace (sp9) :=
  propLogic45 _ _ fact1088 («conditional_rule.closed-extension-ultraconnected» (X := (sp35)))
private theorem fact1090 : NormalSpace (sp9) :=
  propLogic3 _ _ fact1089 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp9)))
private theorem fact1091 : CountablyCompactSpace (sp35) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp55)))
private theorem fact1092 : CountablyCompactSpace (sp9) :=
  propLogic45 _ _ fact1091 («conditional_rule.closed-extension-countably-compact» (X := (sp35)))
private theorem fact1093 : ¬(FirstCountableTopology (sp9)) :=
  propLogic50 _ _ fact359 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1094 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic31 _ _ _ fact1092 fact1093 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp9)))
private theorem fact1095 : ¬(T1Space (sp9)) :=
  propLogic71 _ _ _ _ fact1087 fact1090 fact1094 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp9)))
private theorem fact1096 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic50 _ _ fact354 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1097 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic1 _ _ fact1096 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp9)))
private theorem fact1098 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1099 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have _h2277 : Nonempty (sp55) := condition339
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp55)))
private theorem fact1100 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic22 _ _ fact1099 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1101 : ¬(T2Space (sp9)) :=
  propLogic33 _ _ _ fact1098 fact1100 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1102 : TopologyByExample.DSpace (sp9) :=
  propLogic45 _ _ fact343 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1103 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic45 _ _ fact344 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1104 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic50 _ _ fact345 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1105 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic22 _ _ fact346 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1106 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic98 _ _ _ fact347 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1107 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic50 _ _ fact348 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1108 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic50 _ _ fact349 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1109 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic50 _ _ fact350 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1110 : CompactSpace (sp9) :=
  propLogic45 _ _ fact351 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1111 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic50 _ _ fact352 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1112 : ¬(PrespectralSpace (sp9)) :=
  propLogic50 _ _ fact353 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1113 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic50 _ _ fact355 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1114 : LocallyPathConnectedSpace (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp35)))
private theorem fact1115 : LocallyConnectedSpace (sp9) :=
  propLogic3 _ _ fact1114 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp9)))
private theorem fact1116 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic31 _ _ _ fact1115 fact1094 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp9)))
private theorem fact1117 : ¬(Finite (sp9)) :=
  propLogic50 _ _ fact357 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1118 : ¬(SecondCountableTopology (sp9)) :=
  propLogic50 _ _ fact360 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1119 : BaireSpace (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1120 : T0Space (sp9) :=
  propLogic45 _ _ fact362 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1121 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic14 _ _ fact363 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1122 : ¬(T1Space (sp28)) :=
  have _h2322 : Nonempty (sp52) := condition389
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1123 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2325 : Nonempty (sp52) := condition389
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1124 : ¬(T2Space (sp28)) :=
  have _h2328 : Nonempty (sp52) := condition389
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1125 : TopologyByExample.DSpace (sp28) :=
  propLogic18 _ _ fact367 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1126 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic18 _ _ fact368 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1127 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic14 _ _ fact369 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1128 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic13 _ _ fact370 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1129 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic24 _ _ _ fact371 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1130 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic14 _ _ fact372 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1131 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic14 _ _ fact373 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1132 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic14 _ _ fact374 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1133 : ¬(CompactSpace (sp28)) :=
  propLogic14 _ _ fact375 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1134 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic14 _ _ fact376 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1135 : ¬(PrespectralSpace (sp28)) :=
  propLogic14 _ _ fact377 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1136 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic18 _ _ fact378 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1137 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic14 _ _ fact379 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1138 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2357 : Nonempty (sp52) := condition389
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1139 : ¬(Finite (sp28)) :=
  propLogic14 _ _ fact381 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1140 : Countable (sp28) :=
  propLogic18 _ _ fact382 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1141 : ¬(FirstCountableTopology (sp28)) :=
  propLogic14 _ _ fact383 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1142 : ¬(SecondCountableTopology (sp28)) :=
  propLogic14 _ _ fact384 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1143 : BaireSpace (sp28) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1144 : T0Space (sp28) :=
  propLogic18 _ _ fact386 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1145 : TopologyByExample.TDSpace (sp56) :=
  propLogic45 _ _ Shared03.fact553 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1146 : TopologyByExample.PathPreconnectedSpace (sp56) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp66)))
private theorem fact1147 : PreconnectedSpace (sp56) :=
  propLogic3 _ _ fact1146 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp56)))
private theorem fact1148 : TopologyByExample.HasIsolatedPoint (sp56) :=
  propLogic15 _ («conditional_rule.closed-extension-isolated-point» (X := (sp66)))
private theorem fact1149 : ¬(Finite (sp56)) :=
  propLogic50 _ _ Shared03.fact529 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1150 : ¬(Subsingleton (sp56)) :=
  propLogic1 _ _ fact1149 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp56)))
private theorem fact1151 : ¬(T1Space (sp56)) :=
  propLogic71 _ _ _ _ fact1147 fact1148 fact1150 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp56)))
private theorem fact1152 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp56)) :=
  propLogic1 _ _ fact1151 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp56)))
private theorem fact1153 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic0 _ _ fact1152 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp56)))
private theorem fact1154 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic50 _ _ Shared03.fact558 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1155 : ¬(T2Space (sp56)) :=
  propLogic1 _ _ fact1154 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp56)))
private theorem fact1156 : TopologyByExample.DSpace (sp56) :=
  propLogic45 _ _ Shared03.fact527 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1157 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic45 _ _ Shared03.fact523 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1158 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic22 _ _ Shared03.fact493 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1159 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic98 _ _ _ Shared03.fact554 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1160 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic50 _ _ Shared03.fact497 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1161 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic50 _ _ Shared03.fact496 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1162 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic50 _ _ Shared03.fact524 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1163 : ¬(CompactSpace (sp56)) :=
  propLogic50 _ _ Shared03.fact504 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1164 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic50 _ _ Shared03.fact495 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1165 : ¬(PrespectralSpace (sp56)) :=
  propLogic50 _ _ Shared03.fact516 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1166 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic45 _ _ Shared03.fact513 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1167 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic50 _ _ Shared03.fact546 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1168 : ¬(SecondCountableTopology (sp56)) :=
  propLogic50 _ _ Shared03.fact556 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1169 : ¬(IndiscreteTopology (sp56)) :=
  propLogic0 _ _ fact1168 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp56)))
private theorem fact1170 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic31 _ _ _ fact1147 fact1169 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp56)))
private theorem fact1171 : Countable (sp56) :=
  propLogic45 _ _ Shared03.fact500 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1172 : ¬(FirstCountableTopology (sp56)) :=
  propLogic50 _ _ Shared03.fact533 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1173 : BaireSpace (sp56) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1174 : T0Space (sp56) :=
  propLogic45 _ _ Shared03.fact561 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1175 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic50 _ _ fact387 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact1176 : ¬(T1Space (sp7)) :=
  propLogic1 _ _ fact1175 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp7)))
private theorem fact1177 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic1 _ _ fact1176 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp7)))
private theorem fact1178 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic0 _ _ fact1177 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp7)))
private theorem fact1179 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp32)))
private theorem fact1180 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp32)) :=
  have _h2444 : Nonempty (sp52) := condition389
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp52)))
private theorem fact1181 : ¬(TopologyByExample.ArcConnectedSpace (sp7)) :=
  propLogic22 _ _ fact1180 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp32)))
private theorem fact1182 : ¬(T2Space (sp7)) :=
  propLogic33 _ _ _ fact1179 fact1181 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp7)))
private theorem fact1183 : TopologyByExample.DSpace (sp7) :=
  propLogic45 _ _ fact393 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1184 : TopologyByExample.WellFilteredSpace (sp7) :=
  propLogic45 _ _ fact394 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1185 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic50 _ _ fact395 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1186 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic22 _ _ fact396 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1187 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic98 _ _ _ fact397 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1188 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic50 _ _ fact398 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1189 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic50 _ _ fact399 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1190 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic50 _ _ fact400 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1191 : CompactSpace (sp7) :=
  propLogic45 _ _ fact401 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1192 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic50 _ _ fact402 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1193 : ¬(PrespectralSpace (sp7)) :=
  propLogic50 _ _ fact403 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1194 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic45 _ _ fact404 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1195 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic50 _ _ fact405 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1196 : LocallyPathConnectedSpace (sp7) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp32)))
private theorem fact1197 : LocallyConnectedSpace (sp7) :=
  propLogic3 _ _ fact1196 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp7)))
private theorem fact1198 : CountablyCompactSpace (sp32) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp52)))
private theorem fact1199 : CountablyCompactSpace (sp7) :=
  propLogic45 _ _ fact1198 («conditional_rule.closed-extension-countably-compact» (X := (sp32)))
private theorem fact1200 : ¬(FirstCountableTopology (sp7)) :=
  propLogic50 _ _ fact409 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1201 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic31 _ _ _ fact1199 fact1200 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp7)))
private theorem fact1202 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic31 _ _ _ fact1197 fact1201 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp7)))
private theorem fact1203 : ¬(Finite (sp7)) :=
  propLogic50 _ _ fact407 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1204 : Countable (sp7) :=
  propLogic45 _ _ fact408 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1205 : ¬(SecondCountableTopology (sp7)) :=
  propLogic50 _ _ fact410 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1206 : BaireSpace (sp7) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1207 : T0Space (sp7) :=
  propLogic45 _ _ fact412 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1208 : TopologyByExample.TDSpace (sp36) :=
  propLogic45 _ _ Shared03.fact560 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1209 : Countable (sp36) :=
  propLogic45 _ _ Shared03.fact526 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1210 : TopologyByExample.UltraconnectedSpace (sp57) :=
  propLogic15 _ («conditional_rule.open-extension-ultraconnected» (X := (sp66)))
private theorem fact1211 : TopologyByExample.UltraconnectedSpace (sp36) :=
  propLogic45 _ _ fact1210 («conditional_rule.closed-extension-ultraconnected» (X := (sp57)))
private theorem fact1212 : NormalSpace (sp36) :=
  propLogic3 _ _ fact1211 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp36)))
private theorem fact1213 : CountablyCompactSpace (sp57) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp66)))
private theorem fact1214 : CountablyCompactSpace (sp36) :=
  propLogic45 _ _ fact1213 («conditional_rule.closed-extension-countably-compact» (X := (sp57)))
private theorem fact1215 : ¬(FirstCountableTopology (sp36)) :=
  propLogic50 _ _ Shared03.fact534 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1216 : ¬(PerfectlyNormalSpace (sp36)) :=
  propLogic31 _ _ _ fact1214 fact1215 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp36)))
private theorem fact1217 : ¬(T1Space (sp36)) :=
  propLogic71 _ _ _ _ fact1209 fact1212 fact1216 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp36)))
private theorem fact1218 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp36)) :=
  propLogic1 _ _ fact1217 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp36)))
private theorem fact1219 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic0 _ _ fact1218 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp36)))
private theorem fact1220 : TopologyByExample.PathPreconnectedSpace (sp36) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp57)))
private theorem fact1221 : TopologyByExample.PathPreconnectedSpace (sp57) :=
  propLogic15 _ («conditional_rule.open-extension-path-connected» (X := (sp66)))
private theorem fact1222 : ¬(Subsingleton (sp57)) :=
  propLogic1 _ _ Shared03.fact530 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp57)))
private theorem fact1223 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp57)) :=
  propLogic6 _ _ _ fact1221 fact1222 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp57)))
private theorem fact1224 : ¬(TopologyByExample.ArcConnectedSpace (sp36)) :=
  propLogic22 _ _ fact1223 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp57)))
private theorem fact1225 : ¬(T2Space (sp36)) :=
  propLogic33 _ _ _ fact1220 fact1224 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp36)))
private theorem fact1226 : TopologyByExample.DSpace (sp36) :=
  propLogic45 _ _ Shared03.fact528 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1227 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic45 _ _ Shared03.fact564 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1228 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic50 _ _ Shared03.fact559 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1229 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic22 _ _ Shared03.fact494 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1230 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic98 _ _ _ Shared03.fact555 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1231 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic50 _ _ Shared03.fact498 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1232 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic50 _ _ Shared03.fact510 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1233 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic50 _ _ Shared03.fact525 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1234 : CompactSpace (sp36) :=
  propLogic45 _ _ Shared03.fact515 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1235 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic50 _ _ Shared03.fact540 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1236 : ¬(PrespectralSpace (sp36)) :=
  propLogic50 _ _ Shared03.fact517 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1237 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic45 _ _ Shared03.fact514 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1238 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic50 _ _ Shared03.fact547 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1239 : LocallyPathConnectedSpace (sp36) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp57)))
private theorem fact1240 : LocallyConnectedSpace (sp36) :=
  propLogic3 _ _ fact1239 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp36)))
private theorem fact1241 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic31 _ _ _ fact1240 fact1216 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp36)))
private theorem fact1242 : ¬(Finite (sp36)) :=
  propLogic50 _ _ Shared03.fact530 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1243 : ¬(SecondCountableTopology (sp36)) :=
  propLogic50 _ _ Shared03.fact557 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1244 : BaireSpace (sp36) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1245 : T0Space (sp36) :=
  propLogic45 _ _ Shared03.fact562 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1246 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic12 _ _ _ Shared00.fact963 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1247 : ¬(T1Space (sp27)) :=
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1248 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic20 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1249 : ¬(T2Space (sp27)) :=
  propLogic20 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1250 : TopologyByExample.DSpace (sp27) :=
  propLogic17 _ _ _ Shared00.fact185 Shared00.fact947 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1251 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic17 _ _ _ Shared00.fact223 Shared00.fact970 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1252 : TopologyByExample.SoberSpace (sp27) :=
  propLogic17 _ _ _ Shared00.fact209 Shared00.fact962 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1253 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic12 _ _ _ Shared00.fact922 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1254 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic12 _ _ _ Shared00.fact959 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1255 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic12 _ _ _ Shared00.fact925 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1256 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic12 _ _ _ Shared00.fact932 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1257 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic17 _ _ _ Shared00.fact182 Shared00.fact940 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1258 : CompactSpace (sp27) :=
  propLogic17 _ _ _ Shared00.fact173 Shared00.fact936 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1259 : LocallyCompactSpace (sp27) :=
  propLogic17 _ _ _ Shared00.fact198 Shared00.fact955 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1260 : ¬(PrespectralSpace (sp27)) :=
  propLogic12 _ _ _ Shared00.fact937 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1261 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic12 _ _ _ Shared00.fact934 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1262 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1263 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic20 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1264 : ¬(Finite (sp27)) :=
  propLogic20 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1265 : ¬(Countable (sp27)) :=
  propLogic20 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1266 : FirstCountableTopology (sp27) :=
  propLogic17 _ _ _ Shared01.fact491 Shared00.fact952 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1267 : ¬(SecondCountableTopology (sp27)) :=
  propLogic20 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1268 : BaireSpace (sp27) :=
  propLogic17 _ _ _ Shared00.fact166 Shared00.fact927 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1269 : T0Space (sp27) :=
  propLogic17 _ _ _ Shared01.fact528 Shared00.fact965 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1270 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic12 _ _ _ Shared00.fact1295 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1271 : ¬(T1Space (sp3)) :=
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1272 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic20 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1273 : ¬(T2Space (sp3)) :=
  propLogic20 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1274 : TopologyByExample.DSpace (sp3) :=
  propLogic17 _ _ _ Shared00.fact185 Shared00.fact1289 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1275 : TopologyByExample.WellFilteredSpace (sp3) :=
  propLogic17 _ _ _ Shared00.fact223 Shared00.fact1298 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1276 : TopologyByExample.SoberSpace (sp3) :=
  propLogic17 _ _ _ Shared00.fact209 Shared00.fact1294 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1277 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic12 _ _ _ Shared00.fact1280 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1278 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic17 _ _ _ Shared01.fact505 Shared00.fact1292 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1279 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic12 _ _ _ Shared00.fact1281 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1280 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic12 _ _ _ Shared00.fact1283 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1281 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic17 _ _ _ Shared00.fact182 Shared00.fact1287 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1282 : CompactSpace (sp3) :=
  propLogic17 _ _ _ Shared00.fact173 Shared00.fact1285 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1283 : LocallyCompactSpace (sp3) :=
  propLogic17 _ _ _ Shared00.fact198 Shared00.fact1291 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1284 : ¬(PrespectralSpace (sp3)) :=
  propLogic12 _ _ _ Shared00.fact1286 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1285 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic12 _ _ _ Shared00.fact1284 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1286 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1287 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic20 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1288 : ¬(Finite (sp3)) :=
  propLogic20 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1289 : ¬(Countable (sp3)) :=
  propLogic20 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1290 : FirstCountableTopology (sp3) :=
  propLogic17 _ _ _ Shared01.fact491 Shared00.fact1290 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1291 : ¬(SecondCountableTopology (sp3)) :=
  propLogic20 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1292 : BaireSpace (sp3) :=
  propLogic17 _ _ _ Shared00.fact166 Shared00.fact1282 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1293 : T0Space (sp3) :=
  propLogic17 _ _ _ Shared01.fact528 Shared00.fact1296 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
private theorem fact1294 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic12 _ _ _ Shared00.fact918 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1295 : ¬(T1Space (sp22)) :=
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1296 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic20 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1297 : ¬(T2Space (sp22)) :=
  propLogic20 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1298 : TopologyByExample.DSpace (sp22) :=
  propLogic17 _ _ _ Shared00.fact185 Shared03.fact1261 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1299 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic17 _ _ _ Shared00.fact223 Shared00.fact920 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1300 : TopologyByExample.SoberSpace (sp22) :=
  propLogic17 _ _ _ Shared00.fact209 Shared00.fact916 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1301 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic12 _ _ _ Shared00.fact886 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1302 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic17 _ _ _ Shared01.fact505 Shared03.fact1262 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1303 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic12 _ _ _ Shared00.fact889 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1304 : TopologyByExample.CSpace (sp22) :=
  propLogic17 _ _ _ Shared00.fact169 Shared03.fact1260 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1305 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic17 _ _ _ Shared00.fact182 Shared00.fact905 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1306 : CompactSpace (sp22) :=
  propLogic17 _ _ _ Shared00.fact173 Shared03.fact1251 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1307 : LocallyCompactSpace (sp22) :=
  propLogic17 _ _ _ Shared00.fact198 Shared00.fact910 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1308 : ¬(PrespectralSpace (sp22)) :=
  propLogic12 _ _ _ Shared00.fact903 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1309 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic12 _ _ _ Shared03.fact1245 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1310 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1311 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic20 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1312 : ¬(Finite (sp22)) :=
  propLogic20 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1313 : ¬(Countable (sp22)) :=
  propLogic20 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1314 : FirstCountableTopology (sp22) :=
  propLogic17 _ _ _ Shared01.fact491 Shared03.fact1257 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1315 : ¬(SecondCountableTopology (sp22)) :=
  propLogic20 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1316 : BaireSpace (sp22) :=
  propLogic17 _ _ _ Shared00.fact166 Shared03.fact1243 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1317 : T0Space (sp22) :=
  propLogic17 _ _ _ Shared01.fact528 Shared03.fact1271 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
private theorem fact1318 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic14 _ _ fact461 («conditional_rule.closed-extension-t-d» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1319 : Nonempty (sp46) := by
  have h2723 : Nonempty (sp64) := condition482
  let : Nonempty (sp64) := h2723
  have h2724 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2724
  have h2722 : Nonempty (sp46) := inferInstance
  exact h2722
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1320 : Nonempty (sp6) := by
  have h2725 : Nonempty (sp46) := condition1319
  let : Nonempty (sp46) := h2725
  have h2721 : Nonempty (sp6) := inferInstance
  exact h2721
private theorem fact1321 : ¬(T1Space (sp0)) :=
  have _h2726 : Nonempty (sp6) := condition1320
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp6)))
private theorem fact1322 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2729 : Nonempty (sp6) := condition1320
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp6)))
private theorem fact1323 : ¬(T2Space (sp0)) :=
  have _h2732 : Nonempty (sp6) := condition1320
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp6)))
private theorem fact1324 : TopologyByExample.DSpace (sp0) :=
  propLogic18 _ _ fact466 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1325 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic14 _ _ fact467 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1326 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic14 _ _ fact468 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1327 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic13 _ _ fact469 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1328 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic24 _ _ _ fact470 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1329 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic14 _ _ fact471 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1330 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic14 _ _ fact472 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1331 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic18 _ _ fact474 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1332 : CompactSpace (sp0) :=
  propLogic18 _ _ fact476 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1333 : LocallyCompactSpace (sp0) :=
  propLogic18 _ _ fact478 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1334 : PrespectralSpace (sp0) :=
  propLogic18 _ _ fact480 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1335 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic14 _ _ fact485 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1336 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic14 _ _ fact487 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1337 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2761 : Nonempty (sp6) := condition1320
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact1338 : ¬(Finite (sp0)) :=
  propLogic14 _ _ fact489 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1339 : ¬(Countable (sp0)) :=
  propLogic14 _ _ fact491 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1340 : FirstCountableTopology (sp0) :=
  propLogic18 _ _ fact493 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1341 : ¬(SecondCountableTopology (sp0)) :=
  propLogic14 _ _ fact495 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1342 : BaireSpace (sp0) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1343 : T0Space (sp0) :=
  propLogic18 _ _ fact498 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1344 : TopologyByExample.TDSpace (sp8) :=
  propLogic18 _ _ fact499 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1345 : Nonempty (sp33) := by
  have h2779 : Nonempty (sp64) := condition482
  let : Nonempty (sp64) := h2779
  have h2778 : Nonempty (sp33) := inferInstance
  exact h2778
private theorem fact1346 : ¬(T1Space (sp8)) :=
  have _h2780 : Nonempty (sp33) := condition1345
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1347 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2783 : Nonempty (sp33) := condition1345
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1348 : ¬(T2Space (sp8)) :=
  have _h2786 : Nonempty (sp33) := condition1345
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1349 : TopologyByExample.DSpace (sp8) :=
  propLogic18 _ _ fact503 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1350 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic14 _ _ fact504 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1351 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic14 _ _ fact505 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1352 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic13 _ _ fact506 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1353 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic24 _ _ _ fact507 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1354 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic14 _ _ fact508 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1355 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic14 _ _ fact509 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1356 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic18 _ _ fact510 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1357 : CompactSpace (sp8) :=
  propLogic18 _ _ fact511 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1358 : LocallyCompactSpace (sp8) :=
  propLogic18 _ _ fact512 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1359 : PrespectralSpace (sp8) :=
  propLogic18 _ _ fact513 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1360 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic14 _ _ fact514 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1361 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic14 _ _ fact515 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1362 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2815 : Nonempty (sp33) := condition1345
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1363 : ¬(Finite (sp8)) :=
  propLogic14 _ _ fact517 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1364 : ¬(Countable (sp8)) :=
  propLogic14 _ _ fact518 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1365 : FirstCountableTopology (sp8) :=
  propLogic18 _ _ fact519 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1366 : ¬(SecondCountableTopology (sp8)) :=
  propLogic14 _ _ fact520 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1367 : BaireSpace (sp8) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1368 : T0Space (sp8) :=
  propLogic18 _ _ fact522 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1369 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic77 _ _ _ Shared03.fact687 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1370 : ¬(T1Space (sp19)) :=
  propLogic79 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1371 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic79 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1372 : ¬(T2Space (sp19)) :=
  propLogic79 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1373 : TopologyByExample.DSpace (sp19) :=
  propLogic78 _ _ _ Shared00.fact185 Shared03.fact679 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1374 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic78 _ _ _ Shared00.fact223 Shared03.fact690 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1375 : TopologyByExample.SoberSpace (sp19) :=
  propLogic78 _ _ _ Shared00.fact209 Shared03.fact686 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1376 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic77 _ _ _ Shared03.fact660 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1377 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic77 _ _ _ Shared03.fact685 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1378 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic77 _ _ _ Shared03.fact663 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1379 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic77 _ _ _ Shared03.fact670 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1380 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic78 _ _ _ Shared00.fact182 Shared03.fact677 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1381 : CompactSpace (sp19) :=
  propLogic78 _ _ _ Shared00.fact173 Shared03.fact674 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1382 : LocallyCompactSpace (sp19) :=
  propLogic78 _ _ _ Shared00.fact198 Shared03.fact683 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1383 : PrespectralSpace (sp19) :=
  propLogic78 _ _ _ Shared00.fact177 Shared03.fact675 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1384 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic77 _ _ _ Shared03.fact672 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1385 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1386 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic79 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1387 : ¬(Finite (sp19)) :=
  propLogic79 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1388 : ¬(Countable (sp19)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1389 : FirstCountableTopology (sp19) :=
  propLogic78 _ _ _ Shared01.fact491 Shared03.fact682 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1390 : ¬(SecondCountableTopology (sp19)) :=
  propLogic79 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1391 : BaireSpace (sp19) :=
  propLogic78 _ _ _ Shared00.fact166 Shared03.fact669 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1392 : T0Space (sp19) :=
  propLogic78 _ _ _ Shared01.fact528 Shared03.fact689 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1393 : TopologyByExample.TDSpace (sp46) :=
  propLogic27 _ _ _ Shared00.fact215 Shared02.fact67 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1394 : ¬(T1Space (sp46)) :=
  have _h2880 : Nonempty (sp64) := condition482
  have _h2881 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.product-t1» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1395 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h2884 : Nonempty (sp64) := condition482
  have _h2885 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic69 _ _ _ Shared02.fact64 («conditional_rule.product-kc-space-factors» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1396 : ¬(T2Space (sp46)) :=
  have _h2888 : Nonempty (sp64) := condition482
  have _h2889 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared02.fact69 («conditional_rule.product-t2» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1397 : TopologyByExample.SoberSpace (sp46) :=
  propLogic27 _ _ _ Shared00.fact209 Shared03.fact666 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1398 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic4 _ _ fact1397 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp46)))
private theorem fact1399 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h2896 : Nonempty (sp64) := condition482
  have _h2897 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared03.fact658 («conditional_rule.product-alexandrov» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1400 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h2900 : Nonempty (sp64) := condition482
  have _h2901 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic70 _ _ _ _ _ Shared03.fact684 («conditional_rule.product-scott-transfers» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1401 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h2904 : Nonempty (sp64) := condition482
  have _h2905 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared03.fact662 («conditional_rule.product-b-space» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1402 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h2908 : Nonempty (sp64) := condition482
  have _h2909 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared03.fact661 («conditional_rule.product-c-space» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1403 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h2912 : Nonempty (sp64) := condition482
  have _h2913 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared03.fact656 («conditional_rule.product-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1404 : ¬(Finite (sp46)) :=
  have _h2916 : Nonempty (sp64) := condition482
  have _h2917 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic12 _ _ _ Shared02.fact61 («conditional_rule.product-finite» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1405 : BaireSpace (sp46) :=
  have _h2920 : Nonempty (sp64) := condition482
  have _h2921 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition483
  propLogic65 _ _ _ _ _ _ _ Shared00.fact166 Shared03.fact665 Shared03.fact667 («conditional_rule.product-baire-transfers» (X := (sp64)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1406 : ¬(T1Space (sp43)) :=
  have _h2925 : Nonempty (sp64) := condition482
  have _h2926 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.product-t1» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1407 : ¬(T1Space (sp12)) :=
  propLogic77 _ _ _ fact1406 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1408 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h2931 : Nonempty (sp64) := condition482
  have _h2932 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic100 _ _ _ Shared00.fact197 («conditional_rule.product-kc-space-factors» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1409 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic77 _ _ _ fact1408 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1410 : ¬(T2Space (sp43)) :=
  have _h2937 : Nonempty (sp64) := condition482
  have _h2938 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic20 _ _ _ Shared00.fact219 («conditional_rule.product-t2» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1411 : ¬(T2Space (sp12)) :=
  propLogic77 _ _ _ fact1410 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1412 : TopologyByExample.DSpace (sp12) :=
  propLogic78 _ _ _ Shared01.fact1206 fact534 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1413 : TopologyByExample.SoberSpace (sp43) :=
  propLogic27 _ _ _ Shared00.fact209 Shared03.fact454 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1414 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic4 _ _ fact1413 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp43)))
private theorem fact1415 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic78 _ _ _ Shared03.fact756 fact1414 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1416 : TopologyByExample.SoberSpace (sp12) :=
  propLogic78 _ _ _ Shared03.fact755 fact1413 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1417 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h2953 : Nonempty (sp64) := condition482
  have _h2954 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic20 _ _ _ Shared00.fact230 («conditional_rule.product-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1418 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic77 _ _ _ fact1417 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1419 : ¬(Finite (sp43)) :=
  have _h2959 : Nonempty (sp64) := condition482
  have _h2960 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic20 _ _ _ Shared00.fact187 («conditional_rule.product-finite» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1420 : ¬(Finite (sp12)) :=
  propLogic77 _ _ _ fact1419 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1421 : BaireSpace (sp43) :=
  have _h2965 : Nonempty (sp64) := condition482
  have _h2966 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition554
  propLogic65 _ _ _ _ _ _ _ Shared00.fact166 Shared03.fact445 Shared03.fact460 («conditional_rule.product-baire-transfers» (X := (sp64)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1422 : BaireSpace (sp12) :=
  propLogic78 _ _ _ Shared03.fact1280 fact1421 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1423 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic12 _ _ _ Shared02.fact194 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1424 : ¬(T1Space (sp25)) :=
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1425 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic20 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1426 : ¬(T2Space (sp25)) :=
  propLogic20 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1427 : TopologyByExample.DSpace (sp25) :=
  propLogic17 _ _ _ Shared00.fact185 Shared02.fact470 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1428 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic17 _ _ _ Shared00.fact223 Shared02.fact507 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1429 : TopologyByExample.SoberSpace (sp25) :=
  propLogic17 _ _ _ Shared00.fact209 Shared02.fact506 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1430 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic12 _ _ _ Shared02.fact822 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1431 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic17 _ _ _ Shared01.fact505 Shared02.fact837 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1432 : TopologyByExample.BSpace (sp25) :=
  propLogic17 _ _ _ Shared00.fact159 Shared02.fact823 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1433 : TopologyByExample.CSpace (sp25) :=
  propLogic17 _ _ _ Shared00.fact169 Shared02.fact827 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1434 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic17 _ _ _ Shared00.fact182 Shared02.fact140 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1435 : CompactSpace (sp25) :=
  propLogic17 _ _ _ Shared00.fact173 Shared02.fact125 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1436 : LocallyCompactSpace (sp25) :=
  propLogic17 _ _ _ Shared00.fact198 Shared02.fact172 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1437 : PrespectralSpace (sp25) :=
  propLogic17 _ _ _ Shared00.fact177 Shared02.fact829 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1438 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic12 _ _ _ Shared02.fact119 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1439 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1440 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic20 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1441 : ¬(Finite (sp25)) :=
  propLogic20 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1442 : ¬(Countable (sp25)) :=
  propLogic20 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1443 : FirstCountableTopology (sp25) :=
  propLogic17 _ _ _ Shared01.fact491 Shared02.fact834 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1444 : ¬(SecondCountableTopology (sp25)) :=
  propLogic20 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1445 : BaireSpace (sp25) :=
  propLogic17 _ _ _ Shared00.fact166 Shared02.fact826 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1446 : T0Space (sp25) :=
  propLogic17 _ _ _ Shared01.fact528 Shared02.fact200 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1447 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic12 _ _ _ Shared01.fact1213 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1448 : ¬(T1Space (sp14)) :=
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1449 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic20 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1450 : ¬(T2Space (sp14)) :=
  propLogic20 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1451 : TopologyByExample.DSpace (sp14) :=
  propLogic17 _ _ _ Shared00.fact185 Shared01.fact1207 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1452 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic17 _ _ _ Shared00.fact223 Shared01.fact1216 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1453 : TopologyByExample.SoberSpace (sp14) :=
  propLogic17 _ _ _ Shared00.fact209 Shared01.fact1212 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1454 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic12 _ _ _ Shared01.fact1189 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1455 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic17 _ _ _ Shared01.fact505 Shared01.fact1210 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1456 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic12 _ _ _ Shared01.fact1192 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1457 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic12 _ _ _ Shared01.fact1194 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1458 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic17 _ _ _ Shared00.fact182 Shared01.fact1205 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1459 : CompactSpace (sp14) :=
  propLogic17 _ _ _ Shared00.fact173 Shared01.fact1198 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1460 : LocallyCompactSpace (sp14) :=
  propLogic17 _ _ _ Shared00.fact198 Shared01.fact1209 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1461 : ¬(PrespectralSpace (sp14)) :=
  propLogic12 _ _ _ Shared01.fact1200 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1462 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic17 _ _ _ Shared01.fact474 Shared01.fact1195 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1463 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1464 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic20 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1465 : ¬(Finite (sp14)) :=
  propLogic20 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1466 : ¬(Countable (sp14)) :=
  propLogic20 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1467 : FirstCountableTopology (sp14) :=
  propLogic17 _ _ _ Shared01.fact491 Shared01.fact1208 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1468 : ¬(SecondCountableTopology (sp14)) :=
  propLogic20 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1469 : BaireSpace (sp14) :=
  propLogic17 _ _ _ Shared00.fact166 Shared01.fact1193 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1470 : T0Space (sp14) :=
  propLogic17 _ _ _ Shared01.fact528 Shared01.fact1214 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1471 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic26 _ _ _ Shared02.fact1158 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1472 : ¬(T1Space (sp45)) :=
  propLogic11 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1473 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic11 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1474 : ¬(T2Space (sp45)) :=
  propLogic11 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1475 : TopologyByExample.DSpace (sp45) :=
  propLogic76 _ _ _ Shared00.fact185 Shared03.fact1186 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1476 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic76 _ _ _ Shared00.fact223 Shared03.fact1188 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1477 : TopologyByExample.SoberSpace (sp45) :=
  propLogic76 _ _ _ Shared00.fact209 Shared03.fact1187 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1478 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic26 _ _ _ Shared02.fact1152 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1479 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic76 _ _ _ Shared01.fact505 Shared03.fact1196 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1480 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic26 _ _ _ Shared02.fact1154 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1481 : TopologyByExample.CSpace (sp45) :=
  propLogic76 _ _ _ Shared00.fact169 Shared03.fact1184 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1482 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic76 _ _ _ Shared00.fact182 Shared02.fact1157 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1483 : CompactSpace (sp45) :=
  propLogic76 _ _ _ Shared00.fact173 Shared03.fact1250 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1484 : LocallyCompactSpace (sp45) :=
  propLogic76 _ _ _ Shared00.fact198 Shared03.fact1185 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1485 : ¬(PrespectralSpace (sp45)) :=
  propLogic26 _ _ _ Shared02.fact1153 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1486 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic76 _ _ _ Shared01.fact474 Shared03.fact1191 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1487 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic11 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1488 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic11 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1489 : ¬(Finite (sp45)) :=
  propLogic11 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1490 : ¬(Countable (sp45)) :=
  propLogic11 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1491 : FirstCountableTopology (sp45) :=
  propLogic76 _ _ _ Shared01.fact491 Shared03.fact1194 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1492 : ¬(SecondCountableTopology (sp45)) :=
  propLogic11 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1493 : BaireSpace (sp45) :=
  propLogic76 _ _ _ Shared00.fact166 Shared03.fact1189 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1494 : T0Space (sp45) :=
  propLogic76 _ _ _ Shared01.fact528 Shared03.fact1199 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1495 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic77 _ _ _ Shared03.fact771 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1496 : ¬(T1Space (sp10)) :=
  propLogic79 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1497 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic79 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1498 : ¬(T2Space (sp10)) :=
  propLogic79 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1499 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic77 _ _ _ Shared03.fact766 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1500 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic77 _ _ _ Shared03.fact773 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1501 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic77 _ _ _ Shared03.fact770 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1502 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic77 _ _ _ Shared03.fact748 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1503 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic77 _ _ _ Shared03.fact769 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1504 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic77 _ _ _ Shared03.fact751 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1505 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic77 _ _ _ Shared03.fact758 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1506 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic78 _ _ _ Shared00.fact182 Shared03.fact765 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1507 : CompactSpace (sp10) :=
  propLogic78 _ _ _ Shared00.fact173 Shared03.fact762 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1508 : LocallyCompactSpace (sp10) :=
  propLogic78 _ _ _ Shared00.fact198 Shared03.fact768 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1509 : PrespectralSpace (sp10) :=
  propLogic78 _ _ _ Shared00.fact177 Shared03.fact763 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1510 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic78 _ _ _ Shared01.fact474 Shared03.fact760 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1511 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1512 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic79 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1513 : ¬(Finite (sp10)) :=
  propLogic79 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1514 : ¬(Countable (sp10)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1515 : FirstCountableTopology (sp10) :=
  propLogic78 _ _ _ Shared01.fact491 Shared03.fact767 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1516 : ¬(SecondCountableTopology (sp10)) :=
  propLogic79 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1517 : BaireSpace (sp10) :=
  propLogic78 _ _ _ Shared00.fact166 Shared03.fact757 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1518 : T0Space (sp10) :=
  propLogic78 _ _ _ Shared01.fact528 Shared03.fact772 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1519 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic14 _ _ fact709 («conditional_rule.closed-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1520 : Nonempty (sp37) := by
  have h3165 : Nonempty (sp64) := condition482
  let : Nonempty (sp64) := h3165
  have h3164 : Nonempty (sp37) := inferInstance
  exact h3164
private theorem fact1521 : ¬(T1Space (sp11)) :=
  have _h3166 : Nonempty (sp37) := condition1520
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1522 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h3169 : Nonempty (sp37) := condition1520
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1523 : ¬(T2Space (sp11)) :=
  have _h3172 : Nonempty (sp37) := condition1520
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1524 : TopologyByExample.DSpace (sp11) :=
  propLogic18 _ _ fact713 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1525 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic14 _ _ fact714 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1526 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic14 _ _ fact715 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1527 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic13 _ _ fact716 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1528 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic24 _ _ _ fact717 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1529 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic14 _ _ fact718 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1530 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic14 _ _ fact719 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1531 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic18 _ _ fact720 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1532 : CompactSpace (sp11) :=
  propLogic18 _ _ fact721 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1533 : LocallyCompactSpace (sp11) :=
  propLogic18 _ _ fact722 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1534 : PrespectralSpace (sp11) :=
  propLogic18 _ _ fact723 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1535 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic18 _ _ fact724 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1536 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic14 _ _ fact725 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1537 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h3201 : Nonempty (sp37) := condition1520
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1538 : ¬(Finite (sp11)) :=
  propLogic14 _ _ fact727 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1539 : ¬(Countable (sp11)) :=
  propLogic14 _ _ fact728 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1540 : FirstCountableTopology (sp11) :=
  propLogic18 _ _ fact729 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1541 : ¬(SecondCountableTopology (sp11)) :=
  propLogic14 _ _ fact730 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1542 : BaireSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1543 : T0Space (sp11) :=
  propLogic18 _ _ fact732 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1544 : TopologyByExample.TDSpace (sp39) :=
  propLogic18 _ _ fact733 («conditional_rule.closed-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1545 : Nonempty (sp58) := by
  have h3219 : Nonempty (sp64) := condition482
  let : Nonempty (sp64) := h3219
  have h3218 : Nonempty (sp58) := inferInstance
  exact h3218
private theorem fact1546 : ¬(T1Space (sp39)) :=
  have _h3220 : Nonempty (sp58) := condition1545
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1547 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h3223 : Nonempty (sp58) := condition1545
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1548 : ¬(T2Space (sp39)) :=
  have _h3226 : Nonempty (sp58) := condition1545
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1549 : TopologyByExample.DSpace (sp39) :=
  propLogic18 _ _ fact737 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1550 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic14 _ _ fact738 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1551 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic14 _ _ fact739 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1552 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic13 _ _ fact740 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1553 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic24 _ _ _ fact741 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1554 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic14 _ _ fact742 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1555 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic14 _ _ fact743 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1556 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic18 _ _ fact744 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1557 : CompactSpace (sp39) :=
  propLogic18 _ _ fact745 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1558 : LocallyCompactSpace (sp39) :=
  propLogic18 _ _ fact746 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1559 : PrespectralSpace (sp39) :=
  propLogic18 _ _ fact747 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1560 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic18 _ _ fact748 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1561 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic14 _ _ fact749 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1562 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h3255 : Nonempty (sp58) := condition1545
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1563 : ¬(Finite (sp39)) :=
  propLogic14 _ _ fact751 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1564 : ¬(Countable (sp39)) :=
  propLogic14 _ _ fact752 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1565 : FirstCountableTopology (sp39) :=
  propLogic18 _ _ fact753 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1566 : ¬(SecondCountableTopology (sp39)) :=
  propLogic14 _ _ fact754 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1567 : BaireSpace (sp39) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1568 : T0Space (sp39) :=
  propLogic18 _ _ fact756 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1569 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic12 _ _ _ Shared00.fact1274 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1570 : ¬(T1Space (sp17)) :=
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1571 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic20 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1572 : ¬(T2Space (sp17)) :=
  propLogic20 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1573 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic12 _ _ _ Shared03.fact1289 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1574 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic12 _ _ _ Shared03.fact1309 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1575 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic12 _ _ _ Shared03.fact1305 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1576 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic12 _ _ _ Shared00.fact1255 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1577 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic17 _ _ _ Shared01.fact505 Shared03.fact1296 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1578 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic12 _ _ _ Shared00.fact1256 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1579 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic12 _ _ _ Shared00.fact1258 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1580 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic17 _ _ _ Shared00.fact182 Shared00.fact1265 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1581 : CompactSpace (sp17) :=
  propLogic17 _ _ _ Shared00.fact173 Shared03.fact1348 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1582 : LocallyCompactSpace (sp17) :=
  propLogic17 _ _ _ Shared00.fact198 Shared00.fact1270 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1583 : PrespectralSpace (sp17) :=
  propLogic17 _ _ _ Shared00.fact177 Shared00.fact1264 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1584 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic17 _ _ _ Shared01.fact474 Shared03.fact1286 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1585 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1586 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic20 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1587 : ¬(Finite (sp17)) :=
  propLogic20 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1588 : ¬(Countable (sp17)) :=
  propLogic20 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1589 : FirstCountableTopology (sp17) :=
  propLogic17 _ _ _ Shared01.fact491 Shared03.fact1293 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1590 : ¬(SecondCountableTopology (sp17)) :=
  propLogic20 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1591 : BaireSpace (sp17) :=
  propLogic17 _ _ _ Shared00.fact166 Shared03.fact1282 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1592 : T0Space (sp17) :=
  propLogic17 _ _ _ Shared01.fact528 Shared03.fact1307 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1593 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic26 _ _ _ Shared03.fact745 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1594 : ¬(T1Space (sp44)) :=
  propLogic11 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1595 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic11 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1596 : ¬(T2Space (sp44)) :=
  propLogic11 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1597 : TopologyByExample.DSpace (sp44) :=
  propLogic76 _ _ _ Shared00.fact185 Shared01.fact1206 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1598 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic76 _ _ _ Shared00.fact223 Shared03.fact756 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1599 : TopologyByExample.SoberSpace (sp44) :=
  propLogic76 _ _ _ Shared00.fact209 Shared03.fact755 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1600 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic26 _ _ _ Shared03.fact746 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1601 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic76 _ _ _ Shared01.fact505 Shared03.fact582 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1602 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic26 _ _ _ Shared03.fact750 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1603 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic26 _ _ _ Shared03.fact749 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1604 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic76 _ _ _ Shared00.fact182 Shared03.fact764 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1605 : CompactSpace (sp44) :=
  propLogic76 _ _ _ Shared00.fact173 Shared03.fact761 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1606 : LocallyCompactSpace (sp44) :=
  propLogic76 _ _ _ Shared00.fact198 Shared03.fact754 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1607 : PrespectralSpace (sp44) :=
  propLogic76 _ _ _ Shared00.fact177 Shared03.fact753 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1608 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic76 _ _ _ Shared01.fact474 Shared03.fact568 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1609 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic11 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1610 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic11 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1611 : ¬(Finite (sp44)) :=
  propLogic11 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1612 : ¬(Countable (sp44)) :=
  propLogic11 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1613 : FirstCountableTopology (sp44) :=
  propLogic76 _ _ _ Shared01.fact491 Shared03.fact578 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1614 : ¬(SecondCountableTopology (sp44)) :=
  propLogic11 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1615 : BaireSpace (sp44) :=
  propLogic76 _ _ _ Shared00.fact166 Shared03.fact1280 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1616 : T0Space (sp44) :=
  propLogic76 _ _ _ Shared01.fact528 Shared03.fact592 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1617 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic77 _ _ _ Shared00.fact596 («conditional_rule.sum-t-d» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1618 : ¬(T1Space (sp13)) :=
  propLogic79 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1619 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic79 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1620 : ¬(T2Space (sp13)) :=
  propLogic79 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1621 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic77 _ _ _ Shared00.fact578 («conditional_rule.sum-d-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1622 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic77 _ _ _ Shared00.fact602 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1623 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic77 _ _ _ Shared00.fact595 («conditional_rule.sum-sober» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1624 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic77 _ _ _ Shared00.fact552 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1625 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic77 _ _ _ Shared00.fact591 («conditional_rule.sum-scott» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1626 : TopologyByExample.BSpace (sp13) :=
  propLogic78 _ _ _ Shared00.fact159 Shared00.fact555 («conditional_rule.sum-b-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1627 : TopologyByExample.CSpace (sp13) :=
  propLogic78 _ _ _ Shared00.fact169 Shared00.fact562 («conditional_rule.sum-c-space» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1628 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic78 _ _ _ Shared00.fact182 Shared00.fact573 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1629 : CompactSpace (sp13) :=
  propLogic78 _ _ _ Shared00.fact173 Shared00.fact567 («conditional_rule.sum-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1630 : LocallyCompactSpace (sp13) :=
  propLogic78 _ _ _ Shared00.fact198 Shared00.fact590 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1631 : PrespectralSpace (sp13) :=
  propLogic78 _ _ _ Shared00.fact177 Shared00.fact570 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1632 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic78 _ _ _ Shared01.fact474 Shared00.fact565 («conditional_rule.sum-coherent» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1633 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic79 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1634 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic79 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1635 : ¬(Finite (sp13)) :=
  propLogic79 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1636 : ¬(Countable (sp13)) :=
  propLogic79 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1637 : FirstCountableTopology (sp13) :=
  propLogic78 _ _ _ Shared01.fact491 Shared00.fact585 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1638 : ¬(SecondCountableTopology (sp13)) :=
  propLogic79 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1639 : BaireSpace (sp13) :=
  propLogic78 _ _ _ Shared00.fact166 Shared00.fact560 («conditional_rule.sum-baire» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1640 : T0Space (sp13) :=
  propLogic78 _ _ _ Shared01.fact528 Shared00.fact597 («conditional_rule.sum-t0» (X := (sp64)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1641 : TopologyByExample.TDSpace (sp41) :=
  propLogic17 _ _ _ Shared00.fact215 Shared03.fact730 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1642 : ¬(T1Space (sp41)) :=
  propLogic12 _ _ _ Shared03.fact733 («conditional_rule.sum-t1» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1643 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic12 _ _ _ Shared03.fact722 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1644 : ¬(T2Space (sp41)) :=
  propLogic12 _ _ _ Shared03.fact735 («conditional_rule.sum-t2» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1645 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic12 _ _ _ Shared03.fact713 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1646 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic12 _ _ _ Shared03.fact721 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1647 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic12 _ _ _ Shared03.fact728 («conditional_rule.sum-sober» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1648 : AlexandrovDiscrete (sp41) :=
  propLogic17 _ _ _ fact608 Shared03.fact691 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1649 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic12 _ _ _ Shared03.fact715 («conditional_rule.sum-scott» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1650 : TopologyByExample.BSpace (sp41) :=
  propLogic17 _ _ _ Shared00.fact159 Shared03.fact693 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1651 : TopologyByExample.CSpace (sp41) :=
  propLogic17 _ _ _ Shared00.fact169 Shared03.fact698 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1652 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic17 _ _ _ Shared00.fact182 Shared03.fact708 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1653 : CompactSpace (sp41) :=
  propLogic17 _ _ _ Shared00.fact173 Shared03.fact703 («conditional_rule.sum-compact» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1654 : LocallyCompactSpace (sp41) :=
  propLogic17 _ _ _ Shared00.fact198 Shared03.fact707 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1655 : PrespectralSpace (sp41) :=
  propLogic17 _ _ _ Shared00.fact177 Shared03.fact705 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1656 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic17 _ _ _ Shared01.fact474 Shared01.fact185 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1657 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1658 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic12 _ _ _ Shared03.fact743 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1659 : ¬(Finite (sp41)) :=
  propLogic12 _ _ _ Shared03.fact716 («conditional_rule.sum-finite» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1660 : ¬(Countable (sp41)) :=
  propLogic12 _ _ _ Shared03.fact711 («conditional_rule.sum-countable» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1661 : FirstCountableTopology (sp41) :=
  propLogic17 _ _ _ Shared01.fact491 Shared03.fact718 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1662 : ¬(SecondCountableTopology (sp41)) :=
  propLogic12 _ _ _ Shared03.fact726 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1663 : BaireSpace (sp41) :=
  propLogic17 _ _ _ Shared00.fact166 Shared03.fact752 («conditional_rule.sum-baire» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1664 : T0Space (sp41) :=
  propLogic17 _ _ _ Shared01.fact528 Shared03.fact720 («conditional_rule.sum-t0» (X := (sp64)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1665 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic12 _ _ _ Shared03.fact151 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1666 : ¬(T1Space (sp50)) :=
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1667 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic20 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1668 : ¬(T2Space (sp50)) :=
  propLogic20 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1669 : TopologyByExample.DSpace (sp50) :=
  propLogic17 _ _ _ Shared00.fact185 Shared03.fact390 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1670 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic17 _ _ _ Shared00.fact223 Shared03.fact392 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1671 : TopologyByExample.SoberSpace (sp50) :=
  propLogic17 _ _ _ Shared00.fact209 Shared03.fact391 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1672 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic12 _ _ _ Shared03.fact152 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1673 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic17 _ _ _ Shared01.fact505 Shared03.fact399 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1674 : TopologyByExample.BSpace (sp50) :=
  propLogic17 _ _ _ Shared00.fact159 Shared03.fact184 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1675 : TopologyByExample.CSpace (sp50) :=
  propLogic17 _ _ _ Shared00.fact169 Shared03.fact185 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1676 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic17 _ _ _ Shared00.fact182 Shared03.fact187 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1677 : CompactSpace (sp50) :=
  propLogic17 _ _ _ Shared00.fact173 Shared03.fact394 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1678 : LocallyCompactSpace (sp50) :=
  propLogic17 _ _ _ Shared00.fact198 Shared03.fact186 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1679 : PrespectralSpace (sp50) :=
  propLogic17 _ _ _ Shared00.fact177 Shared03.fact395 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1680 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic17 _ _ _ Shared01.fact474 Shared03.fact169 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1681 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1682 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic20 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1683 : ¬(Finite (sp50)) :=
  propLogic20 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1684 : ¬(Countable (sp50)) :=
  propLogic20 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1685 : FirstCountableTopology (sp50) :=
  propLogic17 _ _ _ Shared01.fact491 Shared03.fact397 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1686 : ¬(SecondCountableTopology (sp50)) :=
  propLogic20 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1687 : BaireSpace (sp50) :=
  propLogic17 _ _ _ Shared00.fact166 Shared03.fact393 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1688 : T0Space (sp50) :=
  propLogic17 _ _ _ Shared01.fact528 Shared03.fact150 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1689 : TopologyByExample.TDSpace (sp47) :=
  propLogic17 _ _ _ Shared00.fact215 Shared01.fact331 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1690 : ¬(T1Space (sp47)) :=
  propLogic20 _ _ _ Shared00.fact217 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1691 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic20 _ _ _ Shared00.fact197 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1692 : ¬(T2Space (sp47)) :=
  propLogic20 _ _ _ Shared00.fact219 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1693 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic12 _ _ _ Shared03.fact1288 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1694 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic12 _ _ _ Shared03.fact1303 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1695 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic12 _ _ _ Shared03.fact1304 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1696 : AlexandrovDiscrete (sp47) :=
  propLogic17 _ _ _ fact608 Shared03.fact1291 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1697 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic17 _ _ _ Shared01.fact505 Shared03.fact1295 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1698 : TopologyByExample.BSpace (sp47) :=
  propLogic17 _ _ _ Shared00.fact159 Shared01.fact312 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1699 : TopologyByExample.CSpace (sp47) :=
  propLogic17 _ _ _ Shared00.fact169 Shared01.fact314 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1700 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic17 _ _ _ Shared00.fact182 Shared01.fact320 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1701 : CompactSpace (sp47) :=
  propLogic17 _ _ _ Shared00.fact173 Shared03.fact1347 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1702 : LocallyCompactSpace (sp47) :=
  propLogic17 _ _ _ Shared00.fact198 Shared01.fact319 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1703 : PrespectralSpace (sp47) :=
  propLogic17 _ _ _ Shared00.fact177 Shared01.fact318 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1704 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic17 _ _ _ Shared01.fact474 Shared03.fact1285 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1705 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic20 _ _ _ Shared00.fact186 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1706 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic20 _ _ _ Shared00.fact230 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1707 : ¬(Finite (sp47)) :=
  propLogic20 _ _ _ Shared00.fact187 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1708 : ¬(Countable (sp47)) :=
  propLogic20 _ _ _ Shared00.fact184 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1709 : FirstCountableTopology (sp47) :=
  propLogic17 _ _ _ Shared01.fact491 Shared03.fact1292 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1710 : ¬(SecondCountableTopology (sp47)) :=
  propLogic20 _ _ _ Shared01.fact515 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1711 : BaireSpace (sp47) :=
  propLogic17 _ _ _ Shared00.fact166 Shared03.fact1281 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1712 : T0Space (sp47) :=
  propLogic17 _ _ _ Shared01.fact528 Shared03.fact1302 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1713 : TopologyByExample.DSpace Bool :=
  propLogic3 _ _ Shared03.fact324 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Bool)))
private theorem fact1714 : TopologyByExample.CoherentSpace Bool :=
  propLogic3 _ _ Shared03.fact305 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Bool)))
private theorem fact1715 : Countable Bool :=
  propLogic3 _ _ Shared03.fact297 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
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
theorem witness174 : (TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨Shared03.fact553, Shared03.fact490, Shared03.fact512, Shared00.fact307, Shared03.fact527, Shared03.fact523, Shared03.fact558, Shared03.fact493, Shared03.fact554, Shared03.fact497, Shared03.fact496, Shared03.fact524, Shared03.fact504, Shared03.fact495, Shared03.fact516, Shared03.fact513, Shared03.fact546, Shared00.fact309, Shared03.fact529, Shared03.fact500, Shared03.fact533, Shared03.fact556, Shared03.fact508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (557111 : Nat).testBit i.val) :=
  Core.mk_realises 557111 (dec_true Shared03.fact553) (dec_true Shared03.fact490) (dec_true Shared03.fact512) (dec_false Shared00.fact307) (dec_true Shared03.fact527) (dec_true Shared03.fact523) (dec_false Shared03.fact558) (dec_false Shared03.fact493) (dec_false Shared03.fact554) (dec_false Shared03.fact497) (dec_false Shared03.fact496) (dec_false Shared03.fact524) (dec_false Shared03.fact504) (dec_false Shared03.fact495) (dec_false Shared03.fact516) (dec_true Shared03.fact513) (dec_false Shared03.fact546) (dec_false Shared00.fact309) (dec_false Shared03.fact529) (dec_true Shared03.fact500) (dec_false Shared03.fact533) (dec_false Shared03.fact556) (dec_false Shared03.fact508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, Shared03.fact561, realises174⟩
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
theorem witness188 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared03.fact560, Shared03.fact537, Shared03.fact539, Shared03.fact563, Shared03.fact528, Shared03.fact564, Shared03.fact559, Shared03.fact494, Shared03.fact555, Shared03.fact498, Shared03.fact510, Shared03.fact525, Shared03.fact515, Shared03.fact540, Shared03.fact517, Shared03.fact514, Shared03.fact547, Shared03.fact565, Shared03.fact530, Shared03.fact526, Shared03.fact534, Shared03.fact557, Shared03.fact509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (561201 : Nat).testBit i.val) :=
  Core.mk_realises 561201 (dec_true Shared03.fact560) (dec_false Shared03.fact537) (dec_false Shared03.fact539) (dec_false Shared03.fact563) (dec_true Shared03.fact528) (dec_true Shared03.fact564) (dec_false Shared03.fact559) (dec_false Shared03.fact494) (dec_false Shared03.fact555) (dec_false Shared03.fact498) (dec_false Shared03.fact510) (dec_false Shared03.fact525) (dec_true Shared03.fact515) (dec_false Shared03.fact540) (dec_false Shared03.fact517) (dec_true Shared03.fact514) (dec_false Shared03.fact547) (dec_false Shared03.fact565) (dec_false Shared03.fact530) (dec_true Shared03.fact526) (dec_false Shared03.fact534) (dec_false Shared03.fact557) (dec_false Shared03.fact509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared03.fact562, realises188⟩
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
-- 00000000100111100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness258 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact532, fact537, fact539, fact541, fact544, fact547, fact550, fact553, fact557, fact560, fact561, fact562, fact565, fact568, fact571, fact572⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises258 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  Core.mk_realises 1079552 (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact532) (dec_true fact537) (dec_false fact539) (dec_false fact541) (dec_true fact544) (dec_true fact547) (dec_true fact550) (dec_true fact553) (dec_false fact557) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact565) (dec_true fact568) (dec_false fact571) (dec_false fact572)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact575, realises258⟩
-- 00000000111111100000100: sum(either-or, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  Core.mk_realises 1081088 (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_true fact584) (dec_true fact585) (dec_true fact586) (dec_true fact587) (dec_true fact588) (dec_true fact589) (dec_true fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_false fact597) (dec_false fact598)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact599, realises261⟩
-- 10000001111111100000100: sum(nat-upper-alexandrov, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness262 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact610, fact611, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises262 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  Core.mk_realises 1081217 (dec_true fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_true fact610) (dec_true fact611) (dec_true fact613) (dec_true fact614) (dec_true fact615) (dec_true fact616) (dec_true fact617) (dec_true fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_true fact624) (dec_false fact625) (dec_false fact626)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact627, realises262⟩
-- 00000000100101010000100: sum(either-or, sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness284 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact628, fact629, fact630, fact631, Shared01.fact484, Shared01.fact534, Shared01.fact522, fact632, Shared01.fact509, fact633, fact634, fact635, fact636, fact637, fact638, Shared01.fact479, fact639, fact640, fact641, fact642, Shared01.fact497, Shared01.fact516, fact643⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises284 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  Core.mk_realises 1091840 (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false Shared01.fact484) (dec_false Shared01.fact534) (dec_false Shared01.fact522) (dec_false fact632) (dec_true Shared01.fact509) (dec_false fact633) (dec_false fact634) (dec_true fact635) (dec_false fact636) (dec_true fact637) (dec_false fact638) (dec_true Shared01.fact479) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_true Shared01.fact497) (dec_false Shared01.fact516) (dec_false fact643)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow284 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, Shared01.fact531, realises284⟩
-- 00000000101101010000100: sum(either-or, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness286 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises286 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  Core.mk_realises 1092864 (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_true fact652) (dec_false fact653) (dec_true fact654) (dec_true fact655) (dec_false fact656) (dec_true fact657) (dec_false fact658) (dec_true fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow286 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact667, realises286⟩
-- 00000000100111010000100: open-extension(sum(either-or, sum(real-scott, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness292 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact668, fact670, fact671, fact672, Shared01.fact485, Shared01.fact535, Shared01.fact523, fact673, Shared01.fact510, fact674, fact675, fact676, Shared01.fact481, fact677, fact678, Shared01.fact480, fact679, fact680, fact681, fact682, Shared01.fact498, Shared01.fact517, fact683⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises292 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  Core.mk_realises 1095936 (dec_false fact668) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false Shared01.fact485) (dec_false Shared01.fact535) (dec_false Shared01.fact523) (dec_false fact673) (dec_true Shared01.fact510) (dec_false fact674) (dec_false fact675) (dec_true fact676) (dec_true Shared01.fact481) (dec_true fact677) (dec_false fact678) (dec_true Shared01.fact480) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true Shared01.fact498) (dec_false Shared01.fact517) (dec_false fact683)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow292 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, Shared01.fact532, realises292⟩
-- 00000000101111010000100: open-extension(sum(either-or, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness294 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact684, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises294 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  Core.mk_realises 1096960 (dec_false fact684) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_true fact693) (dec_false fact694) (dec_true fact695) (dec_true fact696) (dec_true fact697) (dec_true fact698) (dec_false fact699) (dec_true fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705) (dec_false fact706) (dec_false fact707)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow294 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact708, realises294⟩
-- 00001000000111110000100: sum(either-or, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness307 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises307 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  Core.mk_realises 1112080 (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_true fact720) (dec_true fact721) (dec_true fact722) (dec_true fact723) (dec_true fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow307 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact732, realises307⟩
-- 10001000000111110000100: sum(either-or, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness308 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises308 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  Core.mk_realises 1112081 (dec_true fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_true fact744) (dec_true fact745) (dec_true fact746) (dec_true fact747) (dec_true fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow308 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact756, realises308⟩
-- 11001000000111110000100: sum(double-arrow, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness309 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) := ⟨fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises309 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  Core.mk_realises 1112083 (dec_true fact757) (dec_true fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768) (dec_true fact769) (dec_true fact770) (dec_true fact771) (dec_true fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_false fact779)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow309 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)), inferInstance, fact780, realises309⟩
-- 00000000100111110000100: sum(either-or, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness310 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises310 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  Core.mk_realises 1112320 (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_true fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792) (dec_true fact793) (dec_true fact794) (dec_true fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow310 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact804, realises310⟩
-- 10000001011111110000100: sum(either-or, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness312 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises312 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  Core.mk_realises 1113729 (dec_true fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_false fact813) (dec_true fact814) (dec_true fact815) (dec_true fact816) (dec_true fact817) (dec_true fact818) (dec_true fact819) (dec_true fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow312 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact828, realises312⟩
-- 00000000111111110000100: sum(either-or, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness313 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises313 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  Core.mk_realises 1113856 (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_true fact837) (dec_true fact838) (dec_true fact839) (dec_true fact840) (dec_true fact841) (dec_true fact842) (dec_true fact843) (dec_true fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow313 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact852, realises313⟩
-- 10000001111111110000100: sum(either-or, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness314 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises314 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  Core.mk_realises 1113985 (dec_true fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_true fact860) (dec_true fact861) (dec_true fact862) (dec_true fact863) (dec_true fact864) (dec_true fact865) (dec_true fact866) (dec_true fact867) (dec_true fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow314 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact876, realises314⟩
-- 10001110000000000000110: product(erdos-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness329 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact877, fact879, fact880, fact881, fact882, fact884, fact883, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises329 : Core.studyRow ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  Core.mk_realises 3145841 (dec_true fact877) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882) (dec_true fact884) (dec_true fact883) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_true fact898) (dec_true fact899) (dec_false fact900)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow329 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact901, realises329⟩
-- 11111110000000010000110: erdos-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness378 : (TopologyByExample.TDSpace TopologyByExample.ErdosSpace) ∧ (T1Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ErdosSpace) ∧ (T2Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ErdosSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(CompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ErdosSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace)) ∧ (¬(Finite TopologyByExample.ErdosSpace)) ∧ (¬(Countable TopologyByExample.ErdosSpace)) ∧ (FirstCountableTopology TopologyByExample.ErdosSpace) ∧ (SecondCountableTopology TopologyByExample.ErdosSpace) ∧ (¬(BaireSpace TopologyByExample.ErdosSpace)) := ⟨Shared00.fact258, Shared00.fact233, Shared00.fact237, Shared00.fact232, Shared00.fact254, Shared00.fact261, Shared00.fact251, Shared00.fact236, Shared00.fact259, Shared00.fact239, Shared00.fact248, Shared00.fact252, Shared00.fact250, Shared00.fact247, Shared00.fact238, Shared00.fact249, Shared00.fact257, Shared00.fact234, Shared00.fact255, Shared00.fact253, Shared00.fact256, Shared00.fact243, Shared00.fact242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises378 : Core.studyRow (TopologyByExample.ErdosSpace) = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  Core.mk_realises 3178623 (dec_true Shared00.fact258) (dec_true Shared00.fact233) (dec_true Shared00.fact237) (dec_true Shared00.fact232) (dec_true Shared00.fact254) (dec_true Shared00.fact261) (dec_true Shared00.fact251) (dec_false Shared00.fact236) (dec_false Shared00.fact259) (dec_false Shared00.fact239) (dec_false Shared00.fact248) (dec_false Shared00.fact252) (dec_false Shared00.fact250) (dec_false Shared00.fact247) (dec_false Shared00.fact238) (dec_true Shared00.fact249) (dec_false Shared00.fact257) (dec_false Shared00.fact234) (dec_false Shared00.fact255) (dec_false Shared00.fact253) (dec_true Shared00.fact256) (dec_true Shared00.fact243) (dec_false Shared00.fact242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow378 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosSpace), inferInstance, Shared00.fact260, realises378⟩
-- 10001110000010010000110: open-extension(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness385 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) := ⟨fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises385 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)) = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  Core.mk_realises 3182705 (dec_true fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_true fact907) (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_true fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922) (dec_true fact923) (dec_false fact924)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow385 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)), inferInstance, fact925, realises385⟩
-- 10000000000111100000001: sum(fort-two-to-c, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness566 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact949⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises566 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  Core.mk_realises 4225025 (dec_true fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_true fact938) (dec_true fact939) (dec_true fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_true fact949)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow566 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact950, realises566⟩
-- 11001110000111100000001: product(fort-two-to-c, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness572 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact951, fact952, fact954, fact955, fact957, fact960, fact959, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises572 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  Core.mk_realises 4225139 (dec_true fact951) (dec_true fact952) (dec_false fact954) (dec_false fact955) (dec_true fact957) (dec_true fact960) (dec_true fact959) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_true fact965) (dec_true fact966) (dec_true fact967) (dec_true fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_true fact976)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow572 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact977, realises572⟩
-- 00000000000111110000001: sum(either-or, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness647 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises647 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  Core.mk_realises 4257792 (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact989) (dec_true fact990) (dec_true fact991) (dec_true fact992) (dec_true fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_true fact1000)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow647 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1001, realises647⟩
-- 00001110000111110000001: sum(either-or, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness652 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises652 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  Core.mk_realises 4257904 (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1006) (dec_true fact1007) (dec_true fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_true fact1014) (dec_true fact1015) (dec_true fact1016) (dec_true fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_true fact1024)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow652 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1025, realises652⟩
-- 11111110000111110100001: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness672 : (TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (LocallyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (PrespectralSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (BaireSpace TopologyByExample.FortTwoToC.Space) := ⟨fact4, fact3, fact39, fact2, fact956, fact1026, fact958, fact17, fact19, fact22, fact21, fact28, fact12, fact27, fact36, fact1027, fact40, fact35, fact15, fact48, fact50, fact14, fact948⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises672 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  Core.mk_realises 4388991 (dec_true fact4) (dec_true fact3) (dec_true fact39) (dec_true fact2) (dec_true fact956) (dec_true fact1026) (dec_true fact958) (dec_false fact17) (dec_false fact19) (dec_false fact22) (dec_false fact21) (dec_true fact28) (dec_true fact12) (dec_true fact27) (dec_true fact36) (dec_true fact1027) (dec_false fact40) (dec_true fact35) (dec_false fact15) (dec_false fact48) (dec_false fact50) (dec_false fact14) (dec_true fact948)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow672 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact54, realises672⟩
-- 10001100000000000001001: closed-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness678 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises678 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  Core.mk_realises 4718641 (dec_true fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_true fact1032) (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_true fact1047) (dec_false fact1048) (dec_false fact1049) (dec_true fact1050)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow678 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1051, realises678⟩
-- 00001100000010000001001: closed-extension(open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness688 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1052, fact1053, fact1055, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1054, fact1073, fact1080, fact1081, fact1082, fact1078, fact1083, fact1084⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises688 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  Core.mk_realises 4722736 (dec_false fact1052) (dec_false fact1053) (dec_false fact1055) (dec_false fact1061) (dec_true fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_true fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1054) (dec_false fact1073) (dec_false fact1080) (dec_false fact1081) (dec_true fact1082) (dec_false fact1078) (dec_false fact1083) (dec_true fact1084)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow688 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1085, realises688⟩
-- 10001100000010000001001: closed-extension(open-extension(sum(poset-two-zeros, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness689 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1086, fact1095, fact1097, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1096, fact1113, fact1116, fact1117, fact1087, fact1093, fact1118, fact1119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises689 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  Core.mk_realises 4722737 (dec_true fact1086) (dec_false fact1095) (dec_false fact1097) (dec_false fact1101) (dec_true fact1102) (dec_true fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_true fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1096) (dec_false fact1113) (dec_false fact1116) (dec_false fact1117) (dec_true fact1087) (dec_false fact1093) (dec_false fact1118) (dec_true fact1119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow689 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1120, realises689⟩
-- 00001100000000010001001: closed-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness707 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises707 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  Core.mk_realises 4751408 (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_true fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_true fact1140) (dec_false fact1141) (dec_false fact1142) (dec_true fact1143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow707 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1144, realises707⟩
-- 10001100000000010001001: closed-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness708 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact1145, fact1151, fact1153, fact1155, fact1156, fact1157, fact1154, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1170, fact1149, fact1171, fact1172, fact1168, fact1173⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises708 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  Core.mk_realises 4751409 (dec_true fact1145) (dec_false fact1151) (dec_false fact1153) (dec_false fact1155) (dec_true fact1156) (dec_true fact1157) (dec_false fact1154) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_false fact1167) (dec_false fact1170) (dec_false fact1149) (dec_true fact1171) (dec_false fact1172) (dec_false fact1168) (dec_true fact1173)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow708 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact1174, realises708⟩
-- 00001100000010010001001: closed-extension(open-extension(sum(nat-top-scott, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness720 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1175, fact1176, fact1178, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1202, fact1203, fact1204, fact1200, fact1205, fact1206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises720 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  Core.mk_realises 4755504 (dec_false fact1175) (dec_false fact1176) (dec_false fact1178) (dec_false fact1182) (dec_true fact1183) (dec_true fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191) (dec_false fact1192) (dec_false fact1193) (dec_true fact1194) (dec_false fact1195) (dec_false fact1202) (dec_false fact1203) (dec_true fact1204) (dec_false fact1200) (dec_false fact1205) (dec_true fact1206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow720 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1207, realises720⟩
-- 10001100000010010001001: closed-extension(open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness721 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1208, fact1217, fact1219, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1241, fact1242, fact1209, fact1215, fact1243, fact1244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises721 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  Core.mk_realises 4755505 (dec_true fact1208) (dec_false fact1217) (dec_false fact1219) (dec_false fact1225) (dec_true fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1234) (dec_false fact1235) (dec_false fact1236) (dec_true fact1237) (dec_false fact1238) (dec_false fact1241) (dec_false fact1242) (dec_true fact1209) (dec_false fact1215) (dec_false fact1243) (dec_true fact1244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow721 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1245, realises721⟩
-- 00001110000111000000101: sum(either-or, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness772 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises772 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  Core.mk_realises 5257328 (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_true fact1250) (dec_true fact1251) (dec_true fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257) (dec_true fact1258) (dec_true fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_false fact1267) (dec_true fact1268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow772 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1269, realises772⟩
-- 00001110100111000000101: sum(either-or, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness776 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises776 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5257584 : Nat).testBit i.val) :=
  Core.mk_realises 5257584 (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_true fact1274) (dec_true fact1275) (dec_true fact1276) (dec_false fact1277) (dec_true fact1278) (dec_false fact1279) (dec_false fact1280) (dec_true fact1281) (dec_true fact1282) (dec_true fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_true fact1290) (dec_false fact1291) (dec_true fact1292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow776 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1293, realises776⟩
-- 00001110101111000000101: sum(either-or, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness779 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises779 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5258608 : Nat).testBit i.val) :=
  Core.mk_realises 5258608 (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_true fact1298) (dec_true fact1299) (dec_true fact1300) (dec_false fact1301) (dec_true fact1302) (dec_false fact1303) (dec_true fact1304) (dec_true fact1305) (dec_true fact1306) (dec_true fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_true fact1314) (dec_false fact1315) (dec_true fact1316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow779 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258608 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1317, realises779⟩
-- 00001000000111100000101: closed-extension(sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness797 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1318, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises797 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  Core.mk_realises 5273616 (dec_false fact1318) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_true fact1331) (dec_true fact1332) (dec_true fact1333) (dec_true fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_false fact1341) (dec_true fact1342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow797 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1343, realises797⟩
-- 10001000000111100000101: closed-extension(sum(either-or, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness798 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1344, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises798 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  Core.mk_realises 5273617 (dec_true fact1344) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_true fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_true fact1356) (dec_true fact1357) (dec_true fact1358) (dec_true fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_false fact1366) (dec_true fact1367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow798 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1368, realises798⟩
-- 00001110000111100000101: sum(either-or, product(cantor-two-origins, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness799 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises799 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  Core.mk_realises 5273712 (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_true fact1374) (dec_true fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_true fact1380) (dec_true fact1381) (dec_true fact1382) (dec_true fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_true fact1389) (dec_false fact1390) (dec_true fact1391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow799 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1392, realises799⟩
-- 10001110000111100000101: product(either-or, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness800 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1393, fact1394, fact1395, fact1396, fact465, fact1398, fact1397, fact1399, fact1400, fact1401, fact1402, fact473, fact475, fact477, fact479, fact484, fact486, fact1403, fact1404, fact490, fact492, fact494, fact1405⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises800 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  Core.mk_realises 5273713 (dec_true fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact465) (dec_true fact1398) (dec_true fact1397) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_true fact473) (dec_true fact475) (dec_true fact477) (dec_true fact479) (dec_false fact484) (dec_false fact486) (dec_false fact1403) (dec_false fact1404) (dec_false fact490) (dec_true fact492) (dec_false fact494) (dec_true fact1405)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow800 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact497, realises800⟩
-- 00001110100111100000101: sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness803 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact523, fact1407, fact1409, fact1411, fact1412, fact1415, fact1416, fact531, fact536, fact538, fact540, fact543, fact546, fact549, fact552, fact556, fact559, fact1418, fact1420, fact564, fact567, fact570, fact1422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises803 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  Core.mk_realises 5273968 (dec_false fact523) (dec_false fact1407) (dec_false fact1409) (dec_false fact1411) (dec_true fact1412) (dec_true fact1415) (dec_true fact1416) (dec_false fact531) (dec_true fact536) (dec_false fact538) (dec_false fact540) (dec_true fact543) (dec_true fact546) (dec_true fact549) (dec_true fact552) (dec_false fact556) (dec_false fact559) (dec_false fact1418) (dec_false fact1420) (dec_false fact564) (dec_true fact567) (dec_false fact570) (dec_true fact1422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow803 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact574, realises803⟩
-- 00001110111111100000101: sum(either-or, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness807 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises807 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  Core.mk_realises 5275504 (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_true fact1427) (dec_true fact1428) (dec_true fact1429) (dec_false fact1430) (dec_true fact1431) (dec_true fact1432) (dec_true fact1433) (dec_true fact1434) (dec_true fact1435) (dec_true fact1436) (dec_true fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_true fact1443) (dec_false fact1444) (dec_true fact1445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow807 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1446, realises807⟩
-- 10001111111111100000101: product(either-or, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness809 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact600, fact1406, fact1408, fact1410, fact534, fact1414, fact1413, fact609, fact535, fact612, fact533, fact542, fact545, fact548, fact551, fact555, fact558, fact1417, fact1419, fact563, fact566, fact569, fact1421⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises809 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  Core.mk_realises 5275633 (dec_true fact600) (dec_false fact1406) (dec_false fact1408) (dec_false fact1410) (dec_true fact534) (dec_true fact1414) (dec_true fact1413) (dec_true fact609) (dec_true fact535) (dec_true fact612) (dec_true fact533) (dec_true fact542) (dec_true fact545) (dec_true fact548) (dec_true fact551) (dec_false fact555) (dec_false fact558) (dec_false fact1417) (dec_false fact1419) (dec_false fact563) (dec_true fact566) (dec_false fact569) (dec_true fact1421)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow809 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact573, realises809⟩
-- 00001110100111010000101: sum(either-or, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness845 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises845 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5290352 : Nat).testBit i.val) :=
  Core.mk_realises 5290352 (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_true fact1451) (dec_true fact1452) (dec_true fact1453) (dec_false fact1454) (dec_true fact1455) (dec_false fact1456) (dec_false fact1457) (dec_true fact1458) (dec_true fact1459) (dec_true fact1460) (dec_false fact1461) (dec_true fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_true fact1467) (dec_false fact1468) (dec_true fact1469)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow845 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1470, realises845⟩
-- 00001110101111010000101: sum(either-or, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness848 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises848 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (5291376 : Nat).testBit i.val) :=
  Core.mk_realises 5291376 (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_true fact1475) (dec_true fact1476) (dec_true fact1477) (dec_false fact1478) (dec_true fact1479) (dec_false fact1480) (dec_true fact1481) (dec_true fact1482) (dec_true fact1483) (dec_true fact1484) (dec_false fact1485) (dec_true fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact1491) (dec_false fact1492) (dec_true fact1493)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow848 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291376 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, fact1494, realises848⟩
-- 00000000000111110000101: sum(either-or, product(closed-ray-omega-one, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness863 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises863 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  Core.mk_realises 5306368 (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_true fact1507) (dec_true fact1508) (dec_true fact1509) (dec_true fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_true fact1515) (dec_false fact1516) (dec_true fact1517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow863 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1518, realises863⟩
-- 00001000000111110000101: closed-extension(sum(either-or, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness865 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1519, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises865 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  Core.mk_realises 5306384 (dec_false fact1519) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_true fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1533) (dec_true fact1534) (dec_true fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_false fact1541) (dec_true fact1542)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow865 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1543, realises865⟩
-- 10001000000111110000101: closed-extension(sum(either-or, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness866 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1544, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises866 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  Core.mk_realises 5306385 (dec_true fact1544) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_true fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_true fact1556) (dec_true fact1557) (dec_true fact1558) (dec_true fact1559) (dec_true fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_true fact1565) (dec_false fact1566) (dec_true fact1567)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow866 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1568, realises866⟩
-- 00000000100111110000101: sum(either-or, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness869 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises869 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  Core.mk_realises 5306624 (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_true fact1577) (dec_false fact1578) (dec_false fact1579) (dec_true fact1580) (dec_true fact1581) (dec_true fact1582) (dec_true fact1583) (dec_true fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_true fact1589) (dec_false fact1590) (dec_true fact1591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow869 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1592, realises869⟩
-- 00001110100111110000101: sum(either-or, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness870 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises870 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  Core.mk_realises 5306736 (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_true fact1598) (dec_true fact1599) (dec_false fact1600) (dec_true fact1601) (dec_false fact1602) (dec_false fact1603) (dec_true fact1604) (dec_true fact1605) (dec_true fact1606) (dec_true fact1607) (dec_true fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_true fact1613) (dec_false fact1614) (dec_true fact1615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow870 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1616, realises870⟩
-- 00000000011111110000101: sum(either-or, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness871 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises871 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  Core.mk_realises 5307904 (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_true fact1626) (dec_true fact1627) (dec_true fact1628) (dec_true fact1629) (dec_true fact1630) (dec_true fact1631) (dec_true fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_true fact1637) (dec_false fact1638) (dec_true fact1639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow871 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1640, realises871⟩
-- 10000001011111110000101: sum(either-or, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness872 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises872 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  Core.mk_realises 5308033 (dec_true fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_true fact1648) (dec_false fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652) (dec_true fact1653) (dec_true fact1654) (dec_true fact1655) (dec_true fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_true fact1661) (dec_false fact1662) (dec_true fact1663)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow872 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1664, realises872⟩
-- 00001110111111110000101: sum(either-or, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness874 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises874 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  Core.mk_realises 5308272 (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_true fact1669) (dec_true fact1670) (dec_true fact1671) (dec_false fact1672) (dec_true fact1673) (dec_true fact1674) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677) (dec_true fact1678) (dec_true fact1679) (dec_true fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_true fact1685) (dec_false fact1686) (dec_true fact1687)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow874 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1688, realises874⟩
-- 10000001111111110000101: sum(either-or, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness875 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises875 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  Core.mk_realises 5308289 (dec_true fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_true fact1696) (dec_true fact1697) (dec_true fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702) (dec_true fact1703) (dec_true fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_true fact1709) (dec_false fact1710) (dec_true fact1711)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow875 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1712, realises875⟩
-- 10001111111111110000101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness876 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared00.fact215, Shared00.fact217, Shared00.fact197, Shared00.fact219, Shared00.fact185, Shared00.fact223, Shared00.fact209, fact608, Shared01.fact505, Shared00.fact159, Shared00.fact169, Shared00.fact182, Shared00.fact173, Shared00.fact198, Shared00.fact177, Shared01.fact474, Shared00.fact186, Shared00.fact230, Shared00.fact187, Shared00.fact184, Shared01.fact491, Shared01.fact515, Shared00.fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises876 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  Core.mk_realises 5308401 (dec_true Shared00.fact215) (dec_false Shared00.fact217) (dec_false Shared00.fact197) (dec_false Shared00.fact219) (dec_true Shared00.fact185) (dec_true Shared00.fact223) (dec_true Shared00.fact209) (dec_true fact608) (dec_true Shared01.fact505) (dec_true Shared00.fact159) (dec_true Shared00.fact169) (dec_true Shared00.fact182) (dec_true Shared00.fact173) (dec_true Shared00.fact198) (dec_true Shared00.fact177) (dec_true Shared01.fact474) (dec_false Shared00.fact186) (dec_false Shared00.fact230) (dec_false Shared00.fact187) (dec_false Shared00.fact184) (dec_true Shared01.fact491) (dec_false Shared01.fact515) (dec_true Shared00.fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow876 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, Shared01.fact528, realises876⟩
-- 11111111111111111111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1116 : (TopologyByExample.TDSpace Bool) ∧ (T1Space Bool) ∧ (TopologyByExample.KCSpace Bool) ∧ (T2Space Bool) ∧ (TopologyByExample.DSpace Bool) ∧ (TopologyByExample.WellFilteredSpace Bool) ∧ (TopologyByExample.SoberSpace Bool) ∧ (AlexandrovDiscrete Bool) ∧ (TopologyByExample.ScottTopologySpace Bool) ∧ (TopologyByExample.BSpace Bool) ∧ (TopologyByExample.CSpace Bool) ∧ (TopologyByExample.CoreCompactSpace Bool) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (PrespectralSpace Bool) ∧ (TopologyByExample.CoherentSpace Bool) ∧ (TopologicalSpace.NoetherianSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (Finite Bool) ∧ (Countable Bool) ∧ (FirstCountableTopology Bool) ∧ (SecondCountableTopology Bool) ∧ (BaireSpace Bool) := ⟨Shared03.fact323, Shared03.fact324, Shared03.fact316, Shared03.fact315, fact1713, Shared03.fact325, Shared03.fact321, Shared03.fact298, Shared03.fact320, Shared03.fact299, Shared03.fact303, Shared03.fact310, Shared03.fact304, Shared03.fact309, Shared03.fact306, fact1714, Shared03.fact305, Shared03.fact326, Shared03.fact297, fact1715, Shared03.fact313, Shared03.fact312, Shared03.fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1116 : Core.studyRow (Bool) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared03.fact323) (dec_true Shared03.fact324) (dec_true Shared03.fact316) (dec_true Shared03.fact315) (dec_true fact1713) (dec_true Shared03.fact325) (dec_true Shared03.fact321) (dec_true Shared03.fact298) (dec_true Shared03.fact320) (dec_true Shared03.fact299) (dec_true Shared03.fact303) (dec_true Shared03.fact310) (dec_true Shared03.fact304) (dec_true Shared03.fact309) (dec_true Shared03.fact306) (dec_true fact1714) (dec_true Shared03.fact305) (dec_true Shared03.fact326) (dec_true Shared03.fact297) (dec_true fact1715) (dec_true Shared03.fact313) (dec_true Shared03.fact312) (dec_true Shared03.fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared03.fact322, realises1116⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
