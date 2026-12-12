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
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp2 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp9 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp12 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp13 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp14 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp15 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp16 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp17 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp18 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp19 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp20 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp21 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp22 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp23 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp24 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp25 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp28 := (TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp29 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp31 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp34 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp35 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp37 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp38 := (TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp39 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp40 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp41 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp42 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp43 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp44 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp45 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp47 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp48 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp49 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp50 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp51 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp52 := (TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp53 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp54 := TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp56 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp57 := (OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))
private noncomputable abbrev sp58 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp59 := (TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp60 := (TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp61 := (ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp62 := (TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp65 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev sp66 := (TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp67 := OnePoint (TopologyByExample.ErdosSpace)
private theorem fact0 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
private theorem fact1 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4 : TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5 : TopologyByExample.TDSpace (sp38) :=
  propLogic53 _ _ _ fact4 Shared03.fact562 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(T1Space (sp38)) :=
  propLogic52 _ _ _ Shared03.fact564 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact556 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(T2Space (sp38)) :=
  propLogic52 _ _ _ Shared03.fact566 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact552 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact567 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact561 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact13 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
private theorem fact14 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact15 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact16 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic74 _ _ _ fact12 fact15 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact17 : ¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space) :=
  propLogic17 _ _ _ fact3 fact16 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact18 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic51 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact20 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic51 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact22 : ¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact23 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic51 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic51 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact12 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact26 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic26 _ _ _ fact2 fact25 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact27 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic26 _ _ _ fact26 fact25 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact28 : TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact29 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic53 _ _ _ fact28 Shared03.fact550 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : CompactSpace (sp38) :=
  propLogic53 _ _ _ fact12 Shared03.fact548 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : LocallyCompactSpace (sp38) :=
  propLogic53 _ _ _ fact27 Shared03.fact557 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact33 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact32 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
private theorem fact35 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic108 _ _ _ _ fact33 fact2 fact34 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact36 : PrespectralSpace TopologyByExample.FortTwoToC.Space :=
  propLogic25 _ _ _ fact35 fact27 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact37 : PrespectralSpace (sp38) :=
  propLogic53 _ _ _ fact36 Shared03.fact549 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact546 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic20 _ _ _ fact39 fact15 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic51 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact568 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : ¬(Finite (sp38)) :=
  propLogic51 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact45 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact46 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic109 _ _ _ _ fact12 fact2 fact13 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
private theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic40 _ _ _ _ fact2 fact45 fact46 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact48 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact49 : ¬(Countable (sp38)) :=
  propLogic51 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic110 _ _ _ _ fact12 fact3 fact46 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact51 : ¬(FirstCountableTopology (sp38)) :=
  propLogic51 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(SecondCountableTopology (sp38)) :=
  propLogic51 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : ¬(BaireSpace (sp38)) :=
  propLogic52 _ _ _ Shared03.fact544 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact55 : T0Space (sp38) :=
  propLogic53 _ _ _ fact54 Shared03.fact563 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : TopologyByExample.TDSpace (sp45) :=
  propLogic27 _ _ _ Shared02.fact543 Shared03.fact424 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact57 : ¬(T1Space (sp45)) :=
  propLogic22 _ _ _ Shared03.fact401 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact58 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact403 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact59 : ¬(T2Space (sp45)) :=
  propLogic22 _ _ _ Shared03.fact427 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact60 : TopologyByExample.DSpace (sp45) :=
  propLogic27 _ _ _ Shared02.fact529 Shared03.fact392 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact61 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic27 _ _ _ Shared02.fact547 Shared03.fact428 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact62 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact423 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact63 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic22 _ _ _ Shared03.fact358 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact419 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact65 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact362 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact66 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact374 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact67 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact389 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact68 : ¬(CompactSpace (sp45)) :=
  propLogic24 _ _ _ Shared02.fact521 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact69 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact404 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact70 : ¬(PrespectralSpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact381 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic27 _ _ _ Shared02.fact520 Shared03.fact378 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact72 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact429 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact74 : ¬(Finite (sp45)) :=
  propLogic22 _ _ _ Shared03.fact394 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact75 : ¬(Countable (sp45)) :=
  propLogic24 _ _ _ Shared02.fact527 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact76 : ¬(FirstCountableTopology (sp45)) :=
  propLogic22 _ _ _ Shared03.fact398 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact77 : ¬(SecondCountableTopology (sp45)) :=
  propLogic22 _ _ _ Shared03.fact421 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact78 : ¬(BaireSpace (sp45)) :=
  propLogic22 _ _ _ Shared03.fact373 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact79 : T0Space (sp45) :=
  propLogic27 _ _ _ Shared02.fact545 Shared03.fact426 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact80 : TopologyByExample.TDSpace (sp61) :=
  propLogic27 _ _ _ Shared02.fact543 Shared03.fact417 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact81 : T1Space (sp61) :=
  propLogic27 _ _ _ Shared02.fact546 Shared03.fact354 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact82 : TopologyByExample.KCSpace (sp61) :=
  propLogic27 _ _ _ Shared02.fact519 Shared03.fact376 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact83 : ¬(T2Space (sp61)) :=
  propLogic22 _ _ _ Shared00.fact305 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact84 : TopologyByExample.DSpace (sp61) :=
  propLogic27 _ _ _ Shared02.fact529 Shared03.fact391 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact85 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic27 _ _ _ Shared02.fact547 Shared03.fact387 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact86 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic22 _ _ _ Shared03.fact422 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact87 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic22 _ _ _ Shared03.fact357 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact88 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic22 _ _ _ Shared03.fact418 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact89 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic22 _ _ _ Shared03.fact361 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact90 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic22 _ _ _ Shared03.fact360 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact91 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic22 _ _ _ Shared03.fact388 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact92 : ¬(CompactSpace (sp61)) :=
  propLogic22 _ _ _ Shared03.fact368 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact93 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic22 _ _ _ Shared03.fact359 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact94 : ¬(PrespectralSpace (sp61)) :=
  propLogic22 _ _ _ Shared03.fact380 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact95 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic27 _ _ _ Shared02.fact520 Shared03.fact377 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact96 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic22 _ _ _ Shared03.fact410 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact97 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic22 _ _ _ Shared00.fact307 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact98 : ¬(Finite (sp61)) :=
  propLogic22 _ _ _ Shared03.fact393 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact99 : ¬(Countable (sp61)) :=
  propLogic24 _ _ _ Shared02.fact527 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact100 : ¬(FirstCountableTopology (sp61)) :=
  propLogic22 _ _ _ Shared03.fact397 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact101 : ¬(SecondCountableTopology (sp61)) :=
  propLogic22 _ _ _ Shared03.fact420 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact102 : ¬(BaireSpace (sp61)) :=
  propLogic22 _ _ _ Shared03.fact372 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact103 : T0Space (sp61) :=
  propLogic27 _ _ _ Shared02.fact545 Shared03.fact425 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact104 : TopologyByExample.TDSpace (sp62) :=
  propLogic27 _ _ _ Shared00.fact256 Shared00.fact413 («conditional_rule.sum-t-d» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact105 : T1Space (sp62) :=
  propLogic27 _ _ _ Shared00.fact231 Shared00.fact407 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact106 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic22 _ _ _ Shared00.fact410 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact107 : ¬(T2Space (sp62)) :=
  propLogic22 _ _ _ Shared00.fact415 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact108 : TopologyByExample.DSpace (sp62) :=
  propLogic27 _ _ _ Shared00.fact252 Shared00.fact408 («conditional_rule.sum-d-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact109 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic27 _ _ _ Shared00.fact259 Shared00.fact416 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact110 : TopologyByExample.SoberSpace (sp62) :=
  propLogic27 _ _ _ Shared00.fact249 Shared00.fact412 («conditional_rule.sum-sober» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact111 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic24 _ _ _ Shared00.fact234 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact112 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic24 _ _ _ Shared00.fact257 («conditional_rule.sum-scott» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact113 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic24 _ _ _ Shared00.fact237 («conditional_rule.sum-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact114 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic24 _ _ _ Shared00.fact246 («conditional_rule.sum-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact115 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic24 _ _ _ Shared00.fact250 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact116 : ¬(CompactSpace (sp62)) :=
  propLogic24 _ _ _ Shared00.fact248 («conditional_rule.sum-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact117 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic24 _ _ _ Shared00.fact245 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact118 : ¬(PrespectralSpace (sp62)) :=
  propLogic24 _ _ _ Shared00.fact236 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact119 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic27 _ _ _ Shared00.fact247 Shared00.fact403 («conditional_rule.sum-coherent» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact120 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic24 _ _ _ Shared00.fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact121 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic24 _ _ _ Shared00.fact232 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact122 : ¬(Finite (sp62)) :=
  propLogic24 _ _ _ Shared00.fact253 («conditional_rule.sum-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact123 : ¬(Countable (sp62)) :=
  propLogic24 _ _ _ Shared00.fact251 («conditional_rule.sum-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact124 : ¬(FirstCountableTopology (sp62)) :=
  propLogic22 _ _ _ Shared00.fact409 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact125 : ¬(SecondCountableTopology (sp62)) :=
  propLogic22 _ _ _ Shared00.fact411 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact126 : ¬(BaireSpace (sp62)) :=
  propLogic24 _ _ _ Shared00.fact240 («conditional_rule.sum-baire» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact127 : T0Space (sp62) :=
  propLogic27 _ _ _ Shared00.fact258 Shared00.fact414 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact128 : TopologyByExample.TDSpace (sp46) :=
  propLogic15 _ _ fact80 («conditional_rule.open-extension-t-d» (X := (sp61)))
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
private theorem condition131 : Nonempty (sp61) := by
  have h257 : Nonempty (ℝ × ℝ) := condition130
  let : Nonempty (ℝ × ℝ) := h257
  have h252 : Nonempty (sp61) := inferInstance
  exact h252
private theorem fact132 : ¬(T1Space (sp46)) :=
  have _h258 : Nonempty (sp61) := condition131
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact133 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h261 : Nonempty (sp61) := condition131
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact134 : ¬(T2Space (sp46)) :=
  have _h264 : Nonempty (sp61) := condition131
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact135 : TopologyByExample.DSpace (sp46) :=
  propLogic15 _ _ fact84 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact136 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic15 _ _ fact85 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact137 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic13 _ _ fact86 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact138 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic13 _ _ fact87 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact139 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic13 _ _ fact88 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact140 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic13 _ _ fact89 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact141 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic13 _ _ fact90 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact142 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic13 _ _ fact91 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact143 : CompactSpace (sp46) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact144 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic13 _ _ fact93 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact145 : ¬(PrespectralSpace (sp46)) :=
  propLogic13 _ _ fact94 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact146 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic15 _ _ fact95 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact147 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic13 _ _ fact96 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact148 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h293 : Nonempty (sp61) := condition131
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact149 : ¬(Finite (sp46)) :=
  propLogic13 _ _ fact98 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact150 : ¬(Countable (sp46)) :=
  propLogic13 _ _ fact99 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact151 : ¬(FirstCountableTopology (sp46)) :=
  propLogic13 _ _ fact100 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact152 : ¬(SecondCountableTopology (sp46)) :=
  propLogic13 _ _ fact101 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact153 : ¬(BaireSpace (sp46)) :=
  propLogic13 _ _ fact102 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact154 : T0Space (sp46) :=
  propLogic15 _ _ fact103 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact155 : T1Space (sp67) :=
  propLogic45 _ _ Shared00.fact231 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact156 : TopologyByExample.TDSpace (sp67) :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp67)))
private theorem fact157 : TopologyByExample.TDSpace (sp57) :=
  propLogic27 _ _ _ Shared00.fact413 fact156 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact158 : T1Space (sp57) :=
  propLogic27 _ _ _ Shared00.fact407 fact155 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact159 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic24 _ _ _ Shared00.fact410 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact160 : ¬(T2Space (sp67)) :=
  propLogic47 _ _ _ Shared00.fact244 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact161 : ¬(T2Space (sp57)) :=
  propLogic22 _ _ _ fact160 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact162 : TopologyByExample.DSpace (sp67) :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp67)))
private theorem fact163 : TopologyByExample.DSpace (sp57) :=
  propLogic27 _ _ _ Shared00.fact408 fact162 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact164 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic48 _ _ _ _ _ _ _ _ _ _ Shared00.fact230 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact165 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic27 _ _ _ Shared00.fact416 fact164 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact166 : TopologyByExample.SoberSpace (sp67) :=
  propLogic46 _ _ _ _ _ _ _ _ _ _ Shared00.fact230 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact167 : TopologyByExample.SoberSpace (sp57) :=
  propLogic27 _ _ _ Shared00.fact412 fact166 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact168 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact169 : TotallyDisconnectedSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact170 : ¬(LocallyConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic95 _ _ _ fact169 Shared00.fact233 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
private theorem fact171 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic2 _ _ fact170 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact172 : ¬(LocallyPathConnectedSpace (sp67)) :=
  propLogic29 _ _ fact171 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact173 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic1 _ _ fact172 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp67)))
private theorem fact174 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic22 _ _ _ fact173 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact175 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic11 _ _ _ fact156 fact173 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp67)))
private theorem fact176 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic22 _ _ _ fact175 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact177 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic111 _ _ _ _ _ _ _ _ _ _ Shared00.fact245 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact178 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic1 _ _ fact177 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp67)))
private theorem fact179 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic1 _ _ fact178 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp67)))
private theorem fact180 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic22 _ _ _ fact179 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact181 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic22 _ _ _ fact178 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact182 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic10 _ _ _ fact166 fact177 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp67)))
private theorem fact183 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic22 _ _ _ fact182 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact184 : CompactSpace (sp67) :=
  propLogic14 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact185 : CompactSpace (sp57) :=
  propLogic27 _ _ _ Shared00.fact404 fact184 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact186 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic22 _ _ _ fact177 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact187 : ¬(PrespectralSpace (sp67)) :=
  propLogic1 _ _ fact177 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp67)))
private theorem fact188 : ¬(PrespectralSpace (sp57)) :=
  propLogic22 _ _ _ fact187 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact189 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic43 _ _ _ _ _ _ _ _ _ _ Shared00.fact230 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact190 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic27 _ _ _ Shared00.fact403 fact189 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact191 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic29 _ _ Shared00.fact255 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ErdosSpace)))
private theorem fact192 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic22 _ _ _ fact191 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic29 _ _ Shared00.fact232 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact194 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic22 _ _ _ fact193 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact195 : ¬(Finite (sp67)) :=
  propLogic92 _ _ Shared00.fact253 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact196 : ¬(Finite (sp57)) :=
  propLogic22 _ _ _ fact195 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact197 : ¬(Countable (sp67)) :=
  propLogic92 _ _ Shared00.fact251 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact198 : ¬(Countable (sp57)) :=
  propLogic22 _ _ _ fact197 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact199 : TopologyByExample.KCSpace (sp67) :=
  propLogic107 _ _ _ _ _ _ _ _ _ _ Shared00.fact230 Shared00.fact254 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact200 : TopologyByExample.UniqueSequentialLimitsSpace (sp67) :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp67)))
private theorem fact201 : ¬(FirstCountableTopology (sp67)) :=
  propLogic17 _ _ _ fact200 fact160 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp67)))
private theorem fact202 : ¬(FirstCountableTopology (sp57)) :=
  propLogic22 _ _ _ fact201 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact203 : ¬(SecondCountableTopology (sp67)) :=
  propLogic2 _ _ fact201 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp67)))
private theorem fact204 : ¬(SecondCountableTopology (sp57)) :=
  propLogic22 _ _ _ fact203 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact205 : ¬(BaireSpace (sp67)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ Shared00.fact240 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact206 : ¬(BaireSpace (sp57)) :=
  propLogic22 _ _ _ fact205 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact207 : T0Space (sp67) :=
  propLogic45 _ _ Shared00.fact258 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact208 : T0Space (sp57) :=
  propLogic27 _ _ _ Shared00.fact414 fact207 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp67)))
private theorem fact209 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic52 _ _ _ Shared01.fact681 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact210 : ¬(T1Space (sp24)) :=
  propLogic51 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact211 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic51 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact212 : ¬(T2Space (sp24)) :=
  propLogic51 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact213 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic52 _ _ _ Shared01.fact667 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact214 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic52 _ _ _ Shared01.fact686 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact215 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic52 _ _ _ Shared01.fact680 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact216 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic52 _ _ _ Shared01.fact654 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact217 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic52 _ _ _ Shared01.fact675 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact218 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic52 _ _ _ Shared01.fact655 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact219 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic52 _ _ _ Shared01.fact658 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact220 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic53 _ _ _ Shared02.fact263 Shared01.fact664 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact221 : CompactSpace (sp24) :=
  propLogic53 _ _ _ Shared02.fact254 Shared01.fact661 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact222 : LocallyCompactSpace (sp24) :=
  propLogic53 _ _ _ Shared02.fact276 Shared01.fact673 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact223 : PrespectralSpace (sp24) :=
  propLogic53 _ _ _ Shared02.fact258 Shared01.fact663 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact224 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic53 _ _ _ Shared02.fact252 Shared01.fact660 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact225 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact226 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic51 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact227 : ¬(Finite (sp24)) :=
  propLogic51 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact228 : ¬(Countable (sp24)) :=
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact229 : ¬(FirstCountableTopology (sp24)) :=
  propLogic52 _ _ _ Shared01.fact670 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact230 : ¬(SecondCountableTopology (sp24)) :=
  propLogic51 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact231 : ¬(BaireSpace (sp24)) :=
  propLogic52 _ _ _ Shared01.fact657 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact232 : T0Space (sp24) :=
  propLogic53 _ _ _ Shared02.fact290 Shared01.fact682 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact233 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic52 _ _ _ Shared03.fact672 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact234 : ¬(T1Space (sp36)) :=
  propLogic51 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact235 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic51 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact236 : ¬(T2Space (sp36)) :=
  propLogic51 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact237 : TopologyByExample.DSpace (sp36) :=
  propLogic53 _ _ _ Shared02.fact266 Shared03.fact656 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact238 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic52 _ _ _ Shared03.fact678 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact239 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic52 _ _ _ Shared03.fact670 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact240 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic52 _ _ _ Shared03.fact629 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact241 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic52 _ _ _ Shared03.fact667 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact242 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic52 _ _ _ Shared03.fact632 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact243 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic52 _ _ _ Shared03.fact634 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact244 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic53 _ _ _ Shared02.fact263 Shared03.fact649 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact245 : CompactSpace (sp36) :=
  propLogic53 _ _ _ Shared02.fact254 Shared03.fact641 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact246 : LocallyCompactSpace (sp36) :=
  propLogic53 _ _ _ Shared02.fact276 Shared03.fact665 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact247 : PrespectralSpace (sp36) :=
  propLogic53 _ _ _ Shared02.fact258 Shared03.fact644 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact248 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic53 _ _ _ Shared02.fact252 Shared03.fact638 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact249 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact250 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic51 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact251 : ¬(Finite (sp36)) :=
  propLogic51 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact252 : ¬(Countable (sp36)) :=
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact253 : ¬(FirstCountableTopology (sp36)) :=
  propLogic52 _ _ _ Shared03.fact662 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact254 : ¬(SecondCountableTopology (sp36)) :=
  propLogic51 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact255 : ¬(BaireSpace (sp36)) :=
  propLogic52 _ _ _ Shared03.fact633 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact256 : T0Space (sp36) :=
  propLogic53 _ _ _ Shared02.fact290 Shared03.fact673 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact257 : TopologyByExample.TDSpace (sp40) :=
  propLogic27 _ _ _ Shared02.fact289 Shared03.fact512 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact258 : ¬(T1Space (sp40)) :=
  propLogic24 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact259 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic22 _ _ _ Shared03.fact508 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact260 : ¬(T2Space (sp40)) :=
  propLogic22 _ _ _ Shared03.fact518 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact261 : TopologyByExample.DSpace (sp40) :=
  propLogic27 _ _ _ Shared02.fact266 Shared03.fact505 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact262 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic22 _ _ _ Shared03.fact135 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact263 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic22 _ _ _ Shared03.fact136 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact264 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic22 _ _ _ Shared03.fact524 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact265 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic22 _ _ _ Shared03.fact125 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact266 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic22 _ _ _ Shared03.fact48 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact267 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic22 _ _ _ Shared03.fact47 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact268 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic27 _ _ _ Shared02.fact263 Shared03.fact85 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact269 : CompactSpace (sp40) :=
  propLogic27 _ _ _ Shared02.fact254 Shared03.fact516 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact270 : LocallyCompactSpace (sp40) :=
  propLogic27 _ _ _ Shared02.fact276 Shared03.fact84 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact271 : PrespectralSpace (sp40) :=
  propLogic27 _ _ _ Shared02.fact258 Shared03.fact83 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact272 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic27 _ _ _ Shared02.fact252 Shared02.fact6 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact273 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic24 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact274 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic22 _ _ _ Shared03.fact522 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact275 : ¬(Finite (sp40)) :=
  propLogic22 _ _ _ Shared02.fact14 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact276 : ¬(Countable (sp40)) :=
  propLogic24 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact277 : ¬(FirstCountableTopology (sp40)) :=
  propLogic22 _ _ _ Shared03.fact109 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact278 : ¬(SecondCountableTopology (sp40)) :=
  propLogic22 _ _ _ Shared03.fact130 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact279 : ¬(BaireSpace (sp40)) :=
  propLogic22 _ _ _ Shared03.fact497 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact280 : T0Space (sp40) :=
  propLogic27 _ _ _ Shared02.fact290 Shared03.fact146 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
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
  propLogic17 _ _ _ fact282 fact289 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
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
  propLogic95 _ _ _ fact286 fact296 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact298 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic10 _ _ _ fact287 fact297 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact299 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic17 _ _ _ fact281 fact288 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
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
private theorem fact313 : TopologyByExample.TDSpace (sp53) :=
  propLogic73 _ _ _ Shared02.fact815 Shared03.fact417 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact314 : ¬(T1Space (sp53)) :=
  propLogic21 _ _ _ Shared02.fact821 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact315 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic21 _ _ _ Shared01.fact434 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact316 : ¬(T2Space (sp53)) :=
  propLogic28 _ _ _ Shared00.fact305 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact317 : TopologyByExample.DSpace (sp53) :=
  propLogic73 _ _ _ Shared03.fact1156 Shared03.fact391 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact318 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic73 _ _ _ Shared01.fact446 Shared03.fact387 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact319 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic28 _ _ _ Shared03.fact422 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact320 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic28 _ _ _ Shared03.fact357 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact321 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic28 _ _ _ Shared03.fact418 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact322 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic28 _ _ _ Shared03.fact361 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact323 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic28 _ _ _ Shared03.fact360 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact324 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic28 _ _ _ Shared03.fact388 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact325 : ¬(CompactSpace (sp53)) :=
  propLogic28 _ _ _ Shared03.fact368 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact326 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic28 _ _ _ Shared03.fact359 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact327 : ¬(PrespectralSpace (sp53)) :=
  propLogic28 _ _ _ Shared03.fact380 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact328 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic21 _ _ _ Shared03.fact1120 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact329 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic28 _ _ _ Shared03.fact410 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact330 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic28 _ _ _ Shared00.fact307 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact331 : ¬(Finite (sp53)) :=
  propLogic28 _ _ _ Shared03.fact393 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact332 : Countable (sp53) :=
  propLogic73 _ _ _ Shared03.fact1242 Shared03.fact364 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact333 : ¬(FirstCountableTopology (sp53)) :=
  propLogic28 _ _ _ Shared03.fact397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact334 : ¬(SecondCountableTopology (sp53)) :=
  propLogic28 _ _ _ Shared03.fact420 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact335 : ¬(BaireSpace (sp53)) :=
  propLogic28 _ _ _ Shared03.fact372 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact336 : T0Space (sp53) :=
  propLogic73 _ _ _ Shared03.fact1170 Shared03.fact425 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact337 : TopologyByExample.TDSpace (sp33) :=
  propLogic15 _ _ fact313 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition338 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h661 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h661
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition339 : Nonempty (sp53) := by
  have h662 : Nonempty TopologyByExample.PosetTwoZeros := condition338
  let : Nonempty TopologyByExample.PosetTwoZeros := h662
  have h660 : Nonempty (sp53) := inferInstance
  exact h660
private theorem fact340 : ¬(T1Space (sp33)) :=
  have _h663 : Nonempty (sp53) := condition339
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact341 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h666 : Nonempty (sp53) := condition339
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact342 : ¬(T2Space (sp33)) :=
  have _h669 : Nonempty (sp53) := condition339
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact343 : TopologyByExample.DSpace (sp33) :=
  propLogic15 _ _ fact317 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact344 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic15 _ _ fact318 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact345 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic13 _ _ fact319 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact346 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic13 _ _ fact320 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact347 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic13 _ _ fact321 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact348 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic13 _ _ fact322 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact349 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic13 _ _ fact323 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact350 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic13 _ _ fact324 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact351 : CompactSpace (sp33) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact352 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic13 _ _ fact326 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact353 : ¬(PrespectralSpace (sp33)) :=
  propLogic13 _ _ fact327 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact354 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic13 _ _ fact328 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact355 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic13 _ _ fact329 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact356 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h698 : Nonempty (sp53) := condition339
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact357 : ¬(Finite (sp33)) :=
  propLogic13 _ _ fact331 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact358 : Countable (sp33) :=
  propLogic15 _ _ fact332 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact359 : ¬(FirstCountableTopology (sp33)) :=
  propLogic13 _ _ fact333 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact360 : ¬(SecondCountableTopology (sp33)) :=
  propLogic13 _ _ fact334 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact361 : ¬(BaireSpace (sp33)) :=
  propLogic13 _ _ fact335 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact362 : T0Space (sp33) :=
  propLogic15 _ _ fact336 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact363 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic21 _ _ _ Shared03.fact43 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact364 : ¬(T1Space (sp49)) :=
  propLogic21 _ _ _ Shared02.fact668 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact365 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic21 _ _ _ Shared02.fact882 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact366 : ¬(T2Space (sp49)) :=
  propLogic28 _ _ _ Shared00.fact305 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact367 : TopologyByExample.DSpace (sp49) :=
  propLogic73 _ _ _ Shared03.fact881 Shared03.fact391 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact368 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic73 _ _ _ Shared03.fact883 Shared03.fact387 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact369 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact422 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact370 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic28 _ _ _ Shared03.fact357 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact371 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact418 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact372 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact361 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact373 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact360 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact374 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact388 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact375 : ¬(CompactSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact368 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact376 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact359 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact377 : ¬(PrespectralSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact380 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact378 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic73 _ _ _ Shared03.fact61 Shared03.fact377 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact379 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact410 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact380 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic28 _ _ _ Shared00.fact307 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact381 : ¬(Finite (sp49)) :=
  propLogic28 _ _ _ Shared03.fact393 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact382 : Countable (sp49) :=
  propLogic73 _ _ _ Shared03.fact93 Shared03.fact364 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact383 : ¬(FirstCountableTopology (sp49)) :=
  propLogic28 _ _ _ Shared03.fact397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact384 : ¬(SecondCountableTopology (sp49)) :=
  propLogic28 _ _ _ Shared03.fact420 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact385 : ¬(BaireSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact372 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact386 : T0Space (sp49) :=
  propLogic73 _ _ _ Shared03.fact42 Shared03.fact425 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact387 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic13 _ _ fact363 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition388 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h764 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h764
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition389 : Nonempty (sp49) := by
  have h765 : Nonempty TopologyByExample.NatTopScottSpace := condition388
  let : Nonempty TopologyByExample.NatTopScottSpace := h765
  have h763 : Nonempty (sp49) := inferInstance
  exact h763
private theorem fact390 : ¬(T1Space (sp30)) :=
  have _h766 : Nonempty (sp49) := condition389
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact391 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h769 : Nonempty (sp49) := condition389
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact392 : ¬(T2Space (sp30)) :=
  have _h772 : Nonempty (sp49) := condition389
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact393 : TopologyByExample.DSpace (sp30) :=
  propLogic15 _ _ fact367 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact394 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic15 _ _ fact368 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact395 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic13 _ _ fact369 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact396 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic13 _ _ fact370 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact397 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic13 _ _ fact371 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact398 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic13 _ _ fact372 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact399 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic13 _ _ fact373 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact400 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic13 _ _ fact374 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact401 : CompactSpace (sp30) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact402 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic13 _ _ fact376 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact403 : ¬(PrespectralSpace (sp30)) :=
  propLogic13 _ _ fact377 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact404 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic15 _ _ fact378 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact405 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic13 _ _ fact379 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact406 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h801 : Nonempty (sp49) := condition389
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact407 : ¬(Finite (sp30)) :=
  propLogic13 _ _ fact381 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact408 : Countable (sp30) :=
  propLogic15 _ _ fact382 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact409 : ¬(FirstCountableTopology (sp30)) :=
  propLogic13 _ _ fact383 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact410 : ¬(SecondCountableTopology (sp30)) :=
  propLogic13 _ _ fact384 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact411 : ¬(BaireSpace (sp30)) :=
  propLogic13 _ _ fact385 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact412 : T0Space (sp30) :=
  propLogic15 _ _ fact386 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact413 : ¬(T1Space (sp21)) :=
  propLogic24 _ _ _ Shared02.fact843 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact414 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic24 _ _ _ Shared00.fact911 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact415 : ¬(T2Space (sp21)) :=
  propLogic24 _ _ _ Shared00.fact917 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact416 : ¬(CompactSpace (sp21)) :=
  propLogic24 _ _ _ Shared03.fact1139 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact417 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic24 _ _ _ Shared00.fact918 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact418 : TopologyByExample.TDSpace (sp29) :=
  propLogic27 _ _ _ Shared02.fact289 Shared03.fact862 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact419 : ¬(T1Space (sp29)) :=
  propLogic24 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact420 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic24 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact421 : ¬(T2Space (sp29)) :=
  propLogic24 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact422 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic22 _ _ _ Shared03.fact849 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact423 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic22 _ _ _ Shared03.fact867 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact424 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic22 _ _ _ Shared03.fact861 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact425 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic22 _ _ _ Shared03.fact829 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact426 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic22 _ _ _ Shared03.fact859 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact427 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic22 _ _ _ Shared03.fact830 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact428 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic22 _ _ _ Shared03.fact835 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact429 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic27 _ _ _ Shared02.fact263 Shared03.fact843 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact430 : CompactSpace (sp29) :=
  propLogic27 _ _ _ Shared02.fact254 Shared03.fact839 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact431 : LocallyCompactSpace (sp29) :=
  propLogic27 _ _ _ Shared02.fact276 Shared03.fact855 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact432 : ¬(PrespectralSpace (sp29)) :=
  propLogic22 _ _ _ Shared03.fact840 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact433 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic22 _ _ _ Shared03.fact837 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact434 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic24 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact435 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic24 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact436 : ¬(Finite (sp29)) :=
  propLogic24 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact437 : ¬(Countable (sp29)) :=
  propLogic24 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact438 : FirstCountableTopology (sp29) :=
  propLogic27 _ _ _ Shared02.fact270 Shared03.fact853 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact439 : ¬(SecondCountableTopology (sp29)) :=
  propLogic24 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact440 : ¬(BaireSpace (sp29)) :=
  propLogic22 _ _ _ Shared03.fact831 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact441 : T0Space (sp29) :=
  propLogic27 _ _ _ Shared02.fact290 Shared03.fact864 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact442 : TopologyByExample.TDSpace (sp20) :=
  propLogic53 _ _ _ Shared02.fact289 Shared03.fact562 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact443 : ¬(T1Space (sp20)) :=
  propLogic51 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact444 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic51 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact445 : ¬(T2Space (sp20)) :=
  propLogic51 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact446 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic52 _ _ _ Shared03.fact552 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact447 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic52 _ _ _ Shared03.fact567 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact448 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic52 _ _ _ Shared03.fact561 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact449 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic52 _ _ _ Shared03.fact542 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic52 _ _ _ Shared03.fact559 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact451 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic52 _ _ _ Shared03.fact543 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact452 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic52 _ _ _ Shared03.fact545 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact453 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic53 _ _ _ Shared02.fact263 Shared03.fact550 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact454 : CompactSpace (sp20) :=
  propLogic53 _ _ _ Shared02.fact254 Shared03.fact548 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact455 : LocallyCompactSpace (sp20) :=
  propLogic53 _ _ _ Shared02.fact276 Shared03.fact557 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact456 : PrespectralSpace (sp20) :=
  propLogic53 _ _ _ Shared02.fact258 Shared03.fact549 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact457 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic52 _ _ _ Shared03.fact546 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact458 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact459 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic51 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : ¬(Finite (sp20)) :=
  propLogic51 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact461 : ¬(Countable (sp20)) :=
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact462 : FirstCountableTopology (sp20) :=
  propLogic53 _ _ _ Shared02.fact270 Shared03.fact554 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact463 : ¬(SecondCountableTopology (sp20)) :=
  propLogic51 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact464 : ¬(BaireSpace (sp20)) :=
  propLogic52 _ _ _ Shared03.fact544 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact465 : T0Space (sp20) :=
  propLogic53 _ _ _ Shared02.fact290 Shared03.fact563 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact466 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic22 _ _ _ Shared02.fact665 («conditional_rule.sum-t-d» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact467 : ¬(T1Space (sp5)) :=
  propLogic22 _ _ _ Shared02.fact669 («conditional_rule.sum-t1» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact468 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic22 _ _ _ Shared02.fact658 («conditional_rule.sum-kc-space» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact469 : ¬(T2Space (sp5)) :=
  propLogic22 _ _ _ Shared02.fact671 («conditional_rule.sum-t2» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact470 : TopologyByExample.DSpace (sp43) :=
  propLogic25 _ _ _ Shared02.fact266 Shared03.fact458 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact471 : TopologyByExample.DSpace (sp5) :=
  propLogic27 _ _ _ fact470 Shared02.fact647 («conditional_rule.sum-d-space» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact472 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic22 _ _ _ Shared02.fact672 («conditional_rule.sum-well-filtered» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic22 _ _ _ Shared02.fact664 («conditional_rule.sum-sober» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact474 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic22 _ _ _ Shared02.fact620 («conditional_rule.sum-alexandrov» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact475 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic22 _ _ _ Shared02.fact662 («conditional_rule.sum-scott» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact476 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic22 _ _ _ Shared02.fact627 («conditional_rule.sum-b-space» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact477 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic22 _ _ _ Shared02.fact633 («conditional_rule.sum-c-space» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact478 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic25 _ _ _ Shared02.fact263 Shared03.fact503 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact479 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic27 _ _ _ fact478 Shared02.fact644 («conditional_rule.sum-core-compact» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact480 : CompactSpace (sp43) :=
  propLogic25 _ _ _ Shared02.fact254 Shared03.fact547 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact481 : CompactSpace (sp5) :=
  propLogic27 _ _ _ fact480 Shared02.fact638 («conditional_rule.sum-compact» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact482 : LocallyCompactSpace (sp43) :=
  propLogic25 _ _ _ Shared02.fact276 Shared03.fact502 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact483 : LocallyCompactSpace (sp5) :=
  propLogic27 _ _ _ fact482 Shared02.fact659 («conditional_rule.sum-locally-compact» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact484 : PrespectralSpace (sp43) :=
  propLogic25 _ _ _ Shared02.fact258 Shared03.fact500 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact485 : PrespectralSpace (sp5) :=
  propLogic27 _ _ _ fact484 Shared02.fact641 («conditional_rule.sum-compact-open-basis» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition486 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h964 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h964
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition487 : Nonempty (sp63) := by
  have h965 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition486
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h965
  have h963 : Nonempty (sp63) := inferInstance
  exact h963
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition488 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h967 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h967
private theorem fact489 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have _h966 : Nonempty (sp63) := condition487
  have _h968 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic66 _ _ _ _ _ Shared03.fact451 («conditional_rule.product-coherent-transfers» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact490 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic24 _ _ _ fact489 («conditional_rule.sum-coherent» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact491 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h973 : Nonempty (sp63) := condition487
  have _h974 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact472 («conditional_rule.product-noetherian» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact492 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic24 _ _ _ fact491 («conditional_rule.sum-noetherian» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact493 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic22 _ _ _ Shared02.fact675 («conditional_rule.sum-zero-dimensional» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact494 : ¬(Finite (sp5)) :=
  propLogic22 _ _ _ Shared02.fact651 («conditional_rule.sum-finite» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact495 : ¬(Countable (sp43)) :=
  have _h983 : Nonempty (sp63) := condition487
  have _h984 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact454 («conditional_rule.product-countable» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact496 : ¬(Countable (sp5)) :=
  propLogic24 _ _ _ fact495 («conditional_rule.sum-countable» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact497 : FirstCountableTopology (sp43) :=
  propLogic25 _ _ _ Shared02.fact270 Shared03.fact467 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact498 : FirstCountableTopology (sp5) :=
  propLogic27 _ _ _ fact497 Shared02.fact656 («conditional_rule.sum-first-countable» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact499 : ¬(SecondCountableTopology (sp43)) :=
  have _h993 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic29 _ _ Shared02.fact282 («conditional_rule.product-second-countable-first-factor» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact500 : ¬(SecondCountableTopology (sp5)) :=
  propLogic24 _ _ _ fact499 («conditional_rule.sum-second-countable» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact501 : ¬(BaireSpace (sp5)) :=
  propLogic22 _ _ _ Shared02.fact632 («conditional_rule.sum-baire» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact502 : T0Space (sp43) :=
  propLogic25 _ _ _ Shared02.fact290 Shared03.fact489 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact503 : T0Space (sp5) :=
  propLogic27 _ _ _ fact502 Shared02.fact667 («conditional_rule.sum-t0» (X := (sp43)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact504 : TopologyByExample.TDSpace (sp31) :=
  propLogic53 _ _ _ Shared02.fact289 Shared03.fact486 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact505 : ¬(T1Space (sp31)) :=
  propLogic51 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact506 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic51 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact507 : ¬(T2Space (sp31)) :=
  propLogic51 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact508 : TopologyByExample.DSpace (sp31) :=
  propLogic53 _ _ _ Shared02.fact266 Shared03.fact459 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact509 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic52 _ _ _ Shared03.fact494 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact510 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic52 _ _ _ Shared03.fact482 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact511 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic52 _ _ _ Shared03.fact436 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact512 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic52 _ _ _ Shared03.fact476 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact513 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic52 _ _ _ Shared03.fact440 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact514 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic52 _ _ _ Shared03.fact449 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact515 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic53 _ _ _ Shared02.fact263 Shared00.fact675 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact516 : CompactSpace (sp31) :=
  propLogic53 _ _ _ Shared02.fact254 Shared00.fact673 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact517 : LocallyCompactSpace (sp31) :=
  propLogic53 _ _ _ Shared02.fact276 Shared00.fact684 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact518 : PrespectralSpace (sp31) :=
  propLogic53 _ _ _ Shared02.fact258 Shared00.fact674 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact519 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic52 _ _ _ Shared03.fact452 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact520 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact521 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic51 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact522 : ¬(Finite (sp31)) :=
  propLogic51 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact523 : ¬(Countable (sp31)) :=
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact524 : FirstCountableTopology (sp31) :=
  propLogic53 _ _ _ Shared02.fact270 Shared03.fact468 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact525 : ¬(SecondCountableTopology (sp31)) :=
  propLogic51 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact526 : ¬(BaireSpace (sp31)) :=
  propLogic52 _ _ _ Shared03.fact447 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact527 : T0Space (sp31) :=
  propLogic53 _ _ _ Shared02.fact290 Shared03.fact490 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact528 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
private theorem fact529 : T2Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact528 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact530 : T1Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact529 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
private theorem fact531 : TopologyByExample.TDSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact530 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.DoubleArrow)))
private theorem fact532 : TopologyByExample.TDSpace (sp52) :=
  propLogic53 _ _ _ fact531 Shared03.fact486 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact533 : T1Space (sp52) :=
  propLogic53 _ _ _ fact530 Shared00.fact693 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact534 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic52 _ _ _ Shared00.fact683 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact535 : ¬(T2Space (sp52)) :=
  propLogic52 _ _ _ Shared00.fact695 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact536 : TopologyByExample.DSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact530 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact537 : TopologyByExample.DSpace (sp52) :=
  propLogic53 _ _ _ fact536 Shared03.fact459 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact538 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic52 _ _ _ Shared03.fact494 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact539 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic52 _ _ _ Shared03.fact482 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact540 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
private theorem fact541 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
private theorem fact542 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic17 _ _ _ fact540 fact541 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact543 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic1 _ _ fact542 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact544 : ¬(AlexandrovDiscrete TopologyByExample.DoubleArrow) :=
  propLogic17 _ _ _ fact530 fact543 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
private theorem fact545 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic51 _ _ _ fact544 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact546 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow) :=
  propLogic11 _ _ _ fact531 fact544 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact547 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic51 _ _ _ fact546 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact548 : ¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow) :=
  propLogic11 _ _ _ fact531 fact544 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact549 : ¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow) :=
  propLogic1 _ _ fact548 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact550 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic51 _ _ _ fact549 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact551 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic51 _ _ _ fact548 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact552 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact553 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h1098 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h1097 : CompactSpace TopologyByExample.DoubleArrow := propLogic0 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact552 h1098
    exact h1097
private theorem fact554 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact553 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact555 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic26 _ _ _ fact529 fact554 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem fact556 : LocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic26 _ _ _ fact555 fact554 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact557 : TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact556 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact558 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic53 _ _ _ fact557 Shared00.fact675 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact559 : CompactSpace (sp52) :=
  propLogic53 _ _ _ fact553 Shared00.fact673 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact560 : LocallyCompactSpace (sp52) :=
  propLogic53 _ _ _ fact556 Shared00.fact684 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact561 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact528 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact562 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic39 _ _ _ _ fact529 fact561 fact554 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
private theorem fact563 : PrespectralSpace TopologyByExample.DoubleArrow :=
  propLogic25 _ _ _ fact562 fact556 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.DoubleArrow)))
private theorem fact564 : PrespectralSpace (sp52) :=
  propLogic53 _ _ _ fact563 Shared00.fact674 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact565 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic52 _ _ _ Shared03.fact452 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact566 : TopologyByExample.SoberSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact529 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.DoubleArrow)))
private theorem fact567 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
private theorem fact568 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
private theorem fact569 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow) :=
  propLogic113 _ _ _ _ fact566 fact567 fact568 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact570 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic51 _ _ _ fact569 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact571 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic52 _ _ _ Shared00.fact697 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact572 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic1 _ _ fact541 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact573 : ¬(Finite (sp52)) :=
  propLogic51 _ _ _ fact572 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact574 : ¬(Countable (sp52)) :=
  propLogic51 _ _ _ fact568 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact575 : FirstCountableTopology (sp52) :=
  propLogic53 _ _ _ fact567 Shared03.fact468 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact576 : ¬(SecondCountableTopology (sp52)) :=
  propLogic51 _ _ _ fact541 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact577 : ¬(BaireSpace (sp52)) :=
  propLogic52 _ _ _ Shared03.fact447 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact578 : T0Space TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact530 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
private theorem fact579 : T0Space (sp52) :=
  propLogic53 _ _ _ fact578 Shared03.fact490 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact580 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic51 _ _ _ Shared03.fact949 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact581 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic22 _ _ _ fact580 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact582 : ¬(T1Space (sp2)) :=
  propLogic24 _ _ _ Shared03.fact304 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact583 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic24 _ _ _ Shared03.fact298 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact584 : ¬(T2Space (sp2)) :=
  propLogic24 _ _ _ Shared03.fact305 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact585 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic24 _ _ _ Shared03.fact101 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact586 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic24 _ _ _ Shared03.fact301 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact587 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic24 _ _ _ Shared03.fact302 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact588 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic51 _ _ _ Shared03.fact950 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact589 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic22 _ _ _ fact588 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact590 : TopologyByExample.CSpace (sp41) :=
  propLogic25 _ _ _ Shared02.fact251 Shared03.fact310 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact591 : TopologyByExample.DSpace (sp41) :=
  propLogic25 _ _ _ Shared02.fact266 Shared03.fact317 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact592 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic37 _ _ _ fact590 fact591 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp41)))
private theorem fact593 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic53 _ _ _ Shared03.fact996 fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact594 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic27 _ _ _ Shared03.fact299 fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact595 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic51 _ _ _ Shared03.fact953 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact596 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic22 _ _ _ fact595 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact597 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic51 _ _ _ Shared03.fact952 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact598 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic22 _ _ _ fact597 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact599 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic25 _ _ _ Shared02.fact263 Shared03.fact315 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact600 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic53 _ _ _ Shared03.fact972 fact599 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact601 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic27 _ _ _ Shared03.fact88 fact600 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact602 : CompactSpace (sp41) :=
  propLogic25 _ _ _ Shared02.fact254 Shared03.fact312 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact603 : CompactSpace (sp11) :=
  propLogic53 _ _ _ Shared03.fact1260 fact602 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact604 : CompactSpace (sp2) :=
  propLogic27 _ _ _ Shared03.fact294 fact603 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact605 : LocallyCompactSpace (sp41) :=
  propLogic25 _ _ _ Shared02.fact276 Shared03.fact314 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact606 : LocallyCompactSpace (sp11) :=
  propLogic53 _ _ _ Shared03.fact971 fact605 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact607 : LocallyCompactSpace (sp2) :=
  propLogic27 _ _ _ Shared03.fact87 fact606 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact608 : PrespectralSpace (sp41) :=
  propLogic25 _ _ _ Shared02.fact258 Shared03.fact313 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact609 : PrespectralSpace (sp11) :=
  propLogic53 _ _ _ Shared03.fact970 fact608 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact610 : PrespectralSpace (sp2) :=
  propLogic27 _ _ _ Shared03.fact295 fact609 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition611 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1208 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1208
private theorem fact612 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  have _h1207 : Nonempty (sp63) := condition487
  have _h1209 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic66 _ _ _ _ _ Shared03.fact311 («conditional_rule.product-coherent-transfers» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact613 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic52 _ _ _ fact612 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact614 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic22 _ _ _ fact613 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact615 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  have _h1216 : Nonempty (sp63) := condition487
  have _h1217 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic24 _ _ _ Shared02.fact267 («conditional_rule.product-noetherian» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact616 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic52 _ _ _ fact615 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact617 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic22 _ _ _ fact616 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact618 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic24 _ _ _ Shared03.fact307 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact619 : ¬(Finite (sp2)) :=
  propLogic24 _ _ _ Shared03.fact296 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact620 : ¬(Countable (sp41)) :=
  have _h1228 : Nonempty (sp63) := condition487
  have _h1229 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic24 _ _ _ Shared02.fact265 («conditional_rule.product-countable» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact621 : ¬(Countable (sp11)) :=
  propLogic52 _ _ _ fact620 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact622 : ¬(Countable (sp2)) :=
  propLogic22 _ _ _ fact621 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact623 : FirstCountableTopology (sp41) :=
  propLogic25 _ _ _ Shared02.fact270 Shared03.fact319 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact624 : FirstCountableTopology (sp11) :=
  propLogic53 _ _ _ Shared03.fact979 fact623 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact625 : FirstCountableTopology (sp2) :=
  propLogic27 _ _ _ Shared03.fact297 fact624 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact626 : ¬(SecondCountableTopology (sp41)) :=
  have _h1242 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic29 _ _ Shared02.fact282 («conditional_rule.product-second-countable-first-factor» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact627 : ¬(SecondCountableTopology (sp11)) :=
  propLogic52 _ _ _ fact626 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact628 : ¬(SecondCountableTopology (sp2)) :=
  propLogic22 _ _ _ fact627 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact629 : ¬(BaireSpace (sp2)) :=
  propLogic24 _ _ _ Shared03.fact291 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact630 : T0Space (sp41) :=
  propLogic25 _ _ _ Shared02.fact290 Shared03.fact324 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact631 : T0Space (sp11) :=
  propLogic53 _ _ _ Shared03.fact948 fact630 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact632 : T0Space (sp2) :=
  propLogic27 _ _ _ Shared03.fact147 fact631 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp11)))
private theorem fact633 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic52 _ _ _ Shared01.fact1135 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact634 : ¬(T1Space (sp4)) :=
  propLogic51 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact635 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact636 : ¬(T2Space (sp4)) :=
  propLogic51 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact637 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic52 _ _ _ Shared01.fact1125 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact638 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic52 _ _ _ Shared01.fact1139 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact639 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic52 _ _ _ Shared01.fact1134 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact640 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic52 _ _ _ Shared01.fact1106 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact641 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic53 _ _ _ Shared02.fact280 Shared01.fact1132 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact642 : TopologyByExample.BSpace (sp4) :=
  propLogic53 _ _ _ Shared02.fact243 Shared01.fact1109 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact643 : TopologyByExample.CSpace (sp4) :=
  propLogic53 _ _ _ Shared02.fact251 Shared01.fact1113 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact644 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic53 _ _ _ Shared02.fact263 Shared01.fact1123 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact645 : CompactSpace (sp4) :=
  propLogic53 _ _ _ Shared02.fact254 Shared01.fact1118 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact646 : LocallyCompactSpace (sp4) :=
  propLogic53 _ _ _ Shared02.fact276 Shared01.fact1129 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact647 : PrespectralSpace (sp4) :=
  propLogic53 _ _ _ Shared02.fact258 Shared01.fact1121 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact648 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic52 _ _ _ Shared01.fact1114 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact649 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact650 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact651 : ¬(Finite (sp4)) :=
  propLogic51 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact652 : ¬(Countable (sp4)) :=
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact653 : FirstCountableTopology (sp4) :=
  propLogic53 _ _ _ Shared02.fact270 Shared01.fact1126 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact654 : ¬(SecondCountableTopology (sp4)) :=
  propLogic51 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact655 : ¬(BaireSpace (sp4)) :=
  propLogic52 _ _ _ Shared01.fact1110 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact656 : T0Space (sp4) :=
  propLogic53 _ _ _ Shared02.fact290 Shared01.fact1136 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact657 : TopologyByExample.TDSpace (sp41) :=
  propLogic25 _ _ _ Shared02.fact289 Shared03.fact325 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact658 : TopologyByExample.TDSpace (sp16) :=
  propLogic27 _ _ _ Shared03.fact303 fact657 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact659 : ¬(T1Space (sp16)) :=
  propLogic24 _ _ _ Shared03.fact304 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact660 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic24 _ _ _ Shared03.fact298 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact661 : ¬(T2Space (sp16)) :=
  propLogic24 _ _ _ Shared03.fact305 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact662 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic24 _ _ _ Shared03.fact101 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact663 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic24 _ _ _ Shared03.fact301 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact664 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic24 _ _ _ Shared03.fact302 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact665 : AlexandrovDiscrete (sp63) :=
  propLogic83 _ _ _ Shared02.fact239 Shared03.fact217 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact666 : AlexandrovDiscrete (sp41) :=
  propLogic25 _ _ _ fact665 Shared03.fact308 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact667 : AlexandrovDiscrete (sp16) :=
  propLogic27 _ _ _ Shared03.fact86 fact666 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact668 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic27 _ _ _ Shared03.fact299 fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact669 : TopologyByExample.BSpace (sp41) :=
  propLogic25 _ _ _ Shared02.fact243 Shared03.fact309 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact670 : TopologyByExample.BSpace (sp16) :=
  propLogic27 _ _ _ Shared03.fact290 fact669 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact671 : TopologyByExample.CSpace (sp16) :=
  propLogic27 _ _ _ Shared03.fact292 fact590 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact672 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic27 _ _ _ Shared03.fact88 fact599 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact673 : CompactSpace (sp16) :=
  propLogic27 _ _ _ Shared03.fact294 fact602 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact674 : LocallyCompactSpace (sp16) :=
  propLogic27 _ _ _ Shared03.fact87 fact605 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact675 : PrespectralSpace (sp16) :=
  propLogic27 _ _ _ Shared03.fact295 fact608 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact676 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic22 _ _ _ fact612 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact677 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic22 _ _ _ fact615 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact678 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic24 _ _ _ Shared03.fact307 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact679 : ¬(Finite (sp16)) :=
  propLogic24 _ _ _ Shared03.fact296 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact680 : ¬(Countable (sp16)) :=
  propLogic22 _ _ _ fact620 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact681 : FirstCountableTopology (sp16) :=
  propLogic27 _ _ _ Shared03.fact297 fact623 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact682 : ¬(SecondCountableTopology (sp16)) :=
  propLogic22 _ _ _ fact626 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact683 : ¬(BaireSpace (sp16)) :=
  propLogic24 _ _ _ Shared03.fact291 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact684 : T0Space (sp16) :=
  propLogic27 _ _ _ Shared03.fact147 fact630 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact685 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic22 _ _ _ Shared02.fact1251 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact686 : ¬(T1Space (sp18)) :=
  propLogic24 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact687 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic24 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact688 : ¬(T2Space (sp18)) :=
  propLogic24 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact689 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic22 _ _ _ Shared02.fact1246 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact690 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic22 _ _ _ Shared02.fact1253 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact691 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic22 _ _ _ Shared02.fact1250 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact692 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic22 _ _ _ Shared02.fact1234 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact693 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic27 _ _ _ Shared02.fact280 Shared02.fact1249 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact694 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic22 _ _ _ Shared02.fact1237 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact695 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic22 _ _ _ Shared02.fact1239 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact696 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic27 _ _ _ Shared02.fact263 Shared02.fact1245 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact697 : ¬(CompactSpace (sp18)) :=
  propLogic22 _ _ _ Shared02.fact1243 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact698 : LocallyCompactSpace (sp18) :=
  propLogic27 _ _ _ Shared02.fact276 Shared02.fact1248 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact699 : ¬(PrespectralSpace (sp18)) :=
  propLogic22 _ _ _ Shared02.fact1244 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact700 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic27 _ _ _ Shared02.fact252 Shared02.fact1241 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact701 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic24 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact702 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic24 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact703 : ¬(Finite (sp18)) :=
  propLogic24 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact704 : ¬(Countable (sp18)) :=
  propLogic24 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact705 : FirstCountableTopology (sp18) :=
  propLogic27 _ _ _ Shared02.fact270 Shared02.fact1247 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact706 : ¬(SecondCountableTopology (sp18)) :=
  propLogic24 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact707 : ¬(BaireSpace (sp18)) :=
  propLogic22 _ _ _ Shared02.fact1238 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact708 : T0Space (sp18) :=
  propLogic27 _ _ _ Shared02.fact290 Shared02.fact1252 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact709 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1167 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact710 : ¬(T1Space (sp48)) :=
  propLogic21 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact711 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic21 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact712 : ¬(T2Space (sp48)) :=
  propLogic21 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact713 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1137 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact714 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1164 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact715 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1165 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact716 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1111 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact717 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic73 _ _ _ Shared02.fact280 Shared03.fact1152 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact718 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1114 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact719 : TopologyByExample.CSpace (sp48) :=
  propLogic73 _ _ _ Shared02.fact251 Shared03.fact1127 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact720 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic73 _ _ _ Shared02.fact263 Shared03.fact1129 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact721 : ¬(CompactSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1139 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact722 : LocallyCompactSpace (sp48) :=
  propLogic73 _ _ _ Shared02.fact276 Shared03.fact1128 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact723 : ¬(PrespectralSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1113 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact724 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic73 _ _ _ Shared02.fact252 Shared02.fact1240 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact725 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic21 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact726 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic21 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact727 : ¬(Finite (sp48)) :=
  propLogic21 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact728 : ¬(Countable (sp48)) :=
  propLogic21 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact729 : FirstCountableTopology (sp48) :=
  propLogic73 _ _ _ Shared02.fact270 Shared03.fact1142 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact730 : ¬(SecondCountableTopology (sp48)) :=
  propLogic21 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact731 : ¬(BaireSpace (sp48)) :=
  propLogic28 _ _ _ Shared03.fact1116 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact732 : T0Space (sp48) :=
  propLogic73 _ _ _ Shared02.fact290 Shared03.fact1108 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact733 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic13 _ _ fact685 («conditional_rule.open-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition734 : Nonempty (sp18) := by
  have h1458 : Nonempty (sp63) := condition487
  let : Nonempty (sp63) := h1458
  have h1457 : Nonempty (sp18) := inferInstance
  exact h1457
private theorem fact735 : ¬(T1Space (sp3)) :=
  have _h1459 : Nonempty (sp18) := condition734
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp18)))
private theorem fact736 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1462 : Nonempty (sp18) := condition734
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp18)))
private theorem fact737 : ¬(T2Space (sp3)) :=
  have _h1465 : Nonempty (sp18) := condition734
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp18)))
private theorem fact738 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic13 _ _ fact689 («conditional_rule.open-extension-d-space» (X := (sp18)))
private theorem fact739 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic13 _ _ fact690 («conditional_rule.open-extension-well-filtered» (X := (sp18)))
private theorem fact740 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic13 _ _ fact691 («conditional_rule.open-extension-sober» (X := (sp18)))
private theorem fact741 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic13 _ _ fact692 («conditional_rule.open-extension-alexandrov» (X := (sp18)))
private theorem fact742 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic15 _ _ fact693 («conditional_rule.open-extension-scott» (X := (sp18)))
private theorem fact743 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic13 _ _ fact694 («conditional_rule.open-extension-b-space» (X := (sp18)))
private theorem fact744 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic13 _ _ fact695 («conditional_rule.open-extension-c-space» (X := (sp18)))
private theorem fact745 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic15 _ _ fact696 («conditional_rule.open-extension-core-compact» (X := (sp18)))
private theorem fact746 : CompactSpace (sp3) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp18)))
private theorem fact747 : LocallyCompactSpace (sp3) :=
  propLogic15 _ _ fact698 («conditional_rule.open-extension-locally-compact» (X := (sp18)))
private theorem fact748 : ¬(PrespectralSpace (sp3)) :=
  propLogic13 _ _ fact699 («conditional_rule.open-extension-compact-open-basis» (X := (sp18)))
private theorem fact749 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic15 _ _ fact700 («conditional_rule.open-extension-coherent» (X := (sp18)))
private theorem fact750 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic13 _ _ fact701 («conditional_rule.open-extension-noetherian» (X := (sp18)))
private theorem fact751 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1494 : Nonempty (sp18) := condition734
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact752 : ¬(Finite (sp3)) :=
  propLogic13 _ _ fact703 («conditional_rule.open-extension-finite» (X := (sp18)))
private theorem fact753 : ¬(Countable (sp3)) :=
  propLogic13 _ _ fact704 («conditional_rule.open-extension-countable» (X := (sp18)))
private theorem fact754 : FirstCountableTopology (sp3) :=
  propLogic15 _ _ fact705 («conditional_rule.open-extension-first-countable» (X := (sp18)))
private theorem fact755 : ¬(SecondCountableTopology (sp3)) :=
  propLogic13 _ _ fact706 («conditional_rule.open-extension-second-countable» (X := (sp18)))
private theorem fact756 : ¬(BaireSpace (sp3)) :=
  propLogic13 _ _ fact707 («conditional_rule.open-extension-baire» (X := (sp18)))
private theorem fact757 : T0Space (sp3) :=
  propLogic15 _ _ fact708 («conditional_rule.open-extension-t0» (X := (sp18)))
private theorem fact758 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic13 _ _ fact709 («conditional_rule.open-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition759 : Nonempty (sp48) := by
  have h1512 : Nonempty (sp63) := condition487
  let : Nonempty (sp63) := h1512
  have h1511 : Nonempty (sp48) := inferInstance
  exact h1511
private theorem fact760 : ¬(T1Space (sp27)) :=
  have _h1513 : Nonempty (sp48) := condition759
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp48)))
private theorem fact761 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h1516 : Nonempty (sp48) := condition759
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp48)))
private theorem fact762 : ¬(T2Space (sp27)) :=
  have _h1519 : Nonempty (sp48) := condition759
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp48)))
private theorem fact763 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic13 _ _ fact713 («conditional_rule.open-extension-d-space» (X := (sp48)))
private theorem fact764 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic13 _ _ fact714 («conditional_rule.open-extension-well-filtered» (X := (sp48)))
private theorem fact765 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic13 _ _ fact715 («conditional_rule.open-extension-sober» (X := (sp48)))
private theorem fact766 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic13 _ _ fact716 («conditional_rule.open-extension-alexandrov» (X := (sp48)))
private theorem fact767 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic15 _ _ fact717 («conditional_rule.open-extension-scott» (X := (sp48)))
private theorem fact768 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic13 _ _ fact718 («conditional_rule.open-extension-b-space» (X := (sp48)))
private theorem fact769 : TopologyByExample.CSpace (sp27) :=
  propLogic15 _ _ fact719 («conditional_rule.open-extension-c-space» (X := (sp48)))
private theorem fact770 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic15 _ _ fact720 («conditional_rule.open-extension-core-compact» (X := (sp48)))
private theorem fact771 : CompactSpace (sp27) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp48)))
private theorem fact772 : LocallyCompactSpace (sp27) :=
  propLogic15 _ _ fact722 («conditional_rule.open-extension-locally-compact» (X := (sp48)))
private theorem fact773 : ¬(PrespectralSpace (sp27)) :=
  propLogic13 _ _ fact723 («conditional_rule.open-extension-compact-open-basis» (X := (sp48)))
private theorem fact774 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic15 _ _ fact724 («conditional_rule.open-extension-coherent» (X := (sp48)))
private theorem fact775 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic13 _ _ fact725 («conditional_rule.open-extension-noetherian» (X := (sp48)))
private theorem fact776 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h1548 : Nonempty (sp48) := condition759
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact777 : ¬(Finite (sp27)) :=
  propLogic13 _ _ fact727 («conditional_rule.open-extension-finite» (X := (sp48)))
private theorem fact778 : ¬(Countable (sp27)) :=
  propLogic13 _ _ fact728 («conditional_rule.open-extension-countable» (X := (sp48)))
private theorem fact779 : FirstCountableTopology (sp27) :=
  propLogic15 _ _ fact729 («conditional_rule.open-extension-first-countable» (X := (sp48)))
private theorem fact780 : ¬(SecondCountableTopology (sp27)) :=
  propLogic13 _ _ fact730 («conditional_rule.open-extension-second-countable» (X := (sp48)))
private theorem fact781 : ¬(BaireSpace (sp27)) :=
  propLogic13 _ _ fact731 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact782 : T0Space (sp27) :=
  propLogic15 _ _ fact732 («conditional_rule.open-extension-t0» (X := (sp48)))
private theorem fact783 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic52 _ _ _ Shared02.fact665 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : ¬(T1Space (sp35)) :=
  propLogic51 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact785 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic51 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact786 : ¬(T2Space (sp35)) :=
  propLogic51 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact787 : TopologyByExample.DSpace (sp35) :=
  propLogic53 _ _ _ Shared02.fact266 Shared02.fact647 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact788 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic52 _ _ _ Shared02.fact672 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact789 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic52 _ _ _ Shared02.fact664 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact790 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic52 _ _ _ Shared02.fact620 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact791 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic52 _ _ _ Shared02.fact662 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact792 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic52 _ _ _ Shared02.fact627 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact793 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic52 _ _ _ Shared02.fact633 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact794 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic53 _ _ _ Shared02.fact263 Shared02.fact644 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact795 : CompactSpace (sp35) :=
  propLogic53 _ _ _ Shared02.fact254 Shared02.fact638 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact796 : LocallyCompactSpace (sp35) :=
  propLogic53 _ _ _ Shared02.fact276 Shared02.fact659 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact797 : PrespectralSpace (sp35) :=
  propLogic53 _ _ _ Shared02.fact258 Shared02.fact641 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact798 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic53 _ _ _ Shared02.fact252 Shared02.fact636 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact799 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact800 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic51 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact801 : ¬(Finite (sp35)) :=
  propLogic51 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact802 : ¬(Countable (sp35)) :=
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact803 : FirstCountableTopology (sp35) :=
  propLogic53 _ _ _ Shared02.fact270 Shared02.fact656 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact804 : ¬(SecondCountableTopology (sp35)) :=
  propLogic51 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact805 : ¬(BaireSpace (sp35)) :=
  propLogic52 _ _ _ Shared02.fact632 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact806 : T0Space (sp35) :=
  propLogic53 _ _ _ Shared02.fact290 Shared02.fact667 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact807 : TopologyByExample.TDSpace (sp56) :=
  propLogic27 _ _ _ Shared02.fact289 Shared03.fact484 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact808 : ¬(T1Space (sp56)) :=
  propLogic24 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact809 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic22 _ _ _ Shared03.fact663 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact810 : ¬(T2Space (sp56)) :=
  propLogic22 _ _ _ Shared03.fact676 («conditional_rule.sum-t2» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact811 : TopologyByExample.DSpace (sp56) :=
  propLogic27 _ _ _ Shared02.fact266 Shared03.fact457 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact812 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic22 _ _ _ Shared03.fact480 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact813 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic22 _ _ _ Shared03.fact481 («conditional_rule.sum-sober» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact814 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic22 _ _ _ Shared03.fact627 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact815 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic22 _ _ _ Shared03.fact666 («conditional_rule.sum-scott» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact816 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic22 _ _ _ Shared03.fact631 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact817 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic22 _ _ _ Shared03.fact630 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact818 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic27 _ _ _ Shared02.fact263 Shared03.fact646 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact819 : CompactSpace (sp56) :=
  propLogic27 _ _ _ Shared02.fact254 Shared03.fact639 («conditional_rule.sum-compact» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact820 : LocallyCompactSpace (sp56) :=
  propLogic27 _ _ _ Shared02.fact276 Shared03.fact645 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact821 : PrespectralSpace (sp56) :=
  propLogic27 _ _ _ Shared02.fact258 Shared03.fact642 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact822 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic27 _ _ _ Shared02.fact252 Shared01.fact171 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact823 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic24 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact824 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic22 _ _ _ Shared03.fact680 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact825 : ¬(Finite (sp56)) :=
  propLogic22 _ _ _ Shared03.fact659 («conditional_rule.sum-finite» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact826 : ¬(Countable (sp56)) :=
  propLogic24 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact827 : FirstCountableTopology (sp56) :=
  propLogic27 _ _ _ Shared02.fact270 Shared03.fact465 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact828 : ¬(SecondCountableTopology (sp56)) :=
  propLogic24 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact829 : ¬(BaireSpace (sp56)) :=
  propLogic22 _ _ _ Shared03.fact446 («conditional_rule.sum-baire» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact830 : T0Space (sp56) :=
  propLogic27 _ _ _ Shared02.fact290 Shared03.fact488 («conditional_rule.sum-t0» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact831 : TopologyByExample.TDSpace (sp66) :=
  propLogic27 _ _ _ fact531 Shared03.fact484 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact832 : T1Space (sp66) :=
  propLogic27 _ _ _ fact530 Shared03.fact443 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact833 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact663 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact834 : ¬(T2Space (sp66)) :=
  propLogic22 _ _ _ Shared03.fact676 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact835 : TopologyByExample.DSpace (sp66) :=
  propLogic27 _ _ _ fact536 Shared03.fact457 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact836 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact480 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact837 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact481 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact838 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic22 _ _ _ Shared03.fact627 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact839 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact666 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact840 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact631 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact841 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact630 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact842 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic27 _ _ _ fact557 Shared03.fact646 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact843 : CompactSpace (sp66) :=
  propLogic27 _ _ _ fact553 Shared03.fact639 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact844 : LocallyCompactSpace (sp66) :=
  propLogic27 _ _ _ fact556 Shared03.fact645 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact845 : PrespectralSpace (sp66) :=
  propLogic27 _ _ _ fact563 Shared03.fact642 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact846 : TopologyByExample.KCSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact529 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleArrow)))
private theorem fact847 : TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact846 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleArrow)))
private theorem fact848 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic27 _ _ _ fact847 Shared01.fact171 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact849 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic24 _ _ _ fact569 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact850 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact680 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact851 : ¬(Finite (sp66)) :=
  propLogic22 _ _ _ Shared03.fact659 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact852 : ¬(Countable (sp66)) :=
  propLogic24 _ _ _ fact568 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact853 : FirstCountableTopology (sp66) :=
  propLogic27 _ _ _ fact567 Shared03.fact465 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact854 : ¬(SecondCountableTopology (sp66)) :=
  propLogic24 _ _ _ fact541 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact855 : ¬(BaireSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact446 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact856 : T0Space (sp66) :=
  propLogic27 _ _ _ fact578 Shared03.fact488 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact857 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic52 _ _ _ Shared02.fact1132 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact858 : ¬(T1Space (sp19)) :=
  propLogic51 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact859 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic51 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact860 : ¬(T2Space (sp19)) :=
  propLogic51 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact861 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic52 _ _ _ Shared02.fact1124 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact862 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic52 _ _ _ Shared02.fact1136 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact863 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic52 _ _ _ Shared02.fact1131 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact864 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic52 _ _ _ Shared02.fact1107 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact865 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic53 _ _ _ Shared02.fact280 Shared02.fact1129 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact866 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic52 _ _ _ Shared02.fact1110 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact867 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic52 _ _ _ Shared02.fact1112 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact868 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic53 _ _ _ Shared02.fact263 Shared02.fact1123 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact869 : CompactSpace (sp19) :=
  propLogic53 _ _ _ Shared02.fact254 Shared02.fact1118 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact870 : LocallyCompactSpace (sp19) :=
  propLogic53 _ _ _ Shared02.fact276 Shared02.fact1127 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact871 : PrespectralSpace (sp19) :=
  propLogic53 _ _ _ Shared02.fact258 Shared02.fact1120 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact872 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic53 _ _ _ Shared02.fact252 Shared02.fact1116 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact873 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact874 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic51 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact875 : ¬(Finite (sp19)) :=
  propLogic51 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact876 : ¬(Countable (sp19)) :=
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact877 : FirstCountableTopology (sp19) :=
  propLogic53 _ _ _ Shared02.fact270 Shared02.fact1125 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact878 : ¬(SecondCountableTopology (sp19)) :=
  propLogic51 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact879 : ¬(BaireSpace (sp19)) :=
  propLogic52 _ _ _ Shared02.fact1111 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact880 : T0Space (sp19) :=
  propLogic53 _ _ _ Shared02.fact290 Shared02.fact1133 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact881 : TopologyByExample.TDSpace (sp13) :=
  propLogic53 _ _ _ Shared02.fact289 Shared02.fact601 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact882 : ¬(T1Space (sp13)) :=
  propLogic51 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact883 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic51 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact884 : ¬(T2Space (sp13)) :=
  propLogic51 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact885 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic52 _ _ _ Shared02.fact581 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact886 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic52 _ _ _ Shared02.fact607 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact887 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic52 _ _ _ Shared02.fact597 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact888 : AlexandrovDiscrete (sp13) :=
  propLogic53 _ _ _ fact665 Shared02.fact551 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact889 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic52 _ _ _ Shared02.fact593 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact890 : TopologyByExample.BSpace (sp13) :=
  propLogic53 _ _ _ Shared02.fact243 Shared02.fact554 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact891 : TopologyByExample.CSpace (sp13) :=
  propLogic53 _ _ _ Shared02.fact251 Shared02.fact561 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact892 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic53 _ _ _ Shared02.fact263 Shared02.fact576 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact893 : CompactSpace (sp13) :=
  propLogic53 _ _ _ Shared02.fact254 Shared02.fact568 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact894 : LocallyCompactSpace (sp13) :=
  propLogic53 _ _ _ Shared02.fact276 Shared02.fact592 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact895 : PrespectralSpace (sp13) :=
  propLogic53 _ _ _ Shared02.fact258 Shared02.fact571 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact896 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic53 _ _ _ Shared02.fact252 Shared02.fact565 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact897 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact898 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic51 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact899 : ¬(Finite (sp13)) :=
  propLogic51 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact900 : ¬(Countable (sp13)) :=
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact901 : FirstCountableTopology (sp13) :=
  propLogic53 _ _ _ Shared02.fact270 Shared02.fact587 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact902 : ¬(SecondCountableTopology (sp13)) :=
  propLogic51 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact903 : ¬(BaireSpace (sp13)) :=
  propLogic52 _ _ _ Shared02.fact558 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact904 : T0Space (sp13) :=
  propLogic53 _ _ _ Shared02.fact290 Shared02.fact602 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact905 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic52 _ _ _ Shared00.fact1104 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact906 : ¬(T1Space (sp22)) :=
  propLogic51 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact907 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic51 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact908 : ¬(T2Space (sp22)) :=
  propLogic51 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact909 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic52 _ _ _ Shared00.fact1092 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact910 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic52 _ _ _ Shared00.fact1108 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact911 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic52 _ _ _ Shared00.fact1103 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact912 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic52 _ _ _ Shared00.fact1080 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact913 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic53 _ _ _ Shared02.fact280 Shared00.fact1098 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact914 : TopologyByExample.BSpace (sp22) :=
  propLogic53 _ _ _ Shared02.fact243 Shared00.fact1082 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact915 : TopologyByExample.CSpace (sp22) :=
  propLogic53 _ _ _ Shared02.fact251 Shared00.fact1085 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact916 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic53 _ _ _ Shared02.fact263 Shared00.fact1090 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact917 : CompactSpace (sp22) :=
  propLogic53 _ _ _ Shared02.fact254 Shared00.fact1088 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact918 : LocallyCompactSpace (sp22) :=
  propLogic53 _ _ _ Shared02.fact276 Shared00.fact1096 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact919 : PrespectralSpace (sp22) :=
  propLogic53 _ _ _ Shared02.fact258 Shared00.fact1089 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact920 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic53 _ _ _ Shared02.fact252 Shared00.fact1087 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact921 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact922 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic51 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact923 : ¬(Finite (sp22)) :=
  propLogic51 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact924 : ¬(Countable (sp22)) :=
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact925 : FirstCountableTopology (sp22) :=
  propLogic53 _ _ _ Shared02.fact270 Shared00.fact1094 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact926 : ¬(SecondCountableTopology (sp22)) :=
  propLogic51 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact927 : ¬(BaireSpace (sp22)) :=
  propLogic52 _ _ _ Shared00.fact1083 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact928 : T0Space (sp22) :=
  propLogic53 _ _ _ Shared02.fact290 Shared00.fact1105 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact929 : TopologyByExample.TDSpace (sp50) :=
  propLogic27 _ _ _ Shared02.fact289 Shared03.fact303 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact930 : ¬(T1Space (sp50)) :=
  propLogic24 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact931 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic24 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact932 : ¬(T2Space (sp50)) :=
  propLogic24 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact933 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic22 _ _ _ Shared03.fact101 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact934 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic22 _ _ _ Shared03.fact301 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact935 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic22 _ _ _ Shared03.fact302 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact936 : AlexandrovDiscrete (sp50) :=
  propLogic27 _ _ _ fact665 Shared03.fact86 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact937 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic27 _ _ _ Shared02.fact280 Shared03.fact299 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact938 : TopologyByExample.BSpace (sp50) :=
  propLogic27 _ _ _ Shared02.fact243 Shared03.fact290 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact939 : TopologyByExample.CSpace (sp50) :=
  propLogic27 _ _ _ Shared02.fact251 Shared03.fact292 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact940 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic27 _ _ _ Shared02.fact263 Shared03.fact88 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact941 : CompactSpace (sp50) :=
  propLogic27 _ _ _ Shared02.fact254 Shared03.fact294 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact942 : LocallyCompactSpace (sp50) :=
  propLogic27 _ _ _ Shared02.fact276 Shared03.fact87 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact943 : PrespectralSpace (sp50) :=
  propLogic27 _ _ _ Shared02.fact258 Shared03.fact295 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact944 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic27 _ _ _ Shared02.fact252 Shared03.fact293 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact945 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic24 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact946 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic24 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact947 : ¬(Finite (sp50)) :=
  propLogic24 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact948 : ¬(Countable (sp50)) :=
  propLogic24 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact949 : FirstCountableTopology (sp50) :=
  propLogic27 _ _ _ Shared02.fact270 Shared03.fact297 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact950 : ¬(SecondCountableTopology (sp50)) :=
  propLogic24 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact951 : ¬(BaireSpace (sp50)) :=
  propLogic22 _ _ _ Shared03.fact291 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact952 : T0Space (sp50) :=
  propLogic27 _ _ _ Shared02.fact290 Shared03.fact147 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact953 : TopologyByExample.TDSpace (sp59) :=
  propLogic26 _ _ _ Shared00.fact256 Shared03.fact325 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition954 : Nonempty TopologyByExample.ErdosSpace := by
  have h1905 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1905
private theorem fact955 : ¬(T1Space (sp59)) :=
  have _h1906 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1907 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic28 _ _ _ Shared03.fact326 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact956 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1910 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1911 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic60 _ _ _ Shared03.fact320 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact957 : ¬(T2Space (sp59)) :=
  have _h1914 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1915 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic28 _ _ _ Shared03.fact327 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact958 : TopologyByExample.DSpace (sp59) :=
  propLogic26 _ _ _ Shared00.fact252 Shared03.fact317 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact959 : TopologyByExample.SoberSpace (sp59) :=
  propLogic26 _ _ _ Shared00.fact249 Shared03.fact323 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact960 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic3 _ _ fact959 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp59)))
private theorem fact961 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h1924 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1925 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic21 _ _ _ Shared00.fact234 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact962 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h1928 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1929 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic30 _ _ _ _ _ Shared00.fact257 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact963 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h1932 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1933 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic21 _ _ _ Shared00.fact237 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact964 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h1936 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1937 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic21 _ _ _ Shared00.fact246 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact965 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  have _h1940 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1941 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic21 _ _ _ Shared00.fact250 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact966 : ¬(CompactSpace (sp59)) :=
  have _h1944 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1945 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic21 _ _ _ Shared00.fact248 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact967 : ¬(LocallyCompactSpace (sp59)) :=
  have _h1948 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1949 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic58 _ _ _ Shared00.fact245 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact968 : ¬(PrespectralSpace (sp59)) :=
  have _h1952 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1953 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic21 _ _ _ Shared00.fact236 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact969 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h1956 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1957 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic56 _ _ _ _ _ Shared03.fact311 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact970 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h1960 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1961 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic21 _ _ _ Shared00.fact255 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact971 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1964 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1965 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic21 _ _ _ Shared00.fact232 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact972 : ¬(Finite (sp59)) :=
  have _h1968 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1969 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic21 _ _ _ Shared00.fact253 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact973 : ¬(Countable (sp59)) :=
  have _h1972 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1973 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic21 _ _ _ Shared00.fact251 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact974 : FirstCountableTopology (sp59) :=
  propLogic26 _ _ _ Shared00.fact254 Shared03.fact319 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact975 : SecondCountableTopology (sp59) :=
  propLogic26 _ _ _ Shared00.fact241 Shared03.fact322 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact976 : ¬(BaireSpace (sp59)) :=
  have _h1980 : Nonempty TopologyByExample.ErdosSpace := condition954
  have _h1981 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic59 _ _ _ _ _ _ _ Shared00.fact240 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact977 : T0Space (sp59) :=
  propLogic26 _ _ _ Shared00.fact258 Shared03.fact324 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact978 : TopologyByExample.TDSpace (sp64) :=
  propLogic15 _ _ Shared00.fact256 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ErdosSpace)))
private theorem fact979 : ¬(T1Space (sp64)) :=
  have _h1988 : Nonempty TopologyByExample.ErdosSpace := condition954
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact980 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1991 : Nonempty TopologyByExample.ErdosSpace := condition954
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact981 : ¬(T2Space (sp64)) :=
  have _h1994 : Nonempty TopologyByExample.ErdosSpace := condition954
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact982 : TopologyByExample.DSpace (sp64) :=
  propLogic15 _ _ Shared00.fact252 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact983 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic15 _ _ Shared00.fact259 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ErdosSpace)))
private theorem fact984 : TopologyByExample.SoberSpace (sp64) :=
  propLogic15 _ _ Shared00.fact249 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ErdosSpace)))
private theorem fact985 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic13 _ _ Shared00.fact234 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ErdosSpace)))
private theorem fact986 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic13 _ _ Shared00.fact257 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ErdosSpace)))
private theorem fact987 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic13 _ _ Shared00.fact237 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact988 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic13 _ _ Shared00.fact246 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact989 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic13 _ _ Shared00.fact250 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact990 : CompactSpace (sp64) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact991 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic13 _ _ Shared00.fact245 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact992 : ¬(PrespectralSpace (sp64)) :=
  propLogic13 _ _ Shared00.fact236 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
private theorem fact993 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic15 _ _ Shared00.fact247 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ErdosSpace)))
private theorem fact994 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic13 _ _ Shared00.fact255 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ErdosSpace)))
private theorem fact995 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2023 : Nonempty TopologyByExample.ErdosSpace := condition954
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact996 : ¬(Finite (sp64)) :=
  propLogic13 _ _ Shared00.fact253 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact997 : ¬(Countable (sp64)) :=
  propLogic13 _ _ Shared00.fact251 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact998 : FirstCountableTopology (sp64) :=
  propLogic15 _ _ Shared00.fact254 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact999 : SecondCountableTopology (sp64) :=
  propLogic15 _ _ Shared00.fact241 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1000 : ¬(BaireSpace (sp64)) :=
  propLogic13 _ _ Shared00.fact240 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1001 : T0Space (sp64) :=
  propLogic15 _ _ Shared00.fact258 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact1002 : TopologyByExample.TDSpace (sp28) :=
  propLogic53 _ _ _ fact4 Shared01.fact536 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1003 : ¬(T1Space (sp28)) :=
  propLogic52 _ _ _ Shared01.fact539 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1004 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic52 _ _ _ Shared01.fact527 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1005 : ¬(T2Space (sp28)) :=
  propLogic52 _ _ _ Shared01.fact541 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1006 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic52 _ _ _ Shared01.fact520 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1007 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic52 _ _ _ Shared01.fact542 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1008 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic52 _ _ _ Shared01.fact534 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1009 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic51 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1010 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic51 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1011 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic51 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1012 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic51 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1013 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic53 _ _ _ fact28 Shared01.fact517 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1014 : CompactSpace (sp28) :=
  propLogic53 _ _ _ fact12 Shared01.fact514 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1015 : LocallyCompactSpace (sp28) :=
  propLogic53 _ _ _ fact27 Shared01.fact528 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1016 : PrespectralSpace (sp28) :=
  propLogic53 _ _ _ fact36 Shared01.fact515 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1017 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic52 _ _ _ Shared01.fact512 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1018 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic51 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1019 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic52 _ _ _ Shared01.fact543 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1020 : ¬(Finite (sp28)) :=
  propLogic51 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1021 : ¬(Countable (sp28)) :=
  propLogic51 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1022 : ¬(FirstCountableTopology (sp28)) :=
  propLogic51 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1023 : ¬(SecondCountableTopology (sp28)) :=
  propLogic51 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1024 : BaireSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1025 : BaireSpace (sp28) :=
  propLogic53 _ _ _ fact1024 Shared01.fact509 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1026 : T0Space (sp28) :=
  propLogic53 _ _ _ fact54 Shared01.fact538 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1027 : TopologyByExample.TDSpace (sp58) :=
  propLogic25 _ _ _ fact4 Shared03.fact485 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1028 : T1Space (sp58) :=
  propLogic25 _ _ _ fact3 Shared03.fact430 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1029 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h2092 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h2092
private theorem fact1030 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h2093 : Nonempty TopologyByExample.FortTwoToC.Space := condition1029
  have _h2094 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic67 _ _ _ Shared03.fact555 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1031 : ¬(T2Space (sp58)) :=
  have _h2097 : Nonempty TopologyByExample.FortTwoToC.Space := condition1029
  have _h2098 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact565 («conditional_rule.product-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1032 : TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1033 : TopologyByExample.DSpace (sp58) :=
  propLogic25 _ _ _ fact1032 Shared03.fact458 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1034 : TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1035 : TopologyByExample.SoberSpace (sp58) :=
  propLogic25 _ _ _ fact1034 Shared03.fact800 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1036 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic3 _ _ fact1035 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp58)))
private theorem fact1037 : ¬(AlexandrovDiscrete (sp58)) :=
  have _h2111 : Nonempty TopologyByExample.FortTwoToC.Space := condition1029
  have _h2112 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact433 («conditional_rule.product-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1038 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  have _h2115 : Nonempty TopologyByExample.FortTwoToC.Space := condition1029
  have _h2116 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic76 _ _ _ _ _ Shared03.fact475 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1039 : ¬(TopologyByExample.BSpace (sp58)) :=
  have _h2119 : Nonempty TopologyByExample.FortTwoToC.Space := condition1029
  have _h2120 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact439 («conditional_rule.product-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1040 : ¬(TopologyByExample.CSpace (sp58)) :=
  have _h2123 : Nonempty TopologyByExample.FortTwoToC.Space := condition1029
  have _h2124 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact438 («conditional_rule.product-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1041 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic25 _ _ _ fact28 Shared03.fact503 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1042 : CompactSpace (sp58) :=
  propLogic25 _ _ _ fact12 Shared03.fact547 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1043 : LocallyCompactSpace (sp58) :=
  propLogic25 _ _ _ fact27 Shared03.fact502 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1044 : PrespectralSpace (sp58) :=
  propLogic25 _ _ _ fact36 Shared03.fact500 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1045 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  have _h2135 : Nonempty TopologyByExample.FortTwoToC.Space := condition1029
  have _h2136 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic66 _ _ _ _ _ Shared03.fact451 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1046 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  have _h2139 : Nonempty TopologyByExample.FortTwoToC.Space := condition1029
  have _h2140 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact472 («conditional_rule.product-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1047 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h2143 : Nonempty TopologyByExample.FortTwoToC.Space := condition1029
  have _h2144 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact431 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1048 : ¬(Finite (sp58)) :=
  have _h2147 : Nonempty TopologyByExample.FortTwoToC.Space := condition1029
  have _h2148 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact461 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1049 : ¬(Countable (sp58)) :=
  have _h2151 : Nonempty TopologyByExample.FortTwoToC.Space := condition1029
  have _h2152 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact454 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1050 : ¬(FirstCountableTopology (sp58)) :=
  have _h2155 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic29 _ _ fact50 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1051 : ¬(SecondCountableTopology (sp58)) :=
  have _h2158 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic29 _ _ fact14 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1052 : BaireSpace (sp58) :=
  have _h2161 : Nonempty TopologyByExample.FortTwoToC.Space := condition1029
  have _h2162 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic65 _ _ _ _ _ _ _ fact1024 Shared03.fact502 Shared03.fact801 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1053 : T0Space (sp58) :=
  propLogic25 _ _ _ fact54 Shared03.fact489 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1054 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic52 _ _ _ Shared01.fact575 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1055 : ¬(T1Space (sp14)) :=
  propLogic51 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1056 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic51 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1057 : ¬(T2Space (sp14)) :=
  propLogic51 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1058 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic52 _ _ _ Shared01.fact566 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1059 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic52 _ _ _ Shared01.fact580 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1060 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic52 _ _ _ Shared01.fact573 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1061 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic52 _ _ _ Shared01.fact547 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1062 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic52 _ _ _ Shared01.fact571 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1063 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic52 _ _ _ Shared01.fact550 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1064 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic52 _ _ _ Shared01.fact557 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1065 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic53 _ _ _ Shared02.fact263 Shared01.fact564 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1066 : CompactSpace (sp14) :=
  propLogic53 _ _ _ Shared02.fact254 Shared01.fact561 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1067 : LocallyCompactSpace (sp14) :=
  propLogic53 _ _ _ Shared02.fact276 Shared01.fact570 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1068 : PrespectralSpace (sp14) :=
  propLogic53 _ _ _ Shared02.fact258 Shared01.fact562 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1069 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic53 _ _ _ Shared02.fact252 Shared01.fact559 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1070 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1071 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic51 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1072 : ¬(Finite (sp14)) :=
  propLogic51 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1073 : ¬(Countable (sp14)) :=
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1074 : ¬(FirstCountableTopology (sp14)) :=
  propLogic52 _ _ _ Shared01.fact568 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1075 : ¬(SecondCountableTopology (sp14)) :=
  propLogic51 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1076 : BaireSpace (sp14) :=
  propLogic53 _ _ _ Shared02.fact248 Shared01.fact556 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1077 : T0Space (sp14) :=
  propLogic53 _ _ _ Shared02.fact290 Shared01.fact577 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1078 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic28 _ _ _ Shared03.fact671 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1079 : ¬(T1Space (sp51)) :=
  propLogic21 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1080 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic21 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1081 : ¬(T2Space (sp51)) :=
  propLogic21 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1082 : TopologyByExample.DSpace (sp51) :=
  propLogic73 _ _ _ Shared02.fact266 Shared03.fact655 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1083 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic73 _ _ _ Shared02.fact297 Shared03.fact654 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1084 : TopologyByExample.SoberSpace (sp51) :=
  propLogic73 _ _ _ Shared02.fact285 Shared03.fact653 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1085 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic28 _ _ _ Shared01.fact545 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1086 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic28 _ _ _ Shared01.fact674 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1087 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic28 _ _ _ Shared01.fact549 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1088 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic28 _ _ _ Shared01.fact548 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1089 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic73 _ _ _ Shared02.fact263 Shared03.fact648 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1090 : CompactSpace (sp51) :=
  propLogic73 _ _ _ Shared02.fact254 Shared03.fact640 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1091 : LocallyCompactSpace (sp51) :=
  propLogic73 _ _ _ Shared02.fact276 Shared03.fact647 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1092 : PrespectralSpace (sp51) :=
  propLogic73 _ _ _ Shared02.fact258 Shared03.fact643 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1093 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic73 _ _ _ Shared02.fact252 Shared01.fact886 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1094 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic21 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1095 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic21 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1096 : ¬(Finite (sp51)) :=
  propLogic21 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1097 : ¬(Countable (sp51)) :=
  propLogic21 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1098 : ¬(FirstCountableTopology (sp51)) :=
  propLogic28 _ _ _ Shared03.fact661 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1099 : ¬(SecondCountableTopology (sp51)) :=
  propLogic21 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1100 : BaireSpace (sp51) :=
  propLogic73 _ _ _ Shared02.fact248 Shared01.fact885 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1101 : T0Space (sp51) :=
  propLogic73 _ _ _ Shared02.fact290 Shared03.fact652 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1102 : TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space :=
  propLogic3 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1103 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1104 : TopologyByExample.TDSpace (sp32) :=
  propLogic15 _ _ fact313 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact1105 : ¬(T1Space (sp32)) :=
  have _h2269 : Nonempty (sp53) := condition339
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1106 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2272 : Nonempty (sp53) := condition339
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1107 : ¬(T2Space (sp32)) :=
  have _h2275 : Nonempty (sp53) := condition339
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1108 : TopologyByExample.DSpace (sp32) :=
  propLogic15 _ _ fact317 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1109 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic15 _ _ fact318 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1110 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic13 _ _ fact319 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1111 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic12 _ _ fact320 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1112 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic31 _ _ _ fact321 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1113 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic13 _ _ fact322 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1114 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic13 _ _ fact323 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1115 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic13 _ _ fact324 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1116 : ¬(CompactSpace (sp32)) :=
  propLogic13 _ _ fact325 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1117 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic13 _ _ fact326 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1118 : ¬(PrespectralSpace (sp32)) :=
  propLogic13 _ _ fact327 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1119 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic13 _ _ fact328 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1120 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic13 _ _ fact329 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1121 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2304 : Nonempty (sp53) := condition339
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1122 : ¬(Finite (sp32)) :=
  propLogic13 _ _ fact331 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1123 : Countable (sp32) :=
  propLogic15 _ _ fact332 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1124 : ¬(FirstCountableTopology (sp32)) :=
  propLogic13 _ _ fact333 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1125 : ¬(SecondCountableTopology (sp32)) :=
  propLogic13 _ _ fact334 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1126 : BaireSpace (sp32) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1127 : T0Space (sp32) :=
  propLogic15 _ _ fact336 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1128 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic92 _ _ Shared00.fact502 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1129 : ¬(T1Space (sp1)) :=
  propLogic2 _ _ fact1128 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1130 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic92 _ _ Shared00.fact475 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1131 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic2 _ _ fact1130 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1132 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1133 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h2333 : Nonempty TopologyByExample.PosetTwoZeros := condition338
  let : Nonempty TopologyByExample.PosetTwoZeros := h2333
  have h2334 : Nonempty TopologyByExample.NatTopScottSpace := condition388
  let : Nonempty TopologyByExample.NatTopScottSpace := h2334
  have h2332 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1134 : Nonempty ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) := by
  have h2335 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition1133
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2335
  have h2331 : Nonempty ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) := inferInstance
  exact h2331
private theorem fact1135 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h2336 : Nonempty ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) := condition1134
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1136 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic29 _ _ fact1135 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1137 : ¬(T2Space (sp1)) :=
  propLogic20 _ _ _ fact1132 fact1136 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1138 : TopologyByExample.DSpace (sp1) :=
  propLogic45 _ _ Shared00.fact486 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1139 : TopologyByExample.WellFilteredSpace (sp1) :=
  propLogic45 _ _ Shared00.fact511 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1140 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic92 _ _ Shared00.fact500 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1141 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic29 _ _ Shared00.fact469 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1142 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic97 _ _ _ Shared00.fact496 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1143 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic92 _ _ Shared00.fact471 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1144 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic92 _ _ Shared00.fact473 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1145 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic92 _ _ Shared00.fact480 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1146 : CompactSpace (sp1) :=
  propLogic45 _ _ Shared00.fact476 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1147 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic92 _ _ Shared00.fact492 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1148 : ¬(PrespectralSpace (sp1)) :=
  propLogic92 _ _ Shared00.fact478 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1149 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic92 _ _ Shared00.fact494 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1150 : LocallyPathConnectedSpace (sp1) :=
  propLogic14 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1151 : LocallyConnectedSpace (sp1) :=
  propLogic0 _ _ fact1150 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1152 : CountablyCompactSpace (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact1153 : CountablyCompactSpace (sp1) :=
  propLogic45 _ _ fact1152 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1154 : ¬(FirstCountableTopology (sp1)) :=
  propLogic92 _ _ Shared00.fact490 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1155 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic32 _ _ _ fact1153 fact1154 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact1156 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic32 _ _ _ fact1151 fact1155 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1157 : ¬(Finite (sp1)) :=
  propLogic92 _ _ Shared00.fact488 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1158 : Countable (sp1) :=
  propLogic45 _ _ Shared00.fact482 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1159 : ¬(SecondCountableTopology (sp1)) :=
  propLogic92 _ _ Shared00.fact498 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1160 : BaireSpace (sp1) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1161 : T0Space (sp1) :=
  propLogic45 _ _ Shared00.fact504 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((sp65) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))
private theorem fact1162 : TopologyByExample.TDSpace (sp8) :=
  propLogic45 _ _ fact337 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1163 : Countable (sp8) :=
  propLogic45 _ _ fact358 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1164 : TopologyByExample.UltraconnectedSpace (sp33) :=
  propLogic14 _ («conditional_rule.open-extension-ultraconnected» (X := (sp53)))
private theorem fact1165 : TopologyByExample.UltraconnectedSpace (sp8) :=
  propLogic45 _ _ fact1164 («conditional_rule.closed-extension-ultraconnected» (X := (sp33)))
private theorem fact1166 : NormalSpace (sp8) :=
  propLogic0 _ _ fact1165 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp8)))
private theorem fact1167 : CountablyCompactSpace (sp33) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (sp53)))
private theorem fact1168 : CountablyCompactSpace (sp8) :=
  propLogic45 _ _ fact1167 («conditional_rule.closed-extension-countably-compact» (X := (sp33)))
private theorem fact1169 : ¬(FirstCountableTopology (sp8)) :=
  propLogic92 _ _ fact359 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1170 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic32 _ _ _ fact1168 fact1169 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp8)))
private theorem fact1171 : ¬(T1Space (sp8)) :=
  propLogic69 _ _ _ _ fact1163 fact1166 fact1170 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp8)))
private theorem fact1172 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic92 _ _ fact354 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1173 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic2 _ _ fact1172 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp8)))
private theorem fact1174 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp33)))
private theorem fact1175 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp33)) :=
  have _h2417 : Nonempty (sp53) := condition339
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp53)))
private theorem fact1176 : ¬(TopologyByExample.ArcConnectedSpace (sp8)) :=
  propLogic29 _ _ fact1175 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp33)))
private theorem fact1177 : ¬(T2Space (sp8)) :=
  propLogic20 _ _ _ fact1174 fact1176 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp8)))
private theorem fact1178 : TopologyByExample.DSpace (sp8) :=
  propLogic45 _ _ fact343 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1179 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic45 _ _ fact344 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1180 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic92 _ _ fact345 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1181 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic29 _ _ fact346 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1182 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic97 _ _ _ fact347 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1183 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic92 _ _ fact348 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1184 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic92 _ _ fact349 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1185 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic92 _ _ fact350 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1186 : CompactSpace (sp8) :=
  propLogic45 _ _ fact351 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1187 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic92 _ _ fact352 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1188 : ¬(PrespectralSpace (sp8)) :=
  propLogic92 _ _ fact353 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1189 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic92 _ _ fact355 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1190 : LocallyPathConnectedSpace (sp8) :=
  propLogic14 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp33)))
private theorem fact1191 : LocallyConnectedSpace (sp8) :=
  propLogic0 _ _ fact1190 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp8)))
private theorem fact1192 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic32 _ _ _ fact1191 fact1170 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp8)))
private theorem fact1193 : ¬(Finite (sp8)) :=
  propLogic92 _ _ fact357 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1194 : ¬(SecondCountableTopology (sp8)) :=
  propLogic92 _ _ fact360 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1195 : BaireSpace (sp8) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1196 : T0Space (sp8) :=
  propLogic45 _ _ fact362 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1197 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic13 _ _ fact363 («conditional_rule.closed-extension-t-d» (X := (sp49)))
private theorem fact1198 : ¬(T1Space (sp26)) :=
  have _h2462 : Nonempty (sp49) := condition389
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1199 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h2465 : Nonempty (sp49) := condition389
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1200 : ¬(T2Space (sp26)) :=
  have _h2468 : Nonempty (sp49) := condition389
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1201 : TopologyByExample.DSpace (sp26) :=
  propLogic15 _ _ fact367 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1202 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic15 _ _ fact368 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1203 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic13 _ _ fact369 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1204 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic12 _ _ fact370 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1205 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic31 _ _ _ fact371 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1206 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic13 _ _ fact372 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1207 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic13 _ _ fact373 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1208 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic13 _ _ fact374 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1209 : ¬(CompactSpace (sp26)) :=
  propLogic13 _ _ fact375 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1210 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic13 _ _ fact376 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1211 : ¬(PrespectralSpace (sp26)) :=
  propLogic13 _ _ fact377 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1212 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic15 _ _ fact378 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1213 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic13 _ _ fact379 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1214 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h2497 : Nonempty (sp49) := condition389
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1215 : ¬(Finite (sp26)) :=
  propLogic13 _ _ fact381 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1216 : Countable (sp26) :=
  propLogic15 _ _ fact382 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1217 : ¬(FirstCountableTopology (sp26)) :=
  propLogic13 _ _ fact383 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1218 : ¬(SecondCountableTopology (sp26)) :=
  propLogic13 _ _ fact384 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1219 : BaireSpace (sp26) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1220 : T0Space (sp26) :=
  propLogic15 _ _ fact386 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1221 : TopologyByExample.TDSpace (sp54) :=
  propLogic45 _ _ Shared03.fact417 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1222 : TopologyByExample.PathPreconnectedSpace (sp54) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp65)))
private theorem fact1223 : PreconnectedSpace (sp54) :=
  propLogic0 _ _ fact1222 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp54)))
private theorem fact1224 : TopologyByExample.HasIsolatedPoint (sp54) :=
  propLogic14 _ («conditional_rule.closed-extension-isolated-point» (X := (sp65)))
private theorem fact1225 : ¬(Finite (sp54)) :=
  propLogic92 _ _ Shared03.fact393 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1226 : ¬(Subsingleton (sp54)) :=
  propLogic2 _ _ fact1225 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp54)))
private theorem fact1227 : ¬(T1Space (sp54)) :=
  propLogic69 _ _ _ _ fact1223 fact1224 fact1226 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp54)))
private theorem fact1228 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp54)) :=
  propLogic2 _ _ fact1227 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp54)))
private theorem fact1229 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic1 _ _ fact1228 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp54)))
private theorem fact1230 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic92 _ _ Shared03.fact422 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1231 : ¬(T2Space (sp54)) :=
  propLogic2 _ _ fact1230 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp54)))
private theorem fact1232 : TopologyByExample.DSpace (sp54) :=
  propLogic45 _ _ Shared03.fact391 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1233 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic45 _ _ Shared03.fact387 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1234 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic29 _ _ Shared03.fact357 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1235 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic97 _ _ _ Shared03.fact418 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1236 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic92 _ _ Shared03.fact361 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1237 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic92 _ _ Shared03.fact360 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1238 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic92 _ _ Shared03.fact388 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1239 : ¬(CompactSpace (sp54)) :=
  propLogic92 _ _ Shared03.fact368 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1240 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic92 _ _ Shared03.fact359 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1241 : ¬(PrespectralSpace (sp54)) :=
  propLogic92 _ _ Shared03.fact380 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1242 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic45 _ _ Shared03.fact377 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1243 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic92 _ _ Shared03.fact410 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1244 : ¬(SecondCountableTopology (sp54)) :=
  propLogic92 _ _ Shared03.fact420 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1245 : ¬(IndiscreteTopology (sp54)) :=
  propLogic1 _ _ fact1244 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp54)))
private theorem fact1246 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic32 _ _ _ fact1223 fact1245 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp54)))
private theorem fact1247 : Countable (sp54) :=
  propLogic45 _ _ Shared03.fact364 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1248 : ¬(FirstCountableTopology (sp54)) :=
  propLogic92 _ _ Shared03.fact397 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1249 : BaireSpace (sp54) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1250 : T0Space (sp54) :=
  propLogic45 _ _ Shared03.fact425 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1251 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic92 _ _ fact387 («conditional_rule.closed-extension-t-d» (X := (sp30)))
private theorem fact1252 : ¬(T1Space (sp6)) :=
  propLogic2 _ _ fact1251 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp6)))
private theorem fact1253 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp6)) :=
  propLogic2 _ _ fact1252 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp6)))
private theorem fact1254 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic1 _ _ fact1253 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp6)))
private theorem fact1255 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp30)))
private theorem fact1256 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp30)) :=
  have _h2584 : Nonempty (sp49) := condition389
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp49)))
private theorem fact1257 : ¬(TopologyByExample.ArcConnectedSpace (sp6)) :=
  propLogic29 _ _ fact1256 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp30)))
private theorem fact1258 : ¬(T2Space (sp6)) :=
  propLogic20 _ _ _ fact1255 fact1257 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp6)))
private theorem fact1259 : TopologyByExample.DSpace (sp6) :=
  propLogic45 _ _ fact393 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1260 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic45 _ _ fact394 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1261 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic92 _ _ fact395 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1262 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic29 _ _ fact396 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1263 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic97 _ _ _ fact397 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1264 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic92 _ _ fact398 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1265 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic92 _ _ fact399 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1266 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic92 _ _ fact400 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1267 : CompactSpace (sp6) :=
  propLogic45 _ _ fact401 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1268 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic92 _ _ fact402 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1269 : ¬(PrespectralSpace (sp6)) :=
  propLogic92 _ _ fact403 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1270 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic45 _ _ fact404 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1271 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic92 _ _ fact405 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1272 : LocallyPathConnectedSpace (sp6) :=
  propLogic14 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp30)))
private theorem fact1273 : LocallyConnectedSpace (sp6) :=
  propLogic0 _ _ fact1272 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp6)))
private theorem fact1274 : CountablyCompactSpace (sp30) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (sp49)))
private theorem fact1275 : CountablyCompactSpace (sp6) :=
  propLogic45 _ _ fact1274 («conditional_rule.closed-extension-countably-compact» (X := (sp30)))
private theorem fact1276 : ¬(FirstCountableTopology (sp6)) :=
  propLogic92 _ _ fact409 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1277 : ¬(PerfectlyNormalSpace (sp6)) :=
  propLogic32 _ _ _ fact1275 fact1276 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp6)))
private theorem fact1278 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic32 _ _ _ fact1273 fact1277 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp6)))
private theorem fact1279 : ¬(Finite (sp6)) :=
  propLogic92 _ _ fact407 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1280 : Countable (sp6) :=
  propLogic45 _ _ fact408 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1281 : ¬(SecondCountableTopology (sp6)) :=
  propLogic92 _ _ fact410 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1282 : BaireSpace (sp6) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1283 : T0Space (sp6) :=
  propLogic45 _ _ fact412 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1284 : TopologyByExample.TDSpace (sp34) :=
  propLogic45 _ _ Shared03.fact424 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1285 : Countable (sp34) :=
  propLogic45 _ _ Shared03.fact390 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1286 : TopologyByExample.UltraconnectedSpace (sp55) :=
  propLogic14 _ («conditional_rule.open-extension-ultraconnected» (X := (sp65)))
private theorem fact1287 : TopologyByExample.UltraconnectedSpace (sp34) :=
  propLogic45 _ _ fact1286 («conditional_rule.closed-extension-ultraconnected» (X := (sp55)))
private theorem fact1288 : NormalSpace (sp34) :=
  propLogic0 _ _ fact1287 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp34)))
private theorem fact1289 : CountablyCompactSpace (sp55) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (sp65)))
private theorem fact1290 : CountablyCompactSpace (sp34) :=
  propLogic45 _ _ fact1289 («conditional_rule.closed-extension-countably-compact» (X := (sp55)))
private theorem fact1291 : ¬(FirstCountableTopology (sp34)) :=
  propLogic92 _ _ Shared03.fact398 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1292 : ¬(PerfectlyNormalSpace (sp34)) :=
  propLogic32 _ _ _ fact1290 fact1291 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp34)))
private theorem fact1293 : ¬(T1Space (sp34)) :=
  propLogic69 _ _ _ _ fact1285 fact1288 fact1292 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp34)))
private theorem fact1294 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp34)) :=
  propLogic2 _ _ fact1293 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp34)))
private theorem fact1295 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic1 _ _ fact1294 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp34)))
private theorem fact1296 : TopologyByExample.PathPreconnectedSpace (sp34) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp55)))
private theorem fact1297 : TopologyByExample.PathPreconnectedSpace (sp55) :=
  propLogic14 _ («conditional_rule.open-extension-path-connected» (X := (sp65)))
private theorem fact1298 : ¬(Subsingleton (sp55)) :=
  propLogic2 _ _ Shared03.fact394 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp55)))
private theorem fact1299 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp55)) :=
  propLogic7 _ _ _ fact1297 fact1298 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp55)))
private theorem fact1300 : ¬(TopologyByExample.ArcConnectedSpace (sp34)) :=
  propLogic29 _ _ fact1299 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp55)))
private theorem fact1301 : ¬(T2Space (sp34)) :=
  propLogic20 _ _ _ fact1296 fact1300 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp34)))
private theorem fact1302 : TopologyByExample.DSpace (sp34) :=
  propLogic45 _ _ Shared03.fact392 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1303 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic45 _ _ Shared03.fact428 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1304 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic92 _ _ Shared03.fact423 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1305 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic29 _ _ Shared03.fact358 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1306 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic97 _ _ _ Shared03.fact419 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1307 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic92 _ _ Shared03.fact362 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1308 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic92 _ _ Shared03.fact374 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1309 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic92 _ _ Shared03.fact389 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1310 : CompactSpace (sp34) :=
  propLogic45 _ _ Shared03.fact379 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1311 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic92 _ _ Shared03.fact404 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1312 : ¬(PrespectralSpace (sp34)) :=
  propLogic92 _ _ Shared03.fact381 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1313 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic45 _ _ Shared03.fact378 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1314 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic92 _ _ Shared03.fact411 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1315 : LocallyPathConnectedSpace (sp34) :=
  propLogic14 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp55)))
private theorem fact1316 : LocallyConnectedSpace (sp34) :=
  propLogic0 _ _ fact1315 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp34)))
private theorem fact1317 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic32 _ _ _ fact1316 fact1292 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp34)))
private theorem fact1318 : ¬(Finite (sp34)) :=
  propLogic92 _ _ Shared03.fact394 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1319 : ¬(SecondCountableTopology (sp34)) :=
  propLogic92 _ _ Shared03.fact421 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1320 : BaireSpace (sp34) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1321 : T0Space (sp34) :=
  propLogic45 _ _ Shared03.fact426 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1322 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic22 _ _ _ Shared02.fact892 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1323 : ¬(T1Space (sp25)) :=
  propLogic24 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1324 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic24 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1325 : ¬(T2Space (sp25)) :=
  propLogic24 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1326 : TopologyByExample.DSpace (sp25) :=
  propLogic27 _ _ _ Shared02.fact266 Shared02.fact876 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1327 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic27 _ _ _ Shared02.fact297 Shared02.fact898 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1328 : TopologyByExample.SoberSpace (sp25) :=
  propLogic27 _ _ _ Shared02.fact285 Shared02.fact891 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1329 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic22 _ _ _ Shared02.fact849 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1330 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic22 _ _ _ Shared02.fact888 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1331 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic22 _ _ _ Shared02.fact852 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1332 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic22 _ _ _ Shared02.fact861 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1333 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic27 _ _ _ Shared02.fact263 Shared02.fact869 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1334 : CompactSpace (sp25) :=
  propLogic27 _ _ _ Shared02.fact254 Shared02.fact865 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1335 : LocallyCompactSpace (sp25) :=
  propLogic27 _ _ _ Shared02.fact276 Shared02.fact884 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1336 : ¬(PrespectralSpace (sp25)) :=
  propLogic22 _ _ _ Shared02.fact866 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1337 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic22 _ _ _ Shared02.fact863 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1338 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic24 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1339 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic24 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1340 : ¬(Finite (sp25)) :=
  propLogic24 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1341 : ¬(Countable (sp25)) :=
  propLogic24 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1342 : FirstCountableTopology (sp25) :=
  propLogic27 _ _ _ Shared02.fact270 Shared02.fact881 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1343 : ¬(SecondCountableTopology (sp25)) :=
  propLogic24 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1344 : BaireSpace (sp25) :=
  propLogic27 _ _ _ Shared02.fact248 Shared02.fact856 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1345 : T0Space (sp25) :=
  propLogic27 _ _ _ Shared02.fact290 Shared02.fact894 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1346 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic13 _ _ fact466 («conditional_rule.closed-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1347 : Nonempty (sp43) := by
  have h2767 : Nonempty (sp63) := condition487
  let : Nonempty (sp63) := h2767
  have h2768 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2768
  have h2766 : Nonempty (sp43) := inferInstance
  exact h2766
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1348 : Nonempty (sp5) := by
  have h2769 : Nonempty (sp43) := condition1347
  let : Nonempty (sp43) := h2769
  have h2765 : Nonempty (sp5) := inferInstance
  exact h2765
private theorem fact1349 : ¬(T1Space (sp0)) :=
  have _h2770 : Nonempty (sp5) := condition1348
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp5)))
private theorem fact1350 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2773 : Nonempty (sp5) := condition1348
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp5)))
private theorem fact1351 : ¬(T2Space (sp0)) :=
  have _h2776 : Nonempty (sp5) := condition1348
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp5)))
private theorem fact1352 : TopologyByExample.DSpace (sp0) :=
  propLogic15 _ _ fact471 («conditional_rule.closed-extension-d-space» (X := (sp5)))
private theorem fact1353 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic13 _ _ fact472 («conditional_rule.closed-extension-well-filtered» (X := (sp5)))
private theorem fact1354 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic13 _ _ fact473 («conditional_rule.closed-extension-sober» (X := (sp5)))
private theorem fact1355 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic12 _ _ fact474 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp5)))
private theorem fact1356 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic31 _ _ _ fact475 («conditional_rule.closed-extension-scott» (X := (sp5)))
private theorem fact1357 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic13 _ _ fact476 («conditional_rule.closed-extension-b-space» (X := (sp5)))
private theorem fact1358 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic13 _ _ fact477 («conditional_rule.closed-extension-c-space» (X := (sp5)))
private theorem fact1359 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic15 _ _ fact479 («conditional_rule.closed-extension-core-compact» (X := (sp5)))
private theorem fact1360 : CompactSpace (sp0) :=
  propLogic15 _ _ fact481 («conditional_rule.closed-extension-compact» (X := (sp5)))
private theorem fact1361 : LocallyCompactSpace (sp0) :=
  propLogic15 _ _ fact483 («conditional_rule.closed-extension-locally-compact» (X := (sp5)))
private theorem fact1362 : PrespectralSpace (sp0) :=
  propLogic15 _ _ fact485 («conditional_rule.closed-extension-compact-open-basis» (X := (sp5)))
private theorem fact1363 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic13 _ _ fact490 («conditional_rule.closed-extension-coherent» (X := (sp5)))
private theorem fact1364 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic13 _ _ fact492 («conditional_rule.closed-extension-noetherian» (X := (sp5)))
private theorem fact1365 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2805 : Nonempty (sp5) := condition1348
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact1366 : ¬(Finite (sp0)) :=
  propLogic13 _ _ fact494 («conditional_rule.closed-extension-finite» (X := (sp5)))
private theorem fact1367 : ¬(Countable (sp0)) :=
  propLogic13 _ _ fact496 («conditional_rule.closed-extension-countable» (X := (sp5)))
private theorem fact1368 : FirstCountableTopology (sp0) :=
  propLogic15 _ _ fact498 («conditional_rule.closed-extension-first-countable» (X := (sp5)))
private theorem fact1369 : ¬(SecondCountableTopology (sp0)) :=
  propLogic13 _ _ fact500 («conditional_rule.closed-extension-second-countable» (X := (sp5)))
private theorem fact1370 : BaireSpace (sp0) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp5)))
private theorem fact1371 : T0Space (sp0) :=
  propLogic15 _ _ fact503 («conditional_rule.closed-extension-t0» (X := (sp5)))
private theorem fact1372 : TopologyByExample.TDSpace (sp7) :=
  propLogic15 _ _ fact504 («conditional_rule.closed-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1373 : Nonempty (sp31) := by
  have h2823 : Nonempty (sp63) := condition487
  let : Nonempty (sp63) := h2823
  have h2822 : Nonempty (sp31) := inferInstance
  exact h2822
private theorem fact1374 : ¬(T1Space (sp7)) :=
  have _h2824 : Nonempty (sp31) := condition1373
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1375 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2827 : Nonempty (sp31) := condition1373
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1376 : ¬(T2Space (sp7)) :=
  have _h2830 : Nonempty (sp31) := condition1373
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1377 : TopologyByExample.DSpace (sp7) :=
  propLogic15 _ _ fact508 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1378 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic13 _ _ fact509 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1379 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic13 _ _ fact510 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1380 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic12 _ _ fact511 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1381 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic31 _ _ _ fact512 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1382 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic13 _ _ fact513 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1383 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic13 _ _ fact514 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1384 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic15 _ _ fact515 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1385 : CompactSpace (sp7) :=
  propLogic15 _ _ fact516 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1386 : LocallyCompactSpace (sp7) :=
  propLogic15 _ _ fact517 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1387 : PrespectralSpace (sp7) :=
  propLogic15 _ _ fact518 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1388 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic13 _ _ fact519 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1389 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic13 _ _ fact520 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1390 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2859 : Nonempty (sp31) := condition1373
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1391 : ¬(Finite (sp7)) :=
  propLogic13 _ _ fact522 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1392 : ¬(Countable (sp7)) :=
  propLogic13 _ _ fact523 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1393 : FirstCountableTopology (sp7) :=
  propLogic15 _ _ fact524 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1394 : ¬(SecondCountableTopology (sp7)) :=
  propLogic13 _ _ fact525 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1395 : BaireSpace (sp7) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1396 : T0Space (sp7) :=
  propLogic15 _ _ fact527 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1397 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic52 _ _ _ Shared00.fact544 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1398 : ¬(T1Space (sp17)) :=
  propLogic51 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1399 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic51 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1400 : ¬(T2Space (sp17)) :=
  propLogic51 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1401 : TopologyByExample.DSpace (sp17) :=
  propLogic53 _ _ _ Shared02.fact266 Shared00.fact536 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1402 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic53 _ _ _ Shared02.fact297 Shared00.fact547 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1403 : TopologyByExample.SoberSpace (sp17) :=
  propLogic53 _ _ _ Shared02.fact285 Shared00.fact543 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1404 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic52 _ _ _ Shared00.fact517 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1405 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic52 _ _ _ Shared00.fact542 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1406 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic52 _ _ _ Shared00.fact520 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1407 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic52 _ _ _ Shared00.fact527 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1408 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic53 _ _ _ Shared02.fact263 Shared00.fact534 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1409 : CompactSpace (sp17) :=
  propLogic53 _ _ _ Shared02.fact254 Shared00.fact531 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1410 : LocallyCompactSpace (sp17) :=
  propLogic53 _ _ _ Shared02.fact276 Shared00.fact540 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1411 : PrespectralSpace (sp17) :=
  propLogic53 _ _ _ Shared02.fact258 Shared00.fact532 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1412 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic52 _ _ _ Shared00.fact529 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1413 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1414 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic51 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1415 : ¬(Finite (sp17)) :=
  propLogic51 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1416 : ¬(Countable (sp17)) :=
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1417 : FirstCountableTopology (sp17) :=
  propLogic53 _ _ _ Shared02.fact270 Shared00.fact539 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1418 : ¬(SecondCountableTopology (sp17)) :=
  propLogic51 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1419 : BaireSpace (sp17) :=
  propLogic53 _ _ _ Shared02.fact248 Shared00.fact526 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1420 : T0Space (sp17) :=
  propLogic53 _ _ _ Shared02.fact290 Shared00.fact546 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1421 : TopologyByExample.TDSpace (sp43) :=
  propLogic25 _ _ _ Shared02.fact289 Shared03.fact485 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1422 : ¬(T1Space (sp43)) :=
  have _h2924 : Nonempty (sp63) := condition487
  have _h2925 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic24 _ _ _ Shared02.fact291 («conditional_rule.product-t1» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1423 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h2928 : Nonempty (sp63) := condition487
  have _h2929 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic67 _ _ _ Shared03.fact555 («conditional_rule.product-kc-space-factors» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1424 : ¬(T2Space (sp43)) :=
  have _h2932 : Nonempty (sp63) := condition487
  have _h2933 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact565 («conditional_rule.product-t2» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1425 : TopologyByExample.SoberSpace (sp43) :=
  propLogic25 _ _ _ Shared02.fact285 Shared03.fact800 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1426 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic3 _ _ fact1425 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp43)))
private theorem fact1427 : ¬(AlexandrovDiscrete (sp43)) :=
  have _h2940 : Nonempty (sp63) := condition487
  have _h2941 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact433 («conditional_rule.product-alexandrov» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1428 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  have _h2944 : Nonempty (sp63) := condition487
  have _h2945 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic76 _ _ _ _ _ Shared03.fact475 («conditional_rule.product-scott-transfers» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1429 : ¬(TopologyByExample.BSpace (sp43)) :=
  have _h2948 : Nonempty (sp63) := condition487
  have _h2949 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact439 («conditional_rule.product-b-space» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1430 : ¬(TopologyByExample.CSpace (sp43)) :=
  have _h2952 : Nonempty (sp63) := condition487
  have _h2953 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact438 («conditional_rule.product-c-space» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1431 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h2956 : Nonempty (sp63) := condition487
  have _h2957 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact431 («conditional_rule.product-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1432 : ¬(Finite (sp43)) :=
  have _h2960 : Nonempty (sp63) := condition487
  have _h2961 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic22 _ _ _ Shared03.fact461 («conditional_rule.product-finite» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1433 : BaireSpace (sp43) :=
  have _h2964 : Nonempty (sp63) := condition487
  have _h2965 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic65 _ _ _ _ _ _ _ Shared02.fact248 Shared03.fact502 Shared03.fact801 («conditional_rule.product-baire-transfers» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1434 : TopologyByExample.TDSpace (sp60) :=
  propLogic27 _ _ _ fact531 Shared03.fact485 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1435 : T1Space (sp60) :=
  propLogic27 _ _ _ fact530 Shared03.fact430 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1436 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic22 _ _ _ Shared03.fact555 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1437 : ¬(T2Space (sp60)) :=
  propLogic22 _ _ _ Shared03.fact565 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1438 : TopologyByExample.DSpace (sp60) :=
  propLogic27 _ _ _ fact536 Shared03.fact458 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1439 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact846 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1440 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic27 _ _ _ fact1439 Shared03.fact801 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1441 : TopologyByExample.SoberSpace (sp60) :=
  propLogic27 _ _ _ fact566 Shared03.fact800 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1442 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic22 _ _ _ Shared03.fact433 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1443 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic22 _ _ _ Shared03.fact475 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1444 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic22 _ _ _ Shared03.fact439 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1445 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic22 _ _ _ Shared03.fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1446 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic27 _ _ _ fact557 Shared03.fact503 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1447 : CompactSpace (sp60) :=
  propLogic27 _ _ _ fact553 Shared03.fact547 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1448 : LocallyCompactSpace (sp60) :=
  propLogic27 _ _ _ fact556 Shared03.fact502 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1449 : PrespectralSpace (sp60) :=
  propLogic27 _ _ _ fact563 Shared03.fact500 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1450 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  propLogic22 _ _ _ Shared03.fact451 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1451 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic22 _ _ _ Shared03.fact472 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1452 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic22 _ _ _ Shared03.fact431 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1453 : ¬(Finite (sp60)) :=
  propLogic22 _ _ _ Shared03.fact461 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1454 : ¬(Countable (sp60)) :=
  propLogic22 _ _ _ Shared03.fact454 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1455 : FirstCountableTopology (sp60) :=
  propLogic27 _ _ _ fact567 Shared03.fact467 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1456 : ¬(SecondCountableTopology (sp60)) :=
  propLogic24 _ _ _ fact541 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1457 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic3 _ _ fact553 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1458 : BaireSpace TopologyByExample.DoubleArrow :=
  propLogic26 _ _ _ fact1457 fact555 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1459 : BaireSpace (sp60) :=
  propLogic27 _ _ _ fact1458 Shared02.fact81 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1460 : T0Space (sp60) :=
  propLogic27 _ _ _ fact578 Shared03.fact489 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1461 : ¬(T1Space (sp41)) :=
  have _h3023 : Nonempty (sp63) := condition487
  have _h3024 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic24 _ _ _ Shared02.fact291 («conditional_rule.product-t1» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1462 : ¬(T1Space (sp11)) :=
  propLogic52 _ _ _ fact1461 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact1463 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3029 : Nonempty (sp63) := condition487
  have _h3030 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic99 _ _ _ Shared02.fact275 («conditional_rule.product-kc-space-factors» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1464 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic52 _ _ _ fact1463 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact1465 : ¬(T2Space (sp41)) :=
  have _h3035 : Nonempty (sp63) := condition487
  have _h3036 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic24 _ _ _ Shared02.fact293 («conditional_rule.product-t2» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1466 : ¬(T2Space (sp11)) :=
  propLogic52 _ _ _ fact1465 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact1467 : TopologyByExample.DSpace (sp11) :=
  propLogic53 _ _ _ Shared03.fact1325 fact591 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact1468 : TopologyByExample.SoberSpace (sp41) :=
  propLogic25 _ _ _ Shared02.fact285 Shared03.fact323 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1469 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic3 _ _ fact1468 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp41)))
private theorem fact1470 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic53 _ _ _ Shared03.fact1327 fact1469 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact1471 : TopologyByExample.SoberSpace (sp11) :=
  propLogic53 _ _ _ Shared03.fact1326 fact1468 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact1472 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3051 : Nonempty (sp63) := condition487
  have _h3052 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic24 _ _ _ Shared02.fact304 («conditional_rule.product-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1473 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic52 _ _ _ fact1472 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact1474 : ¬(Finite (sp41)) :=
  have _h3057 : Nonempty (sp63) := condition487
  have _h3058 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic24 _ _ _ Shared02.fact268 («conditional_rule.product-finite» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1475 : ¬(Finite (sp11)) :=
  propLogic52 _ _ _ fact1474 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact1476 : BaireSpace (sp41) :=
  have _h3063 : Nonempty (sp63) := condition487
  have _h3064 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition611
  propLogic65 _ _ _ _ _ _ _ Shared02.fact248 Shared03.fact314 Shared03.fact329 («conditional_rule.product-baire-transfers» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1477 : BaireSpace (sp11) :=
  propLogic53 _ _ _ Shared03.fact958 fact1476 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp41)))
private theorem fact1478 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic22 _ _ _ Shared01.fact1093 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1479 : ¬(T1Space (sp23)) :=
  propLogic24 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1480 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic24 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1481 : ¬(T2Space (sp23)) :=
  propLogic24 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1482 : TopologyByExample.DSpace (sp23) :=
  propLogic27 _ _ _ Shared02.fact266 Shared01.fact1130 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1483 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic27 _ _ _ Shared02.fact297 Shared00.fact509 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1484 : TopologyByExample.SoberSpace (sp23) :=
  propLogic27 _ _ _ Shared02.fact285 Shared00.fact508 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1485 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic22 _ _ _ Shared01.fact1105 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1486 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic27 _ _ _ Shared02.fact280 Shared01.fact1131 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1487 : TopologyByExample.BSpace (sp23) :=
  propLogic27 _ _ _ Shared02.fact243 Shared01.fact1108 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1488 : TopologyByExample.CSpace (sp23) :=
  propLogic27 _ _ _ Shared02.fact251 Shared01.fact1112 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1489 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic27 _ _ _ Shared02.fact263 Shared01.fact1122 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1490 : CompactSpace (sp23) :=
  propLogic27 _ _ _ Shared02.fact254 Shared01.fact1117 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1491 : LocallyCompactSpace (sp23) :=
  propLogic27 _ _ _ Shared02.fact276 Shared01.fact1128 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1492 : PrespectralSpace (sp23) :=
  propLogic27 _ _ _ Shared02.fact258 Shared01.fact1120 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1493 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic22 _ _ _ Shared01.fact1071 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1494 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic24 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1495 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic24 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1496 : ¬(Finite (sp23)) :=
  propLogic24 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1497 : ¬(Countable (sp23)) :=
  propLogic24 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1498 : FirstCountableTopology (sp23) :=
  propLogic27 _ _ _ Shared02.fact270 Shared01.fact1080 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1499 : ¬(SecondCountableTopology (sp23)) :=
  propLogic24 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1500 : BaireSpace (sp23) :=
  propLogic27 _ _ _ Shared02.fact248 Shared01.fact1069 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1501 : T0Space (sp23) :=
  propLogic27 _ _ _ Shared02.fact290 Shared01.fact1095 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1502 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic52 _ _ _ Shared01.fact611 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1503 : ¬(T1Space (sp9)) :=
  propLogic51 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1504 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1505 : ¬(T2Space (sp9)) :=
  propLogic51 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1506 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic52 _ _ _ Shared01.fact604 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1507 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic52 _ _ _ Shared01.fact613 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1508 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic52 _ _ _ Shared01.fact610 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1509 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic52 _ _ _ Shared01.fact586 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1510 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic52 _ _ _ Shared01.fact609 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1511 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic52 _ _ _ Shared01.fact589 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1512 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic52 _ _ _ Shared01.fact596 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1513 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic53 _ _ _ Shared02.fact263 Shared01.fact603 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1514 : CompactSpace (sp9) :=
  propLogic53 _ _ _ Shared02.fact254 Shared01.fact600 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1515 : LocallyCompactSpace (sp9) :=
  propLogic53 _ _ _ Shared02.fact276 Shared01.fact608 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1516 : PrespectralSpace (sp9) :=
  propLogic53 _ _ _ Shared02.fact258 Shared01.fact601 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1517 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic53 _ _ _ Shared02.fact252 Shared01.fact598 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1518 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1519 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic51 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1520 : ¬(Finite (sp9)) :=
  propLogic51 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1521 : ¬(Countable (sp9)) :=
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1522 : FirstCountableTopology (sp9) :=
  propLogic53 _ _ _ Shared02.fact270 Shared01.fact607 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1523 : ¬(SecondCountableTopology (sp9)) :=
  propLogic51 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1524 : BaireSpace (sp9) :=
  propLogic53 _ _ _ Shared02.fact248 Shared01.fact595 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1525 : T0Space (sp9) :=
  propLogic53 _ _ _ Shared02.fact290 Shared01.fact612 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1526 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic13 _ _ fact783 («conditional_rule.closed-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1527 : Nonempty (sp35) := by
  have h3167 : Nonempty (sp63) := condition487
  let : Nonempty (sp63) := h3167
  have h3166 : Nonempty (sp35) := inferInstance
  exact h3166
private theorem fact1528 : ¬(T1Space (sp10)) :=
  have _h3168 : Nonempty (sp35) := condition1527
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1529 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h3171 : Nonempty (sp35) := condition1527
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1530 : ¬(T2Space (sp10)) :=
  have _h3174 : Nonempty (sp35) := condition1527
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1531 : TopologyByExample.DSpace (sp10) :=
  propLogic15 _ _ fact787 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1532 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic13 _ _ fact788 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1533 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic13 _ _ fact789 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1534 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic12 _ _ fact790 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1535 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic31 _ _ _ fact791 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1536 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic13 _ _ fact792 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1537 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic13 _ _ fact793 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1538 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic15 _ _ fact794 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1539 : CompactSpace (sp10) :=
  propLogic15 _ _ fact795 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1540 : LocallyCompactSpace (sp10) :=
  propLogic15 _ _ fact796 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1541 : PrespectralSpace (sp10) :=
  propLogic15 _ _ fact797 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1542 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic15 _ _ fact798 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1543 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic13 _ _ fact799 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1544 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h3203 : Nonempty (sp35) := condition1527
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1545 : ¬(Finite (sp10)) :=
  propLogic13 _ _ fact801 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1546 : ¬(Countable (sp10)) :=
  propLogic13 _ _ fact802 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1547 : FirstCountableTopology (sp10) :=
  propLogic15 _ _ fact803 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1548 : ¬(SecondCountableTopology (sp10)) :=
  propLogic13 _ _ fact804 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1549 : BaireSpace (sp10) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1550 : T0Space (sp10) :=
  propLogic15 _ _ fact806 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1551 : TopologyByExample.TDSpace (sp37) :=
  propLogic15 _ _ fact807 («conditional_rule.closed-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1552 : Nonempty (sp56) := by
  have h3221 : Nonempty (sp63) := condition487
  let : Nonempty (sp63) := h3221
  have h3220 : Nonempty (sp56) := inferInstance
  exact h3220
private theorem fact1553 : ¬(T1Space (sp37)) :=
  have _h3222 : Nonempty (sp56) := condition1552
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact1554 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h3225 : Nonempty (sp56) := condition1552
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact1555 : ¬(T2Space (sp37)) :=
  have _h3228 : Nonempty (sp56) := condition1552
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact1556 : TopologyByExample.DSpace (sp37) :=
  propLogic15 _ _ fact811 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact1557 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic13 _ _ fact812 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact1558 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic13 _ _ fact813 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact1559 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic12 _ _ fact814 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact1560 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic31 _ _ _ fact815 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact1561 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic13 _ _ fact816 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact1562 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic13 _ _ fact817 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact1563 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic15 _ _ fact818 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact1564 : CompactSpace (sp37) :=
  propLogic15 _ _ fact819 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact1565 : LocallyCompactSpace (sp37) :=
  propLogic15 _ _ fact820 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact1566 : PrespectralSpace (sp37) :=
  propLogic15 _ _ fact821 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact1567 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic15 _ _ fact822 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact1568 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic13 _ _ fact823 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact1569 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h3257 : Nonempty (sp56) := condition1552
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1570 : ¬(Finite (sp37)) :=
  propLogic13 _ _ fact825 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact1571 : ¬(Countable (sp37)) :=
  propLogic13 _ _ fact826 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact1572 : FirstCountableTopology (sp37) :=
  propLogic15 _ _ fact827 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact1573 : ¬(SecondCountableTopology (sp37)) :=
  propLogic13 _ _ fact828 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact1574 : BaireSpace (sp37) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact1575 : T0Space (sp37) :=
  propLogic15 _ _ fact830 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact1576 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic22 _ _ _ Shared02.fact1291 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1577 : ¬(T1Space (sp15)) :=
  propLogic24 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1578 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic24 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1579 : ¬(T2Space (sp15)) :=
  propLogic24 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1580 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic22 _ _ _ Shared02.fact1263 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1581 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic22 _ _ _ Shared02.fact1279 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1582 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic22 _ _ _ Shared02.fact1274 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1583 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic22 _ _ _ Shared02.fact1281 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1584 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic27 _ _ _ Shared02.fact280 Shared02.fact1270 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1585 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic22 _ _ _ Shared02.fact1282 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1586 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic22 _ _ _ Shared02.fact1283 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1587 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic27 _ _ _ Shared02.fact263 Shared02.fact1286 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1588 : CompactSpace (sp15) :=
  propLogic27 _ _ _ Shared02.fact254 Shared02.fact1284 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1589 : LocallyCompactSpace (sp15) :=
  propLogic27 _ _ _ Shared02.fact276 Shared02.fact1289 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1590 : PrespectralSpace (sp15) :=
  propLogic27 _ _ _ Shared02.fact258 Shared02.fact1285 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1591 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic27 _ _ _ Shared02.fact252 Shared02.fact1261 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1592 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic24 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1593 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic24 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1594 : ¬(Finite (sp15)) :=
  propLogic24 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1595 : ¬(Countable (sp15)) :=
  propLogic24 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1596 : FirstCountableTopology (sp15) :=
  propLogic27 _ _ _ Shared02.fact270 Shared02.fact1266 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1597 : ¬(SecondCountableTopology (sp15)) :=
  propLogic24 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1598 : BaireSpace (sp15) :=
  propLogic27 _ _ _ Shared02.fact248 Shared02.fact1257 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1599 : T0Space (sp15) :=
  propLogic27 _ _ _ Shared02.fact290 Shared02.fact1277 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1600 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact949 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1601 : ¬(T1Space (sp42)) :=
  propLogic21 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1602 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic21 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1603 : ¬(T2Space (sp42)) :=
  propLogic21 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1604 : TopologyByExample.DSpace (sp42) :=
  propLogic73 _ _ _ Shared02.fact266 Shared03.fact1325 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1605 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic73 _ _ _ Shared02.fact297 Shared03.fact1327 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1606 : TopologyByExample.SoberSpace (sp42) :=
  propLogic73 _ _ _ Shared02.fact285 Shared03.fact1326 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1607 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic28 _ _ _ Shared03.fact950 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1608 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic73 _ _ _ Shared02.fact280 Shared03.fact996 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1609 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact953 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1610 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact952 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1611 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic73 _ _ _ Shared02.fact263 Shared03.fact972 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1612 : CompactSpace (sp42) :=
  propLogic73 _ _ _ Shared02.fact254 Shared03.fact1260 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1613 : LocallyCompactSpace (sp42) :=
  propLogic73 _ _ _ Shared02.fact276 Shared03.fact971 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1614 : PrespectralSpace (sp42) :=
  propLogic73 _ _ _ Shared02.fact258 Shared03.fact970 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1615 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic73 _ _ _ Shared02.fact252 Shared03.fact1324 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1616 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic21 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1617 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic21 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1618 : ¬(Finite (sp42)) :=
  propLogic21 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1619 : ¬(Countable (sp42)) :=
  propLogic21 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1620 : FirstCountableTopology (sp42) :=
  propLogic73 _ _ _ Shared02.fact270 Shared03.fact979 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1621 : ¬(SecondCountableTopology (sp42)) :=
  propLogic21 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1622 : BaireSpace (sp42) :=
  propLogic73 _ _ _ Shared02.fact248 Shared03.fact958 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1623 : T0Space (sp42) :=
  propLogic73 _ _ _ Shared02.fact290 Shared03.fact948 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1624 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic52 _ _ _ Shared00.fact653 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1625 : ¬(T1Space (sp12)) :=
  propLogic51 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1626 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic51 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1627 : ¬(T2Space (sp12)) :=
  propLogic51 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1628 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic52 _ _ _ Shared00.fact637 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1629 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic52 _ _ _ Shared00.fact659 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1630 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic52 _ _ _ Shared00.fact652 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1631 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic52 _ _ _ Shared00.fact615 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1632 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic52 _ _ _ Shared00.fact648 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1633 : TopologyByExample.BSpace (sp12) :=
  propLogic53 _ _ _ Shared02.fact243 Shared00.fact618 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1634 : TopologyByExample.CSpace (sp12) :=
  propLogic53 _ _ _ Shared02.fact251 Shared00.fact622 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1635 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic53 _ _ _ Shared02.fact263 Shared00.fact632 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1636 : CompactSpace (sp12) :=
  propLogic53 _ _ _ Shared02.fact254 Shared00.fact627 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1637 : LocallyCompactSpace (sp12) :=
  propLogic53 _ _ _ Shared02.fact276 Shared00.fact647 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1638 : PrespectralSpace (sp12) :=
  propLogic53 _ _ _ Shared02.fact258 Shared00.fact629 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1639 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic53 _ _ _ Shared02.fact252 Shared00.fact625 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1640 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic51 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1641 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic51 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1642 : ¬(Finite (sp12)) :=
  propLogic51 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1643 : ¬(Countable (sp12)) :=
  propLogic51 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1644 : FirstCountableTopology (sp12) :=
  propLogic53 _ _ _ Shared02.fact270 Shared00.fact642 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1645 : ¬(SecondCountableTopology (sp12)) :=
  propLogic51 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1646 : BaireSpace (sp12) :=
  propLogic53 _ _ _ Shared02.fact248 Shared00.fact620 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1647 : T0Space (sp12) :=
  propLogic53 _ _ _ Shared02.fact290 Shared00.fact654 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1648 : TopologyByExample.TDSpace (sp39) :=
  propLogic27 _ _ _ Shared02.fact289 Shared03.fact609 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1649 : ¬(T1Space (sp39)) :=
  propLogic22 _ _ _ Shared03.fact612 («conditional_rule.sum-t1» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1650 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic22 _ _ _ Shared03.fact600 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1651 : ¬(T2Space (sp39)) :=
  propLogic22 _ _ _ Shared03.fact614 («conditional_rule.sum-t2» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1652 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic22 _ _ _ Shared03.fact591 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1653 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic22 _ _ _ Shared03.fact599 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1654 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic22 _ _ _ Shared03.fact607 («conditional_rule.sum-sober» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1655 : AlexandrovDiscrete (sp39) :=
  propLogic27 _ _ _ fact665 Shared03.fact569 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1656 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic22 _ _ _ Shared03.fact593 («conditional_rule.sum-scott» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1657 : TopologyByExample.BSpace (sp39) :=
  propLogic27 _ _ _ Shared02.fact243 Shared03.fact571 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1658 : TopologyByExample.CSpace (sp39) :=
  propLogic27 _ _ _ Shared02.fact251 Shared03.fact577 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1659 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic27 _ _ _ Shared02.fact263 Shared03.fact586 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1660 : CompactSpace (sp39) :=
  propLogic27 _ _ _ Shared02.fact254 Shared03.fact580 («conditional_rule.sum-compact» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1661 : LocallyCompactSpace (sp39) :=
  propLogic27 _ _ _ Shared02.fact276 Shared03.fact585 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1662 : PrespectralSpace (sp39) :=
  propLogic27 _ _ _ Shared02.fact258 Shared03.fact583 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1663 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic27 _ _ _ Shared02.fact252 Shared01.fact130 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1664 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic24 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1665 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic22 _ _ _ Shared03.fact622 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1666 : ¬(Finite (sp39)) :=
  propLogic22 _ _ _ Shared03.fact594 («conditional_rule.sum-finite» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1667 : ¬(Countable (sp39)) :=
  propLogic22 _ _ _ Shared03.fact589 («conditional_rule.sum-countable» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1668 : FirstCountableTopology (sp39) :=
  propLogic27 _ _ _ Shared02.fact270 Shared03.fact596 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1669 : ¬(SecondCountableTopology (sp39)) :=
  propLogic22 _ _ _ Shared03.fact605 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1670 : BaireSpace (sp39) :=
  propLogic27 _ _ _ Shared02.fact248 Shared03.fact573 («conditional_rule.sum-baire» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1671 : T0Space (sp39) :=
  propLogic27 _ _ _ Shared02.fact290 Shared03.fact598 («conditional_rule.sum-t0» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1672 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic22 _ _ _ Shared03.fact43 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1673 : ¬(T1Space (sp47)) :=
  propLogic24 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1674 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic24 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1675 : ¬(T2Space (sp47)) :=
  propLogic24 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1676 : TopologyByExample.DSpace (sp47) :=
  propLogic27 _ _ _ Shared02.fact266 Shared03.fact881 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1677 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic27 _ _ _ Shared02.fact297 Shared03.fact883 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1678 : TopologyByExample.SoberSpace (sp47) :=
  propLogic27 _ _ _ Shared02.fact285 Shared03.fact882 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1679 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic22 _ _ _ Shared03.fact44 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1680 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic27 _ _ _ Shared02.fact280 Shared00.fact319 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1681 : TopologyByExample.BSpace (sp47) :=
  propLogic27 _ _ _ Shared02.fact243 Shared03.fact76 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1682 : TopologyByExample.CSpace (sp47) :=
  propLogic27 _ _ _ Shared02.fact251 Shared03.fact77 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1683 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic27 _ _ _ Shared02.fact263 Shared03.fact79 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1684 : CompactSpace (sp47) :=
  propLogic27 _ _ _ Shared02.fact254 Shared03.fact531 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1685 : LocallyCompactSpace (sp47) :=
  propLogic27 _ _ _ Shared02.fact276 Shared03.fact78 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1686 : PrespectralSpace (sp47) :=
  propLogic27 _ _ _ Shared02.fact258 Shared03.fact533 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1687 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic27 _ _ _ Shared02.fact252 Shared03.fact61 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1688 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic24 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1689 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic24 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1690 : ¬(Finite (sp47)) :=
  propLogic24 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1691 : ¬(Countable (sp47)) :=
  propLogic24 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1692 : FirstCountableTopology (sp47) :=
  propLogic27 _ _ _ Shared02.fact270 Shared03.fact900 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1693 : ¬(SecondCountableTopology (sp47)) :=
  propLogic24 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1694 : BaireSpace (sp47) :=
  propLogic27 _ _ _ Shared02.fact248 Shared00.fact312 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1695 : T0Space (sp47) :=
  propLogic27 _ _ _ Shared02.fact290 Shared03.fact42 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1696 : TopologyByExample.TDSpace (sp44) :=
  propLogic27 _ _ _ Shared02.fact289 Shared02.fact398 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1697 : ¬(T1Space (sp44)) :=
  propLogic24 _ _ _ Shared02.fact291 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1698 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic24 _ _ _ Shared02.fact275 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1699 : ¬(T2Space (sp44)) :=
  propLogic24 _ _ _ Shared02.fact293 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1700 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic22 _ _ _ Shared03.fact1081 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1701 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic22 _ _ _ Shared03.fact1096 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1702 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic22 _ _ _ Shared03.fact1097 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1703 : AlexandrovDiscrete (sp44) :=
  propLogic27 _ _ _ fact665 Shared03.fact1064 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1704 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic27 _ _ _ Shared02.fact280 Shared03.fact1091 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1705 : TopologyByExample.BSpace (sp44) :=
  propLogic27 _ _ _ Shared02.fact243 Shared03.fact1065 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1706 : TopologyByExample.CSpace (sp44) :=
  propLogic27 _ _ _ Shared02.fact251 Shared03.fact1069 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1707 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic27 _ _ _ Shared02.fact263 Shared03.fact1077 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1708 : CompactSpace (sp44) :=
  propLogic27 _ _ _ Shared02.fact254 Shared02.fact384 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1709 : LocallyCompactSpace (sp44) :=
  propLogic27 _ _ _ Shared02.fact276 Shared03.fact1076 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1710 : PrespectralSpace (sp44) :=
  propLogic27 _ _ _ Shared02.fact258 Shared03.fact1074 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1711 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic27 _ _ _ Shared02.fact252 Shared02.fact383 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1712 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic24 _ _ _ Shared02.fact267 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1713 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic24 _ _ _ Shared02.fact304 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1714 : ¬(Finite (sp44)) :=
  propLogic24 _ _ _ Shared02.fact268 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1715 : ¬(Countable (sp44)) :=
  propLogic24 _ _ _ Shared02.fact265 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1716 : FirstCountableTopology (sp44) :=
  propLogic27 _ _ _ Shared02.fact270 Shared03.fact1085 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1717 : ¬(SecondCountableTopology (sp44)) :=
  propLogic24 _ _ _ Shared02.fact282 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1718 : BaireSpace (sp44) :=
  propLogic27 _ _ _ Shared02.fact248 Shared03.fact1067 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1719 : T0Space (sp44) :=
  propLogic27 _ _ _ Shared02.fact290 Shared03.fact1095 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1720 : TopologyByExample.DSpace Bool :=
  propLogic0 _ _ Shared03.fact243 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Bool)))
private theorem fact1721 : TopologyByExample.CoherentSpace Bool :=
  propLogic0 _ _ Shared03.fact224 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Bool)))
private theorem fact1722 : Countable Bool :=
  propLogic0 _ _ Shared03.fact216 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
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
theorem witness174 : (TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨Shared03.fact417, Shared03.fact354, Shared03.fact376, Shared00.fact305, Shared03.fact391, Shared03.fact387, Shared03.fact422, Shared03.fact357, Shared03.fact418, Shared03.fact361, Shared03.fact360, Shared03.fact388, Shared03.fact368, Shared03.fact359, Shared03.fact380, Shared03.fact377, Shared03.fact410, Shared00.fact307, Shared03.fact393, Shared03.fact364, Shared03.fact397, Shared03.fact420, Shared03.fact372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (557111 : Nat).testBit i.val) :=
  Core.mk_realises 557111 (dec_true Shared03.fact417) (dec_true Shared03.fact354) (dec_true Shared03.fact376) (dec_false Shared00.fact305) (dec_true Shared03.fact391) (dec_true Shared03.fact387) (dec_false Shared03.fact422) (dec_false Shared03.fact357) (dec_false Shared03.fact418) (dec_false Shared03.fact361) (dec_false Shared03.fact360) (dec_false Shared03.fact388) (dec_false Shared03.fact368) (dec_false Shared03.fact359) (dec_false Shared03.fact380) (dec_true Shared03.fact377) (dec_false Shared03.fact410) (dec_false Shared00.fact307) (dec_false Shared03.fact393) (dec_true Shared03.fact364) (dec_false Shared03.fact397) (dec_false Shared03.fact420) (dec_false Shared03.fact372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, Shared03.fact425, realises174⟩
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
theorem witness188 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared03.fact424, Shared03.fact401, Shared03.fact403, Shared03.fact427, Shared03.fact392, Shared03.fact428, Shared03.fact423, Shared03.fact358, Shared03.fact419, Shared03.fact362, Shared03.fact374, Shared03.fact389, Shared03.fact379, Shared03.fact404, Shared03.fact381, Shared03.fact378, Shared03.fact411, Shared03.fact429, Shared03.fact394, Shared03.fact390, Shared03.fact398, Shared03.fact421, Shared03.fact373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (561201 : Nat).testBit i.val) :=
  Core.mk_realises 561201 (dec_true Shared03.fact424) (dec_false Shared03.fact401) (dec_false Shared03.fact403) (dec_false Shared03.fact427) (dec_true Shared03.fact392) (dec_true Shared03.fact428) (dec_false Shared03.fact423) (dec_false Shared03.fact358) (dec_false Shared03.fact419) (dec_false Shared03.fact362) (dec_false Shared03.fact374) (dec_false Shared03.fact389) (dec_true Shared03.fact379) (dec_false Shared03.fact404) (dec_false Shared03.fact381) (dec_true Shared03.fact378) (dec_false Shared03.fact411) (dec_false Shared03.fact429) (dec_false Shared03.fact394) (dec_true Shared03.fact390) (dec_false Shared03.fact398) (dec_false Shared03.fact421) (dec_false Shared03.fact373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared03.fact426, realises188⟩
-- 00000000100101000000100: sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness232 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨Shared03.fact1168, fact413, fact414, fact415, Shared03.fact1138, Shared03.fact1174, Shared03.fact1166, Shared03.fact1112, Shared03.fact1160, Shared03.fact1115, Shared03.fact1119, Shared03.fact1135, fact416, Shared03.fact1149, Shared03.fact1126, Shared03.fact1125, Shared03.fact1151, fact417, Shared03.fact1141, Shared03.fact1136, Shared03.fact1146, Shared03.fact1163, Shared03.fact1117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises232 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  Core.mk_realises 1059072 (dec_false Shared03.fact1168) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false Shared03.fact1138) (dec_false Shared03.fact1174) (dec_false Shared03.fact1166) (dec_false Shared03.fact1112) (dec_true Shared03.fact1160) (dec_false Shared03.fact1115) (dec_false Shared03.fact1119) (dec_true Shared03.fact1135) (dec_false fact416) (dec_true Shared03.fact1149) (dec_false Shared03.fact1126) (dec_false Shared03.fact1125) (dec_false Shared03.fact1151) (dec_false fact417) (dec_false Shared03.fact1141) (dec_false Shared03.fact1136) (dec_true Shared03.fact1146) (dec_false Shared03.fact1163) (dec_false Shared03.fact1117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow232 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, Shared03.fact1173, realises232⟩
-- 10000000000111000000100: sum(either-or, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  Core.mk_realises 1062913 (dec_true fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_true fact429) (dec_true fact430) (dec_true fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_true fact438) (dec_false fact439) (dec_false fact440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact441, realises236⟩
-- 10000000000111100000100: sum(either-or, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness254 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises254 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  Core.mk_realises 1079297 (dec_true fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_true fact454) (dec_true fact455) (dec_true fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_true fact462) (dec_false fact463) (dec_false fact464)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow254 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact465, realises254⟩
-- 00001000000111100000100: sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness255 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact466, fact467, fact468, fact469, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact479, fact481, fact483, fact485, fact490, fact492, fact493, fact494, fact496, fact498, fact500, fact501⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises255 : Core.studyRow (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  Core.mk_realises 1079312 (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_true fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_true fact479) (dec_true fact481) (dec_true fact483) (dec_true fact485) (dec_false fact490) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact496) (dec_true fact498) (dec_false fact500) (dec_false fact501)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow255 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact503, realises255⟩
-- 10001000000111100000100: sum(either-or, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness256 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises256 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  Core.mk_realises 1079313 (dec_true fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_true fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_true fact515) (dec_true fact516) (dec_true fact517) (dec_true fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_true fact524) (dec_false fact525) (dec_false fact526)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow256 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact527, realises256⟩
-- 11001000000111100000100: sum(double-arrow, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness257 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact532, fact533, fact534, fact535, fact537, fact538, fact539, fact545, fact547, fact550, fact551, fact558, fact559, fact560, fact564, fact565, fact570, fact571, fact573, fact574, fact575, fact576, fact577⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises257 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  Core.mk_realises 1079315 (dec_true fact532) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_true fact537) (dec_false fact538) (dec_false fact539) (dec_false fact545) (dec_false fact547) (dec_false fact550) (dec_false fact551) (dec_true fact558) (dec_true fact559) (dec_true fact560) (dec_true fact564) (dec_false fact565) (dec_false fact570) (dec_false fact571) (dec_false fact573) (dec_false fact574) (dec_true fact575) (dec_false fact576) (dec_false fact577)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact579, realises257⟩
-- 00000000100111100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness258 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact589, fact594, fact596, fact598, fact601, fact604, fact607, fact610, fact614, fact617, fact618, fact619, fact622, fact625, fact628, fact629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises258 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  Core.mk_realises 1079552 (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact589) (dec_true fact594) (dec_false fact596) (dec_false fact598) (dec_true fact601) (dec_true fact604) (dec_true fact607) (dec_true fact610) (dec_false fact614) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact622) (dec_true fact625) (dec_false fact628) (dec_false fact629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact632, realises258⟩
-- 00000000111111100000100: sum(either-or, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  Core.mk_realises 1081088 (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_true fact641) (dec_true fact642) (dec_true fact643) (dec_true fact644) (dec_true fact645) (dec_true fact646) (dec_true fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_true fact653) (dec_false fact654) (dec_false fact655)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact656, realises261⟩
-- 10000001111111100000100: sum(nat-upper-alexandrov, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness262 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact667, fact668, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises262 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  Core.mk_realises 1081217 (dec_true fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_true fact667) (dec_true fact668) (dec_true fact670) (dec_true fact671) (dec_true fact672) (dec_true fact673) (dec_true fact674) (dec_true fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_true fact681) (dec_false fact682) (dec_false fact683)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact684, realises262⟩
-- 00000000100101010000100: sum(either-or, sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness284 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises284 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  Core.mk_realises 1091840 (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_true fact693) (dec_false fact694) (dec_false fact695) (dec_true fact696) (dec_false fact697) (dec_true fact698) (dec_false fact699) (dec_true fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705) (dec_false fact706) (dec_false fact707)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow284 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact708, realises284⟩
-- 00000000101101010000100: sum(either-or, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness286 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises286 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  Core.mk_realises 1092864 (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_true fact717) (dec_false fact718) (dec_true fact719) (dec_true fact720) (dec_false fact721) (dec_true fact722) (dec_false fact723) (dec_true fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow286 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact732, realises286⟩
-- 00000000100111010000100: open-extension(sum(either-or, sum(real-scott, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness292 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact733, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises292 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  Core.mk_realises 1095936 (dec_false fact733) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_true fact742) (dec_false fact743) (dec_false fact744) (dec_true fact745) (dec_true fact746) (dec_true fact747) (dec_false fact748) (dec_true fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_true fact754) (dec_false fact755) (dec_false fact756)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow292 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, fact757, realises292⟩
-- 00000000101111010000100: open-extension(sum(either-or, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness294 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact758, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises294 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  Core.mk_realises 1096960 (dec_false fact758) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_true fact767) (dec_false fact768) (dec_true fact769) (dec_true fact770) (dec_true fact771) (dec_true fact772) (dec_false fact773) (dec_true fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_true fact779) (dec_false fact780) (dec_false fact781)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow294 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact782, realises294⟩
-- 00001000000111110000100: sum(either-or, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness307 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises307 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  Core.mk_realises 1112080 (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_true fact794) (dec_true fact795) (dec_true fact796) (dec_true fact797) (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_true fact803) (dec_false fact804) (dec_false fact805)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow307 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact806, realises307⟩
-- 10001000000111110000100: sum(either-or, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness308 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises308 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  Core.mk_realises 1112081 (dec_true fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_true fact818) (dec_true fact819) (dec_true fact820) (dec_true fact821) (dec_true fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_true fact827) (dec_false fact828) (dec_false fact829)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow308 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact830, realises308⟩
-- 11001000000111110000100: sum(double-arrow, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness309 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) := ⟨fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises309 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  Core.mk_realises 1112083 (dec_true fact831) (dec_true fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_true fact842) (dec_true fact843) (dec_true fact844) (dec_true fact845) (dec_true fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853) (dec_false fact854) (dec_false fact855)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow309 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)), inferInstance, fact856, realises309⟩
-- 00000000100111110000100: sum(either-or, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness310 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises310 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  Core.mk_realises 1112320 (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865) (dec_false fact866) (dec_false fact867) (dec_true fact868) (dec_true fact869) (dec_true fact870) (dec_true fact871) (dec_true fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877) (dec_false fact878) (dec_false fact879)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow310 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact880, realises310⟩
-- 10000001011111110000100: sum(either-or, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness312 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises312 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  Core.mk_realises 1113729 (dec_true fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact888) (dec_false fact889) (dec_true fact890) (dec_true fact891) (dec_true fact892) (dec_true fact893) (dec_true fact894) (dec_true fact895) (dec_true fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901) (dec_false fact902) (dec_false fact903)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow312 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact904, realises312⟩
-- 00000000111111110000100: sum(either-or, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness313 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises313 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  Core.mk_realises 1113856 (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_true fact914) (dec_true fact915) (dec_true fact916) (dec_true fact917) (dec_true fact918) (dec_true fact919) (dec_true fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925) (dec_false fact926) (dec_false fact927)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow313 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact928, realises313⟩
-- 10000001111111110000100: sum(either-or, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness314 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises314 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  Core.mk_realises 1113985 (dec_true fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_true fact936) (dec_true fact937) (dec_true fact938) (dec_true fact939) (dec_true fact940) (dec_true fact941) (dec_true fact942) (dec_true fact943) (dec_true fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_false fact950) (dec_false fact951)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow314 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact952, realises314⟩
-- 10001110000000000000110: product(erdos-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness329 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact953, fact955, fact956, fact957, fact958, fact960, fact959, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises329 : Core.studyRow ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  Core.mk_realises 3145841 (dec_true fact953) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_true fact958) (dec_true fact960) (dec_true fact959) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_true fact974) (dec_true fact975) (dec_false fact976)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow329 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact977, realises329⟩
-- 11111110000000010000110: erdos-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness378 : (TopologyByExample.TDSpace TopologyByExample.ErdosSpace) ∧ (T1Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ErdosSpace) ∧ (T2Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ErdosSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(CompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ErdosSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace)) ∧ (¬(Finite TopologyByExample.ErdosSpace)) ∧ (¬(Countable TopologyByExample.ErdosSpace)) ∧ (FirstCountableTopology TopologyByExample.ErdosSpace) ∧ (SecondCountableTopology TopologyByExample.ErdosSpace) ∧ (¬(BaireSpace TopologyByExample.ErdosSpace)) := ⟨Shared00.fact256, Shared00.fact231, Shared00.fact235, Shared00.fact230, Shared00.fact252, Shared00.fact259, Shared00.fact249, Shared00.fact234, Shared00.fact257, Shared00.fact237, Shared00.fact246, Shared00.fact250, Shared00.fact248, Shared00.fact245, Shared00.fact236, Shared00.fact247, Shared00.fact255, Shared00.fact232, Shared00.fact253, Shared00.fact251, Shared00.fact254, Shared00.fact241, Shared00.fact240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises378 : Core.studyRow (TopologyByExample.ErdosSpace) = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  Core.mk_realises 3178623 (dec_true Shared00.fact256) (dec_true Shared00.fact231) (dec_true Shared00.fact235) (dec_true Shared00.fact230) (dec_true Shared00.fact252) (dec_true Shared00.fact259) (dec_true Shared00.fact249) (dec_false Shared00.fact234) (dec_false Shared00.fact257) (dec_false Shared00.fact237) (dec_false Shared00.fact246) (dec_false Shared00.fact250) (dec_false Shared00.fact248) (dec_false Shared00.fact245) (dec_false Shared00.fact236) (dec_true Shared00.fact247) (dec_false Shared00.fact255) (dec_false Shared00.fact232) (dec_false Shared00.fact253) (dec_false Shared00.fact251) (dec_true Shared00.fact254) (dec_true Shared00.fact241) (dec_false Shared00.fact240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow378 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosSpace), inferInstance, Shared00.fact258, realises378⟩
-- 10001110000010010000110: open-extension(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness385 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) := ⟨fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises385 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)) = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  Core.mk_realises 3182705 (dec_true fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true fact982) (dec_true fact983) (dec_true fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_true fact990) (dec_false fact991) (dec_false fact992) (dec_true fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_true fact999) (dec_false fact1000)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow385 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)), inferInstance, fact1001, realises385⟩
-- 10000000000111100000001: sum(fort-two-to-c, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness566 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1025⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises566 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  Core.mk_realises 4225025 (dec_true fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_true fact1014) (dec_true fact1015) (dec_true fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_true fact1025)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow566 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1026, realises566⟩
-- 11001110000111100000001: product(fort-two-to-c, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness572 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1027, fact1028, fact1030, fact1031, fact1033, fact1036, fact1035, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises572 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  Core.mk_realises 4225139 (dec_true fact1027) (dec_true fact1028) (dec_false fact1030) (dec_false fact1031) (dec_true fact1033) (dec_true fact1036) (dec_true fact1035) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_true fact1041) (dec_true fact1042) (dec_true fact1043) (dec_true fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_true fact1052)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow572 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1053, realises572⟩
-- 00000000000111110000001: sum(either-or, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness647 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises647 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  Core.mk_realises 4257792 (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_true fact1065) (dec_true fact1066) (dec_true fact1067) (dec_true fact1068) (dec_true fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_true fact1076)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow647 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1077, realises647⟩
-- 00001110000111110000001: sum(either-or, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness652 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises652 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  Core.mk_realises 4257904 (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_true fact1082) (dec_true fact1083) (dec_true fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1089) (dec_true fact1090) (dec_true fact1091) (dec_true fact1092) (dec_true fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_true fact1100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow652 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1101, realises652⟩
-- 11111110000111110100001: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness672 : (TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (LocallyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (PrespectralSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (BaireSpace TopologyByExample.FortTwoToC.Space) := ⟨fact4, fact3, fact39, fact2, fact1032, fact1102, fact1034, fact17, fact19, fact22, fact21, fact28, fact12, fact27, fact36, fact1103, fact40, fact35, fact15, fact48, fact50, fact14, fact1024⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises672 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  Core.mk_realises 4388991 (dec_true fact4) (dec_true fact3) (dec_true fact39) (dec_true fact2) (dec_true fact1032) (dec_true fact1102) (dec_true fact1034) (dec_false fact17) (dec_false fact19) (dec_false fact22) (dec_false fact21) (dec_true fact28) (dec_true fact12) (dec_true fact27) (dec_true fact36) (dec_true fact1103) (dec_false fact40) (dec_true fact35) (dec_false fact15) (dec_false fact48) (dec_false fact50) (dec_false fact14) (dec_true fact1024)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow672 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact54, realises672⟩
-- 10001100000000000001001: closed-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness678 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises678 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  Core.mk_realises 4718641 (dec_true fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108) (dec_true fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123) (dec_false fact1124) (dec_false fact1125) (dec_true fact1126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow678 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1127, realises678⟩
-- 00001100000010000001001: closed-extension(open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness688 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1128, fact1129, fact1131, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1130, fact1149, fact1156, fact1157, fact1158, fact1154, fact1159, fact1160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises688 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  Core.mk_realises 4722736 (dec_false fact1128) (dec_false fact1129) (dec_false fact1131) (dec_false fact1137) (dec_true fact1138) (dec_true fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1130) (dec_false fact1149) (dec_false fact1156) (dec_false fact1157) (dec_true fact1158) (dec_false fact1154) (dec_false fact1159) (dec_true fact1160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow688 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1161, realises688⟩
-- 10001100000010000001001: closed-extension(open-extension(sum(poset-two-zeros, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness689 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1162, fact1171, fact1173, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1172, fact1189, fact1192, fact1193, fact1163, fact1169, fact1194, fact1195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises689 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  Core.mk_realises 4722737 (dec_true fact1162) (dec_false fact1171) (dec_false fact1173) (dec_false fact1177) (dec_true fact1178) (dec_true fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1172) (dec_false fact1189) (dec_false fact1192) (dec_false fact1193) (dec_true fact1163) (dec_false fact1169) (dec_false fact1194) (dec_true fact1195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow689 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1196, realises689⟩
-- 00001100000000010001001: closed-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness707 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises707 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  Core.mk_realises 4751408 (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_true fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_true fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_false fact1217) (dec_false fact1218) (dec_true fact1219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow707 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1220, realises707⟩
-- 10001100000000010001001: closed-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness708 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact1221, fact1227, fact1229, fact1231, fact1232, fact1233, fact1230, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1246, fact1225, fact1247, fact1248, fact1244, fact1249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises708 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  Core.mk_realises 4751409 (dec_true fact1221) (dec_false fact1227) (dec_false fact1229) (dec_false fact1231) (dec_true fact1232) (dec_true fact1233) (dec_false fact1230) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_true fact1242) (dec_false fact1243) (dec_false fact1246) (dec_false fact1225) (dec_true fact1247) (dec_false fact1248) (dec_false fact1244) (dec_true fact1249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow708 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact1250, realises708⟩
-- 00001100000010010001001: closed-extension(open-extension(sum(nat-top-scott, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness720 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1251, fact1252, fact1254, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1278, fact1279, fact1280, fact1276, fact1281, fact1282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises720 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  Core.mk_realises 4755504 (dec_false fact1251) (dec_false fact1252) (dec_false fact1254) (dec_false fact1258) (dec_true fact1259) (dec_true fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_true fact1267) (dec_false fact1268) (dec_false fact1269) (dec_true fact1270) (dec_false fact1271) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1276) (dec_false fact1281) (dec_true fact1282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow720 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1283, realises720⟩
-- 10001100000010010001001: closed-extension(open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness721 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1284, fact1293, fact1295, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1317, fact1318, fact1285, fact1291, fact1319, fact1320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises721 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  Core.mk_realises 4755505 (dec_true fact1284) (dec_false fact1293) (dec_false fact1295) (dec_false fact1301) (dec_true fact1302) (dec_true fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_true fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_false fact1314) (dec_false fact1317) (dec_false fact1318) (dec_true fact1285) (dec_false fact1291) (dec_false fact1319) (dec_true fact1320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow721 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1321, realises721⟩
-- 00001110000111000000101: sum(either-or, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness772 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises772 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  Core.mk_realises 5257328 (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_true fact1326) (dec_true fact1327) (dec_true fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_true fact1333) (dec_true fact1334) (dec_true fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_true fact1342) (dec_false fact1343) (dec_true fact1344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow772 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1345, realises772⟩
-- 00001000000111100000101: closed-extension(sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness797 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1346, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises797 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  Core.mk_realises 5273616 (dec_false fact1346) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_true fact1359) (dec_true fact1360) (dec_true fact1361) (dec_true fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1369) (dec_true fact1370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow797 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1371, realises797⟩
-- 10001000000111100000101: closed-extension(sum(either-or, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness798 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1372, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises798 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  Core.mk_realises 5273617 (dec_true fact1372) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_true fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_true fact1385) (dec_true fact1386) (dec_true fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_true fact1393) (dec_false fact1394) (dec_true fact1395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow798 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1396, realises798⟩
-- 00001110000111100000101: sum(either-or, product(cantor-two-origins, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness799 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises799 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  Core.mk_realises 5273712 (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_true fact1401) (dec_true fact1402) (dec_true fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_true fact1408) (dec_true fact1409) (dec_true fact1410) (dec_true fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1417) (dec_false fact1418) (dec_true fact1419)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow799 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1420, realises799⟩
-- 10001110000111100000101: product(either-or, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness800 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1421, fact1422, fact1423, fact1424, fact470, fact1426, fact1425, fact1427, fact1428, fact1429, fact1430, fact478, fact480, fact482, fact484, fact489, fact491, fact1431, fact1432, fact495, fact497, fact499, fact1433⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises800 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  Core.mk_realises 5273713 (dec_true fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_true fact470) (dec_true fact1426) (dec_true fact1425) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_true fact478) (dec_true fact480) (dec_true fact482) (dec_true fact484) (dec_false fact489) (dec_false fact491) (dec_false fact1431) (dec_false fact1432) (dec_false fact495) (dec_true fact497) (dec_false fact499) (dec_true fact1433)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow800 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact502, realises800⟩
-- 11001110000111100000101: sum(double-arrow, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness801 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1434, fact1435, fact1436, fact1437, fact1438, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises801 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  Core.mk_realises 5273715 (dec_true fact1434) (dec_true fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_true fact1440) (dec_true fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true fact1446) (dec_true fact1447) (dec_true fact1448) (dec_true fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_true fact1455) (dec_false fact1456) (dec_true fact1459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow801 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1460, realises801⟩
-- 00001110100111100000101: sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness803 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact580, fact1462, fact1464, fact1466, fact1467, fact1470, fact1471, fact588, fact593, fact595, fact597, fact600, fact603, fact606, fact609, fact613, fact616, fact1473, fact1475, fact621, fact624, fact627, fact1477⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises803 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  Core.mk_realises 5273968 (dec_false fact580) (dec_false fact1462) (dec_false fact1464) (dec_false fact1466) (dec_true fact1467) (dec_true fact1470) (dec_true fact1471) (dec_false fact588) (dec_true fact593) (dec_false fact595) (dec_false fact597) (dec_true fact600) (dec_true fact603) (dec_true fact606) (dec_true fact609) (dec_false fact613) (dec_false fact616) (dec_false fact1473) (dec_false fact1475) (dec_false fact621) (dec_true fact624) (dec_false fact627) (dec_true fact1477)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow803 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact631, realises803⟩
-- 00001110111111100000101: sum(either-or, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness807 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises807 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  Core.mk_realises 5275504 (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_true fact1482) (dec_true fact1483) (dec_true fact1484) (dec_false fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488) (dec_true fact1489) (dec_true fact1490) (dec_true fact1491) (dec_true fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_true fact1498) (dec_false fact1499) (dec_true fact1500)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow807 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1501, realises807⟩
-- 10001111111111100000101: product(either-or, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness809 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact657, fact1461, fact1463, fact1465, fact591, fact1469, fact1468, fact666, fact592, fact669, fact590, fact599, fact602, fact605, fact608, fact612, fact615, fact1472, fact1474, fact620, fact623, fact626, fact1476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises809 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  Core.mk_realises 5275633 (dec_true fact657) (dec_false fact1461) (dec_false fact1463) (dec_false fact1465) (dec_true fact591) (dec_true fact1469) (dec_true fact1468) (dec_true fact666) (dec_true fact592) (dec_true fact669) (dec_true fact590) (dec_true fact599) (dec_true fact602) (dec_true fact605) (dec_true fact608) (dec_false fact612) (dec_false fact615) (dec_false fact1472) (dec_false fact1474) (dec_false fact620) (dec_true fact623) (dec_false fact626) (dec_true fact1476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow809 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact630, realises809⟩
-- 00000000000111110000101: sum(either-or, product(closed-ray-omega-one, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness863 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises863 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  Core.mk_realises 5306368 (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_true fact1514) (dec_true fact1515) (dec_true fact1516) (dec_true fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_true fact1522) (dec_false fact1523) (dec_true fact1524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow863 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1525, realises863⟩
-- 00001000000111110000101: closed-extension(sum(either-or, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness865 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1526, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises865 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  Core.mk_realises 5306384 (dec_false fact1526) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_true fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_false fact1548) (dec_true fact1549)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow865 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1550, realises865⟩
-- 10001000000111110000101: closed-extension(sum(either-or, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness866 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1551, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises866 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  Core.mk_realises 5306385 (dec_true fact1551) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_true fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566) (dec_true fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_true fact1572) (dec_false fact1573) (dec_true fact1574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow866 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1575, realises866⟩
-- 00000000100111110000101: sum(either-or, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness869 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises869 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  Core.mk_realises 5306624 (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_true fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_true fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_true fact1596) (dec_false fact1597) (dec_true fact1598)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow869 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1599, realises869⟩
-- 00001110100111110000101: sum(either-or, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness870 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises870 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  Core.mk_realises 5306736 (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_true fact1604) (dec_true fact1605) (dec_true fact1606) (dec_false fact1607) (dec_true fact1608) (dec_false fact1609) (dec_false fact1610) (dec_true fact1611) (dec_true fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_true fact1620) (dec_false fact1621) (dec_true fact1622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow870 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1623, realises870⟩
-- 00000000011111110000101: sum(either-or, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness871 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises871 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  Core.mk_realises 5307904 (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_true fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1638) (dec_true fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_true fact1644) (dec_false fact1645) (dec_true fact1646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow871 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1647, realises871⟩
-- 10000001011111110000101: sum(either-or, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness872 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises872 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  Core.mk_realises 5308033 (dec_true fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_true fact1655) (dec_false fact1656) (dec_true fact1657) (dec_true fact1658) (dec_true fact1659) (dec_true fact1660) (dec_true fact1661) (dec_true fact1662) (dec_true fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_true fact1668) (dec_false fact1669) (dec_true fact1670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow872 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1671, realises872⟩
-- 00001110111111110000101: sum(either-or, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness874 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises874 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  Core.mk_realises 5308272 (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_true fact1676) (dec_true fact1677) (dec_true fact1678) (dec_false fact1679) (dec_true fact1680) (dec_true fact1681) (dec_true fact1682) (dec_true fact1683) (dec_true fact1684) (dec_true fact1685) (dec_true fact1686) (dec_true fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_true fact1692) (dec_false fact1693) (dec_true fact1694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow874 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1695, realises874⟩
-- 10000001111111110000101: sum(either-or, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness875 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises875 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  Core.mk_realises 5308289 (dec_true fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_true fact1703) (dec_true fact1704) (dec_true fact1705) (dec_true fact1706) (dec_true fact1707) (dec_true fact1708) (dec_true fact1709) (dec_true fact1710) (dec_true fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_true fact1716) (dec_false fact1717) (dec_true fact1718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow875 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1719, realises875⟩
-- 10001111111111110000101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness876 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared02.fact289, Shared02.fact291, Shared02.fact275, Shared02.fact293, Shared02.fact266, Shared02.fact297, Shared02.fact285, fact665, Shared02.fact280, Shared02.fact243, Shared02.fact251, Shared02.fact263, Shared02.fact254, Shared02.fact276, Shared02.fact258, Shared02.fact252, Shared02.fact267, Shared02.fact304, Shared02.fact268, Shared02.fact265, Shared02.fact270, Shared02.fact282, Shared02.fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises876 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  Core.mk_realises 5308401 (dec_true Shared02.fact289) (dec_false Shared02.fact291) (dec_false Shared02.fact275) (dec_false Shared02.fact293) (dec_true Shared02.fact266) (dec_true Shared02.fact297) (dec_true Shared02.fact285) (dec_true fact665) (dec_true Shared02.fact280) (dec_true Shared02.fact243) (dec_true Shared02.fact251) (dec_true Shared02.fact263) (dec_true Shared02.fact254) (dec_true Shared02.fact276) (dec_true Shared02.fact258) (dec_true Shared02.fact252) (dec_false Shared02.fact267) (dec_false Shared02.fact304) (dec_false Shared02.fact268) (dec_false Shared02.fact265) (dec_true Shared02.fact270) (dec_false Shared02.fact282) (dec_true Shared02.fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow876 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, Shared02.fact290, realises876⟩
-- 11111110000111110100101: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness887 : (TopologyByExample.TDSpace TopologyByExample.DoubleArrow) ∧ (T1Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleArrow) ∧ (T2Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.DSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.SoberSpace TopologyByExample.DoubleArrow) ∧ (¬(AlexandrovDiscrete TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow) ∧ (CompactSpace TopologyByExample.DoubleArrow) ∧ (LocallyCompactSpace TopologyByExample.DoubleArrow) ∧ (PrespectralSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (¬(SecondCountableTopology TopologyByExample.DoubleArrow)) ∧ (BaireSpace TopologyByExample.DoubleArrow) := ⟨fact531, fact530, fact846, fact529, fact536, fact1439, fact566, fact544, fact546, fact549, fact548, fact557, fact553, fact556, fact563, fact847, fact569, fact562, fact572, fact568, fact567, fact541, fact1458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises887 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  Core.mk_realises 5437567 (dec_true fact531) (dec_true fact530) (dec_true fact846) (dec_true fact529) (dec_true fact536) (dec_true fact1439) (dec_true fact566) (dec_false fact544) (dec_false fact546) (dec_false fact549) (dec_false fact548) (dec_true fact557) (dec_true fact553) (dec_true fact556) (dec_true fact563) (dec_true fact847) (dec_false fact569) (dec_true fact562) (dec_false fact572) (dec_false fact568) (dec_true fact567) (dec_false fact541) (dec_true fact1458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow887 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, fact578, realises887⟩
-- 11111111111111111111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1116 : (TopologyByExample.TDSpace Bool) ∧ (T1Space Bool) ∧ (TopologyByExample.KCSpace Bool) ∧ (T2Space Bool) ∧ (TopologyByExample.DSpace Bool) ∧ (TopologyByExample.WellFilteredSpace Bool) ∧ (TopologyByExample.SoberSpace Bool) ∧ (AlexandrovDiscrete Bool) ∧ (TopologyByExample.ScottTopologySpace Bool) ∧ (TopologyByExample.BSpace Bool) ∧ (TopologyByExample.CSpace Bool) ∧ (TopologyByExample.CoreCompactSpace Bool) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (PrespectralSpace Bool) ∧ (TopologyByExample.CoherentSpace Bool) ∧ (TopologicalSpace.NoetherianSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (Finite Bool) ∧ (Countable Bool) ∧ (FirstCountableTopology Bool) ∧ (SecondCountableTopology Bool) ∧ (BaireSpace Bool) := ⟨Shared03.fact242, Shared03.fact243, Shared03.fact235, Shared03.fact234, fact1720, Shared03.fact244, Shared03.fact240, Shared03.fact217, Shared03.fact239, Shared03.fact218, Shared03.fact222, Shared03.fact229, Shared03.fact223, Shared03.fact228, Shared03.fact225, fact1721, Shared03.fact224, Shared03.fact245, Shared03.fact216, fact1722, Shared03.fact232, Shared03.fact231, Shared03.fact221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1116 : Core.studyRow (Bool) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared03.fact242) (dec_true Shared03.fact243) (dec_true Shared03.fact235) (dec_true Shared03.fact234) (dec_true fact1720) (dec_true Shared03.fact244) (dec_true Shared03.fact240) (dec_true Shared03.fact217) (dec_true Shared03.fact239) (dec_true Shared03.fact218) (dec_true Shared03.fact222) (dec_true Shared03.fact229) (dec_true Shared03.fact223) (dec_true Shared03.fact228) (dec_true Shared03.fact225) (dec_true fact1721) (dec_true Shared03.fact224) (dec_true Shared03.fact245) (dec_true Shared03.fact216) (dec_true fact1722) (dec_true Shared03.fact232) (dec_true Shared03.fact231) (dec_true Shared03.fact221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared03.fact241, realises1116⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
