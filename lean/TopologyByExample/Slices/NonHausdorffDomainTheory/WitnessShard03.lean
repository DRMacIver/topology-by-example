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
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp11 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp13 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp14 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp15 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp16 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp17 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp18 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp19 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp20 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp21 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp22 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp23 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp25 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp26 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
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
private noncomputable abbrev sp45 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp46 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp47 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp49 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp50 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp51 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp52 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp53 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp54 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp55 := TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp56 := TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp57 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp58 := (OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))
private noncomputable abbrev sp59 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp60 := (TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp61 := (ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp62 := (TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp65 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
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
private theorem fact5 : TopologyByExample.TDSpace (sp40) :=
  propLogic66 _ _ _ fact4 Shared00.fact464 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(T1Space (sp40)) :=
  propLogic67 _ _ _ Shared00.fact467 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic67 _ _ _ Shared00.fact452 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(T2Space (sp40)) :=
  propLogic67 _ _ _ Shared00.fact469 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic67 _ _ _ Shared00.fact444 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic67 _ _ _ Shared00.fact470 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic67 _ _ _ Shared00.fact462 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact13 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
private theorem fact14 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact15 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact16 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic63 _ _ _ fact12 fact15 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact17 : ¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space) :=
  propLogic27 _ _ _ fact3 fact16 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact18 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic68 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact20 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic68 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic11 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact22 : ¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact23 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic68 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic68 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact12 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact26 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic34 _ _ _ fact2 fact25 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact27 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic34 _ _ _ fact26 fact25 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact28 : TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact29 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic66 _ _ _ fact28 Shared00.fact441 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : CompactSpace (sp40) :=
  propLogic66 _ _ _ fact12 Shared00.fact433 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : LocallyCompactSpace (sp40) :=
  propLogic66 _ _ _ fact27 Shared00.fact453 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact33 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
private theorem fact35 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic109 _ _ _ _ fact33 fact2 fact34 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact36 : PrespectralSpace TopologyByExample.FortTwoToC.Space :=
  propLogic35 _ _ _ fact35 fact27 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact37 : PrespectralSpace (sp40) :=
  propLogic66 _ _ _ fact36 Shared00.fact436 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic67 _ _ _ Shared00.fact430 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic25 _ _ _ fact39 fact15 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic68 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic67 _ _ _ Shared00.fact471 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : ¬(Finite (sp40)) :=
  propLogic68 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact45 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact46 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic110 _ _ _ _ fact12 fact2 fact13 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
private theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic84 _ _ _ _ fact2 fact45 fact46 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact48 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact49 : ¬(Countable (sp40)) :=
  propLogic68 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic111 _ _ _ _ fact12 fact3 fact46 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact51 : ¬(FirstCountableTopology (sp40)) :=
  propLogic68 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(SecondCountableTopology (sp40)) :=
  propLogic68 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : ¬(BaireSpace (sp40)) :=
  propLogic67 _ _ _ Shared00.fact427 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact55 : T0Space (sp40) :=
  propLogic66 _ _ _ fact54 Shared00.fact466 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : TopologyByExample.TDSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact278 Shared03.fact227 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact57 : ¬(T1Space (sp47)) :=
  propLogic59 _ _ _ Shared03.fact204 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact58 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic59 _ _ _ Shared03.fact206 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact59 : ¬(T2Space (sp47)) :=
  propLogic59 _ _ _ Shared03.fact230 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact60 : TopologyByExample.DSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact269 Shared03.fact195 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact61 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact282 Shared03.fact231 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact62 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic59 _ _ _ Shared03.fact226 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact63 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic59 _ _ _ Shared03.fact161 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic59 _ _ _ Shared03.fact222 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact65 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic59 _ _ _ Shared03.fact165 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact66 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic59 _ _ _ Shared03.fact177 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact67 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic59 _ _ _ Shared03.fact192 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact68 : ¬(CompactSpace (sp47)) :=
  propLogic57 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact69 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic59 _ _ _ Shared03.fact207 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact70 : ¬(PrespectralSpace (sp47)) :=
  propLogic59 _ _ _ Shared03.fact184 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact262 Shared03.fact181 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact72 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic59 _ _ _ Shared03.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic59 _ _ _ Shared03.fact232 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact74 : ¬(Finite (sp47)) :=
  propLogic59 _ _ _ Shared03.fact197 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact75 : ¬(Countable (sp47)) :=
  propLogic57 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact76 : ¬(FirstCountableTopology (sp47)) :=
  propLogic59 _ _ _ Shared03.fact201 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact77 : ¬(SecondCountableTopology (sp47)) :=
  propLogic59 _ _ _ Shared03.fact224 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact78 : ¬(BaireSpace (sp47)) :=
  propLogic59 _ _ _ Shared03.fact176 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact79 : T0Space (sp47) :=
  propLogic64 _ _ _ Shared03.fact280 Shared03.fact229 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp56)))
private theorem fact80 : TopologyByExample.TDSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact278 Shared03.fact220 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact81 : T1Space (sp61) :=
  propLogic64 _ _ _ Shared03.fact281 Shared03.fact157 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact82 : TopologyByExample.KCSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact261 Shared03.fact179 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact83 : ¬(T2Space (sp61)) :=
  propLogic59 _ _ _ Shared00.fact278 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact84 : TopologyByExample.DSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact269 Shared03.fact194 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact85 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact282 Shared03.fact190 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact86 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic59 _ _ _ Shared03.fact225 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact87 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic59 _ _ _ Shared03.fact160 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact88 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic59 _ _ _ Shared03.fact221 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact89 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic59 _ _ _ Shared03.fact164 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact90 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic59 _ _ _ Shared03.fact163 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact91 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic59 _ _ _ Shared03.fact191 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact92 : ¬(CompactSpace (sp61)) :=
  propLogic59 _ _ _ Shared03.fact171 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact93 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic59 _ _ _ Shared03.fact162 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact94 : ¬(PrespectralSpace (sp61)) :=
  propLogic59 _ _ _ Shared03.fact183 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact95 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact262 Shared03.fact180 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact96 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic59 _ _ _ Shared03.fact213 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact97 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic59 _ _ _ Shared00.fact280 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact98 : ¬(Finite (sp61)) :=
  propLogic59 _ _ _ Shared03.fact196 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact99 : ¬(Countable (sp61)) :=
  propLogic57 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact100 : ¬(FirstCountableTopology (sp61)) :=
  propLogic59 _ _ _ Shared03.fact200 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact101 : ¬(SecondCountableTopology (sp61)) :=
  propLogic59 _ _ _ Shared03.fact223 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact102 : ¬(BaireSpace (sp61)) :=
  propLogic59 _ _ _ Shared03.fact175 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact103 : T0Space (sp61) :=
  propLogic64 _ _ _ Shared03.fact280 Shared03.fact228 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp65)))
private theorem fact104 : TopologyByExample.TDSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact229 Shared01.fact378 («conditional_rule.sum-t-d» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact105 : T1Space (sp62) :=
  propLogic64 _ _ _ Shared00.fact204 Shared01.fact368 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact106 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic59 _ _ _ Shared01.fact374 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact107 : ¬(T2Space (sp62)) :=
  propLogic59 _ _ _ Shared01.fact381 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact108 : TopologyByExample.DSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact225 Shared01.fact369 («conditional_rule.sum-d-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact109 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact232 Shared01.fact382 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact110 : TopologyByExample.SoberSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact222 Shared01.fact377 («conditional_rule.sum-sober» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact111 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic57 _ _ _ Shared00.fact207 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact112 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic57 _ _ _ Shared00.fact230 («conditional_rule.sum-scott» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact113 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic57 _ _ _ Shared00.fact210 («conditional_rule.sum-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact114 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic57 _ _ _ Shared00.fact219 («conditional_rule.sum-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact115 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic57 _ _ _ Shared00.fact223 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact116 : ¬(CompactSpace (sp62)) :=
  propLogic57 _ _ _ Shared00.fact221 («conditional_rule.sum-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact117 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic57 _ _ _ Shared00.fact218 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact118 : ¬(PrespectralSpace (sp62)) :=
  propLogic57 _ _ _ Shared00.fact209 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact119 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic64 _ _ _ Shared00.fact220 Shared01.fact358 («conditional_rule.sum-coherent» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact120 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic57 _ _ _ Shared00.fact228 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact121 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic57 _ _ _ Shared00.fact205 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact122 : ¬(Finite (sp62)) :=
  propLogic57 _ _ _ Shared00.fact226 («conditional_rule.sum-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact123 : ¬(Countable (sp62)) :=
  propLogic57 _ _ _ Shared00.fact224 («conditional_rule.sum-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact124 : ¬(FirstCountableTopology (sp62)) :=
  propLogic59 _ _ _ Shared01.fact373 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact125 : ¬(SecondCountableTopology (sp62)) :=
  propLogic59 _ _ _ Shared01.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact126 : ¬(BaireSpace (sp62)) :=
  propLogic57 _ _ _ Shared00.fact213 («conditional_rule.sum-baire» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact127 : T0Space (sp62) :=
  propLogic64 _ _ _ Shared00.fact231 Shared01.fact380 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact128 : TopologyByExample.TDSpace (sp48) :=
  propLogic37 _ _ fact80 («conditional_rule.open-extension-t-d» (X := (sp61)))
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
private theorem fact132 : ¬(T1Space (sp48)) :=
  have _h258 : Nonempty (sp61) := condition131
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact133 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h261 : Nonempty (sp61) := condition131
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact134 : ¬(T2Space (sp48)) :=
  have _h264 : Nonempty (sp61) := condition131
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact135 : TopologyByExample.DSpace (sp48) :=
  propLogic37 _ _ fact84 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact136 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic37 _ _ fact85 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact137 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic36 _ _ fact86 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact138 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic36 _ _ fact87 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact139 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic36 _ _ fact88 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact140 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic36 _ _ fact89 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact141 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic36 _ _ fact90 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact142 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic36 _ _ fact91 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact143 : CompactSpace (sp48) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact144 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic36 _ _ fact93 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact145 : ¬(PrespectralSpace (sp48)) :=
  propLogic36 _ _ fact94 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact146 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic37 _ _ fact95 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact147 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic36 _ _ fact96 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact148 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h293 : Nonempty (sp61) := condition131
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact149 : ¬(Finite (sp48)) :=
  propLogic36 _ _ fact98 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact150 : ¬(Countable (sp48)) :=
  propLogic36 _ _ fact99 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact151 : ¬(FirstCountableTopology (sp48)) :=
  propLogic36 _ _ fact100 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact152 : ¬(SecondCountableTopology (sp48)) :=
  propLogic36 _ _ fact101 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact153 : ¬(BaireSpace (sp48)) :=
  propLogic36 _ _ fact102 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact154 : T0Space (sp48) :=
  propLogic37 _ _ fact103 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact155 : T1Space (sp66) :=
  propLogic15 _ _ Shared00.fact204 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact156 : TopologyByExample.TDSpace (sp66) :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp66)))
private theorem fact157 : TopologyByExample.TDSpace (sp58) :=
  propLogic64 _ _ _ Shared01.fact378 fact156 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact158 : T1Space (sp58) :=
  propLogic64 _ _ _ Shared01.fact368 fact155 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact159 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic57 _ _ _ Shared01.fact374 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact160 : ¬(T2Space (sp66)) :=
  propLogic80 _ _ _ Shared00.fact217 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact161 : ¬(T2Space (sp58)) :=
  propLogic59 _ _ _ fact160 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact162 : TopologyByExample.DSpace (sp66) :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp66)))
private theorem fact163 : TopologyByExample.DSpace (sp58) :=
  propLogic64 _ _ _ Shared01.fact369 fact162 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact164 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic81 _ _ _ _ _ _ _ _ _ _ Shared00.fact203 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact165 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic64 _ _ _ Shared01.fact382 fact164 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact166 : TopologyByExample.SoberSpace (sp66) :=
  propLogic79 _ _ _ _ _ _ _ _ _ _ Shared00.fact203 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact167 : TopologyByExample.SoberSpace (sp58) :=
  propLogic64 _ _ _ Shared01.fact377 fact166 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact168 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact169 : TotallyDisconnectedSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact170 : ¬(LocallyConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic91 _ _ _ fact169 Shared00.fact206 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
private theorem fact171 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact172 : ¬(LocallyPathConnectedSpace (sp66)) :=
  propLogic12 _ _ fact171 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact173 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp66)))
private theorem fact174 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic59 _ _ _ fact173 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact175 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic11 _ _ _ fact156 fact173 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp66)))
private theorem fact176 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic59 _ _ _ fact175 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact177 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic112 _ _ _ _ _ _ _ _ _ _ Shared00.fact218 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact178 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp66)))
private theorem fact179 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp66)))
private theorem fact180 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic59 _ _ _ fact179 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact181 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic59 _ _ _ fact178 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact182 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic10 _ _ _ fact166 fact177 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp66)))
private theorem fact183 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic59 _ _ _ fact182 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact184 : CompactSpace (sp66) :=
  propLogic14 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact185 : CompactSpace (sp58) :=
  propLogic64 _ _ _ Shared01.fact359 fact184 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact186 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic59 _ _ _ fact177 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact187 : ¬(PrespectralSpace (sp66)) :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp66)))
private theorem fact188 : ¬(PrespectralSpace (sp58)) :=
  propLogic59 _ _ _ fact187 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact189 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic77 _ _ _ _ _ _ _ _ _ _ Shared00.fact203 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact190 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic64 _ _ _ Shared01.fact358 fact189 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact191 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic12 _ _ Shared00.fact228 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ErdosSpace)))
private theorem fact192 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic59 _ _ _ fact191 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic12 _ _ Shared00.fact205 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact194 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic59 _ _ _ fact193 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact195 : ¬(Finite (sp66)) :=
  propLogic13 _ _ Shared00.fact226 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact196 : ¬(Finite (sp58)) :=
  propLogic59 _ _ _ fact195 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact197 : ¬(Countable (sp66)) :=
  propLogic13 _ _ Shared00.fact224 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact198 : ¬(Countable (sp58)) :=
  propLogic59 _ _ _ fact197 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact199 : TopologyByExample.KCSpace (sp66) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ Shared00.fact203 Shared00.fact227 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact200 : TopologyByExample.UniqueSequentialLimitsSpace (sp66) :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp66)))
private theorem fact201 : ¬(FirstCountableTopology (sp66)) :=
  propLogic27 _ _ _ fact200 fact160 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp66)))
private theorem fact202 : ¬(FirstCountableTopology (sp58)) :=
  propLogic59 _ _ _ fact201 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact203 : ¬(SecondCountableTopology (sp66)) :=
  propLogic3 _ _ fact201 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp66)))
private theorem fact204 : ¬(SecondCountableTopology (sp58)) :=
  propLogic59 _ _ _ fact203 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact205 : ¬(BaireSpace (sp66)) :=
  propLogic113 _ _ _ _ _ _ _ _ _ _ Shared00.fact213 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact206 : ¬(BaireSpace (sp58)) :=
  propLogic59 _ _ _ fact205 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact207 : T0Space (sp66) :=
  propLogic15 _ _ Shared00.fact231 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact208 : T0Space (sp58) :=
  propLogic64 _ _ _ Shared01.fact380 fact207 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp66)))
private theorem fact209 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact653 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact210 : ¬(T1Space (sp25)) :=
  propLogic68 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact211 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic68 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact212 : ¬(T2Space (sp25)) :=
  propLogic68 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact213 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact644 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact214 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact657 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact215 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact652 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact216 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic67 _ _ _ Shared01.fact634 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact217 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact650 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact218 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact635 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact219 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact637 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact220 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic66 _ _ _ Shared00.fact153 Shared01.fact642 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact221 : CompactSpace (sp25) :=
  propLogic66 _ _ _ Shared00.fact144 Shared01.fact640 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact222 : LocallyCompactSpace (sp25) :=
  propLogic66 _ _ _ Shared00.fact169 Shared01.fact648 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact223 : PrespectralSpace (sp25) :=
  propLogic66 _ _ _ Shared00.fact148 Shared01.fact641 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact224 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic66 _ _ _ Shared00.fact141 Shared01.fact639 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact225 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic68 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact226 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic68 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact227 : ¬(Finite (sp25)) :=
  propLogic68 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact228 : ¬(Countable (sp25)) :=
  propLogic68 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact229 : ¬(FirstCountableTopology (sp25)) :=
  propLogic67 _ _ _ Shared01.fact646 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact230 : ¬(SecondCountableTopology (sp25)) :=
  propLogic68 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact231 : ¬(BaireSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact636 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact232 : T0Space (sp25) :=
  propLogic66 _ _ _ Shared00.fact187 Shared01.fact654 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact233 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic67 _ _ _ Shared01.fact531 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact234 : ¬(T1Space (sp38)) :=
  propLogic68 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact235 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic68 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact236 : ¬(T2Space (sp38)) :=
  propLogic68 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact237 : TopologyByExample.DSpace (sp38) :=
  propLogic66 _ _ _ Shared00.fact156 Shared01.fact522 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact238 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic67 _ _ _ Shared01.fact536 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact239 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic67 _ _ _ Shared01.fact530 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact240 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic67 _ _ _ Shared01.fact510 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact241 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic67 _ _ _ Shared01.fact527 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact242 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic67 _ _ _ Shared01.fact511 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact243 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic67 _ _ _ Shared01.fact513 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact244 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic66 _ _ _ Shared00.fact153 Shared01.fact518 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact245 : CompactSpace (sp38) :=
  propLogic66 _ _ _ Shared00.fact144 Shared01.fact516 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact246 : LocallyCompactSpace (sp38) :=
  propLogic66 _ _ _ Shared00.fact169 Shared01.fact526 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact247 : PrespectralSpace (sp38) :=
  propLogic66 _ _ _ Shared00.fact148 Shared01.fact517 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact248 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic66 _ _ _ Shared00.fact141 Shared01.fact515 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact249 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic68 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact250 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic68 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact251 : ¬(Finite (sp38)) :=
  propLogic68 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact252 : ¬(Countable (sp38)) :=
  propLogic68 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact253 : ¬(FirstCountableTopology (sp38)) :=
  propLogic67 _ _ _ Shared01.fact524 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact254 : ¬(SecondCountableTopology (sp38)) :=
  propLogic68 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact255 : ¬(BaireSpace (sp38)) :=
  propLogic67 _ _ _ Shared01.fact512 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact256 : T0Space (sp38) :=
  propLogic66 _ _ _ Shared00.fact187 Shared01.fact532 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact257 : TopologyByExample.TDSpace (sp42) :=
  propLogic64 _ _ _ Shared00.fact186 Shared03.fact605 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact258 : ¬(T1Space (sp42)) :=
  propLogic57 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact259 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact594 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact260 : ¬(T2Space (sp42)) :=
  propLogic59 _ _ _ Shared03.fact611 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact261 : TopologyByExample.DSpace (sp42) :=
  propLogic64 _ _ _ Shared00.fact156 Shared03.fact588 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact262 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact593 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact263 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact602 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact264 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic59 _ _ _ Shared03.fact315 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact265 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact599 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact266 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact320 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact267 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact319 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact268 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic64 _ _ _ Shared00.fact153 Shared03.fact333 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact269 : CompactSpace (sp42) :=
  propLogic64 _ _ _ Shared00.fact144 Shared03.fact328 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact270 : LocallyCompactSpace (sp42) :=
  propLogic64 _ _ _ Shared00.fact169 Shared03.fact332 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact271 : PrespectralSpace (sp42) :=
  propLogic64 _ _ _ Shared00.fact148 Shared03.fact330 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact272 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic64 _ _ _ Shared00.fact141 Shared02.fact279 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact273 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic57 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact274 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact615 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact275 : ¬(Finite (sp42)) :=
  propLogic59 _ _ _ Shared03.fact590 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact276 : ¬(Countable (sp42)) :=
  propLogic57 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact277 : ¬(FirstCountableTopology (sp42)) :=
  propLogic59 _ _ _ Shared03.fact314 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact278 : ¬(SecondCountableTopology (sp42)) :=
  propLogic59 _ _ _ Shared03.fact339 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact279 : ¬(BaireSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact322 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact280 : T0Space (sp42) :=
  propLogic64 _ _ _ Shared00.fact187 Shared03.fact343 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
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
  propLogic27 _ _ _ fact282 fact289 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact291 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic11 _ _ _ fact283 fact290 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact292 : ¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic11 _ _ _ fact283 fact290 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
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
  propLogic91 _ _ _ fact286 fact296 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact298 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic10 _ _ _ fact287 fact297 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact299 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic27 _ _ _ fact281 fact288 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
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
private theorem fact313 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic67 _ _ _ Shared02.fact674 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact314 : ¬(T1Space (sp26)) :=
  propLogic67 _ _ _ Shared02.fact677 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact315 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic67 _ _ _ Shared02.fact667 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact316 : ¬(T2Space (sp26)) :=
  propLogic68 _ _ _ Shared00.fact278 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact317 : TopologyByExample.DSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact194 Shared02.fact662 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact318 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact190 Shared02.fact680 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact319 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact225 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact320 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic68 _ _ _ Shared03.fact160 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact321 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact221 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact322 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact164 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact323 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact163 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact324 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact191 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact325 : ¬(CompactSpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact171 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact326 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact162 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact327 : ¬(PrespectralSpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact183 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact328 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic67 _ _ _ Shared02.fact656 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact329 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact213 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact330 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic68 _ _ _ Shared00.fact280 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact331 : ¬(Finite (sp26)) :=
  propLogic68 _ _ _ Shared03.fact196 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact332 : Countable (sp26) :=
  propLogic66 _ _ _ Shared03.fact167 Shared02.fact661 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact333 : ¬(FirstCountableTopology (sp26)) :=
  propLogic68 _ _ _ Shared03.fact200 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact334 : ¬(SecondCountableTopology (sp26)) :=
  propLogic68 _ _ _ Shared03.fact223 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact335 : ¬(BaireSpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact175 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact336 : T0Space (sp26) :=
  propLogic66 _ _ _ Shared03.fact228 Shared02.fact675 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact337 : TopologyByExample.TDSpace (sp54) :=
  propLogic65 _ _ _ Shared03.fact309 Shared03.fact220 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact338 : ¬(T1Space (sp54)) :=
  propLogic38 _ _ _ Shared03.fact310 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact339 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact300 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact340 : ¬(T2Space (sp54)) :=
  propLogic40 _ _ _ Shared00.fact278 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact341 : TopologyByExample.DSpace (sp54) :=
  propLogic65 _ _ _ Shared03.fact296 Shared03.fact194 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact342 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic65 _ _ _ Shared03.fact312 Shared03.fact190 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact343 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact225 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact344 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic40 _ _ _ Shared03.fact160 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact345 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact221 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact346 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact164 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact347 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact163 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact348 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact191 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact349 : ¬(CompactSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact171 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact350 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact162 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact351 : ¬(PrespectralSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact183 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact352 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact289 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact353 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact213 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact354 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic40 _ _ _ Shared00.fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact355 : ¬(Finite (sp54)) :=
  propLogic40 _ _ _ Shared03.fact196 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact356 : Countable (sp54) :=
  propLogic65 _ _ _ Shared03.fact295 Shared03.fact167 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact357 : ¬(FirstCountableTopology (sp54)) :=
  propLogic40 _ _ _ Shared03.fact200 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact358 : ¬(SecondCountableTopology (sp54)) :=
  propLogic40 _ _ _ Shared03.fact223 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact359 : ¬(BaireSpace (sp54)) :=
  propLogic40 _ _ _ Shared03.fact175 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact360 : T0Space (sp54) :=
  propLogic65 _ _ _ Shared03.fact308 Shared03.fact228 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp65)))
private theorem fact361 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic36 _ _ fact313 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition362 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h710 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h710
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition363 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h712 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h712
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition364 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h711 : Nonempty TopologyByExample.PosetTwoZeros := condition362
  let : Nonempty TopologyByExample.PosetTwoZeros := h711
  have h713 : Nonempty TopologyByExample.NatTopScottSpace := condition363
  let : Nonempty TopologyByExample.NatTopScottSpace := h713
  have h709 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h709
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition365 : Nonempty (sp26) := by
  have h714 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition364
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h714
  have h708 : Nonempty (sp26) := inferInstance
  exact h708
private theorem fact366 : ¬(T1Space (sp7)) :=
  have _h715 : Nonempty (sp26) := condition365
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact367 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h718 : Nonempty (sp26) := condition365
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact368 : ¬(T2Space (sp7)) :=
  have _h721 : Nonempty (sp26) := condition365
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact369 : TopologyByExample.DSpace (sp7) :=
  propLogic37 _ _ fact317 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact370 : TopologyByExample.WellFilteredSpace (sp7) :=
  propLogic37 _ _ fact318 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact371 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic36 _ _ fact319 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact372 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic36 _ _ fact320 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact373 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic36 _ _ fact321 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact374 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic36 _ _ fact322 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact375 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic36 _ _ fact323 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact376 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic36 _ _ fact324 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact377 : CompactSpace (sp7) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact378 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic36 _ _ fact326 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact379 : ¬(PrespectralSpace (sp7)) :=
  propLogic36 _ _ fact327 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact380 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic36 _ _ fact328 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact381 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic36 _ _ fact329 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact382 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h750 : Nonempty (sp26) := condition365
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact383 : ¬(Finite (sp7)) :=
  propLogic36 _ _ fact331 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact384 : Countable (sp7) :=
  propLogic37 _ _ fact332 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact385 : ¬(FirstCountableTopology (sp7)) :=
  propLogic36 _ _ fact333 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact386 : ¬(SecondCountableTopology (sp7)) :=
  propLogic36 _ _ fact334 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact387 : ¬(BaireSpace (sp7)) :=
  propLogic36 _ _ fact335 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact388 : T0Space (sp7) :=
  propLogic37 _ _ fact336 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact389 : TopologyByExample.TDSpace (sp35) :=
  propLogic37 _ _ fact337 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition390 : Nonempty (sp54) := by
  have h768 : Nonempty TopologyByExample.PosetTwoZeros := condition362
  let : Nonempty TopologyByExample.PosetTwoZeros := h768
  have h767 : Nonempty (sp54) := inferInstance
  exact h767
private theorem fact391 : ¬(T1Space (sp35)) :=
  have _h769 : Nonempty (sp54) := condition390
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact392 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h772 : Nonempty (sp54) := condition390
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact393 : ¬(T2Space (sp35)) :=
  have _h775 : Nonempty (sp54) := condition390
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact394 : TopologyByExample.DSpace (sp35) :=
  propLogic37 _ _ fact341 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact395 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic37 _ _ fact342 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact396 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic36 _ _ fact343 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact397 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic36 _ _ fact344 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact398 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic36 _ _ fact345 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact399 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic36 _ _ fact346 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact400 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic36 _ _ fact347 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact401 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic36 _ _ fact348 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact402 : CompactSpace (sp35) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact403 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic36 _ _ fact350 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact404 : ¬(PrespectralSpace (sp35)) :=
  propLogic36 _ _ fact351 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact405 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic36 _ _ fact352 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact406 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic36 _ _ fact353 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact407 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h804 : Nonempty (sp54) := condition390
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact408 : ¬(Finite (sp35)) :=
  propLogic36 _ _ fact355 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact409 : Countable (sp35) :=
  propLogic37 _ _ fact356 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact410 : ¬(FirstCountableTopology (sp35)) :=
  propLogic36 _ _ fact357 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact411 : ¬(SecondCountableTopology (sp35)) :=
  propLogic36 _ _ fact358 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact412 : ¬(BaireSpace (sp35)) :=
  propLogic36 _ _ fact359 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact413 : T0Space (sp35) :=
  propLogic37 _ _ fact360 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact414 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic38 _ _ _ Shared03.fact83 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact415 : ¬(T1Space (sp51)) :=
  propLogic38 _ _ _ Shared03.fact103 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact416 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic38 _ _ _ Shared03.fact101 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact417 : ¬(T2Space (sp51)) :=
  propLogic40 _ _ _ Shared00.fact278 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact418 : TopologyByExample.DSpace (sp51) :=
  propLogic65 _ _ _ Shared03.fact88 Shared03.fact194 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact419 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic65 _ _ _ Shared03.fact90 Shared03.fact190 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact420 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic40 _ _ _ Shared03.fact225 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact421 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic40 _ _ _ Shared03.fact160 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact422 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic40 _ _ _ Shared03.fact221 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact423 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic40 _ _ _ Shared03.fact164 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact424 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic40 _ _ _ Shared03.fact163 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact425 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic40 _ _ _ Shared03.fact191 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact426 : ¬(CompactSpace (sp51)) :=
  propLogic40 _ _ _ Shared03.fact171 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact427 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic40 _ _ _ Shared03.fact162 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact428 : ¬(PrespectralSpace (sp51)) :=
  propLogic40 _ _ _ Shared03.fact183 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact429 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic65 _ _ _ Shared03.fact93 Shared03.fact180 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact430 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic40 _ _ _ Shared03.fact213 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact431 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic40 _ _ _ Shared00.fact280 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact432 : ¬(Finite (sp51)) :=
  propLogic40 _ _ _ Shared03.fact196 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact433 : Countable (sp51) :=
  propLogic65 _ _ _ Shared03.fact97 Shared03.fact167 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact434 : ¬(FirstCountableTopology (sp51)) :=
  propLogic40 _ _ _ Shared03.fact200 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact435 : ¬(SecondCountableTopology (sp51)) :=
  propLogic40 _ _ _ Shared03.fact223 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact436 : ¬(BaireSpace (sp51)) :=
  propLogic40 _ _ _ Shared03.fact175 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact437 : T0Space (sp51) :=
  propLogic65 _ _ _ Shared03.fact82 Shared03.fact228 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact438 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic36 _ _ fact414 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition439 : Nonempty (sp51) := by
  have h870 : Nonempty TopologyByExample.NatTopScottSpace := condition363
  let : Nonempty TopologyByExample.NatTopScottSpace := h870
  have h869 : Nonempty (sp51) := inferInstance
  exact h869
private theorem fact440 : ¬(T1Space (sp32)) :=
  have _h871 : Nonempty (sp51) := condition439
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact441 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h874 : Nonempty (sp51) := condition439
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact442 : ¬(T2Space (sp32)) :=
  have _h877 : Nonempty (sp51) := condition439
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact443 : TopologyByExample.DSpace (sp32) :=
  propLogic37 _ _ fact418 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact444 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic37 _ _ fact419 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact445 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic36 _ _ fact420 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact446 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic36 _ _ fact421 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact447 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic36 _ _ fact422 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact448 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic36 _ _ fact423 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact449 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic36 _ _ fact424 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact450 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic36 _ _ fact425 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact451 : CompactSpace (sp32) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact452 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic36 _ _ fact427 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact453 : ¬(PrespectralSpace (sp32)) :=
  propLogic36 _ _ fact428 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact454 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic37 _ _ fact429 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact455 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic36 _ _ fact430 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact456 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h906 : Nonempty (sp51) := condition439
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact457 : ¬(Finite (sp32)) :=
  propLogic36 _ _ fact432 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact458 : Countable (sp32) :=
  propLogic37 _ _ fact433 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact459 : ¬(FirstCountableTopology (sp32)) :=
  propLogic36 _ _ fact434 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact460 : ¬(SecondCountableTopology (sp32)) :=
  propLogic36 _ _ fact435 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact461 : ¬(BaireSpace (sp32)) :=
  propLogic36 _ _ fact436 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact462 : T0Space (sp32) :=
  propLogic37 _ _ fact437 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact463 : TopologyByExample.TDSpace (sp31) :=
  propLogic64 _ _ _ Shared00.fact186 Shared02.fact748 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact464 : ¬(T1Space (sp31)) :=
  propLogic57 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact465 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic57 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact466 : ¬(T2Space (sp31)) :=
  propLogic57 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact467 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic59 _ _ _ Shared02.fact735 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact468 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic59 _ _ _ Shared02.fact755 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact469 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic59 _ _ _ Shared02.fact747 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact470 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic59 _ _ _ Shared02.fact714 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact471 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic59 _ _ _ Shared02.fact744 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact472 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic59 _ _ _ Shared02.fact715 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact473 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic59 _ _ _ Shared02.fact721 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact474 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic64 _ _ _ Shared00.fact153 Shared02.fact729 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact475 : CompactSpace (sp31) :=
  propLogic64 _ _ _ Shared00.fact144 Shared02.fact725 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact476 : LocallyCompactSpace (sp31) :=
  propLogic64 _ _ _ Shared00.fact169 Shared02.fact742 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact477 : ¬(PrespectralSpace (sp31)) :=
  propLogic59 _ _ _ Shared02.fact726 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact478 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic59 _ _ _ Shared02.fact723 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact479 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic57 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact480 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic57 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact481 : ¬(Finite (sp31)) :=
  propLogic57 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact482 : ¬(Countable (sp31)) :=
  propLogic57 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact483 : FirstCountableTopology (sp31) :=
  propLogic64 _ _ _ Shared00.fact163 Shared02.fact738 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact484 : ¬(SecondCountableTopology (sp31)) :=
  propLogic57 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact485 : ¬(BaireSpace (sp31)) :=
  propLogic59 _ _ _ Shared02.fact717 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact486 : T0Space (sp31) :=
  propLogic64 _ _ _ Shared00.fact187 Shared02.fact750 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact487 : TopologyByExample.TDSpace (sp22) :=
  propLogic66 _ _ _ Shared00.fact186 Shared00.fact464 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact488 : ¬(T1Space (sp22)) :=
  propLogic68 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact489 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic68 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact490 : ¬(T2Space (sp22)) :=
  propLogic68 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact491 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic67 _ _ _ Shared00.fact444 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact492 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic67 _ _ _ Shared00.fact470 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact493 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic67 _ _ _ Shared00.fact462 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact494 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic67 _ _ _ Shared00.fact422 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact495 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic67 _ _ _ Shared00.fact457 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact496 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic67 _ _ _ Shared00.fact425 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact497 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic67 _ _ _ Shared00.fact428 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact498 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic66 _ _ _ Shared00.fact153 Shared00.fact441 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact499 : CompactSpace (sp22) :=
  propLogic66 _ _ _ Shared00.fact144 Shared00.fact433 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact500 : LocallyCompactSpace (sp22) :=
  propLogic66 _ _ _ Shared00.fact169 Shared00.fact453 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact501 : PrespectralSpace (sp22) :=
  propLogic66 _ _ _ Shared00.fact148 Shared00.fact436 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact502 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic67 _ _ _ Shared00.fact430 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact503 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic68 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact504 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic68 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact505 : ¬(Finite (sp22)) :=
  propLogic68 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact506 : ¬(Countable (sp22)) :=
  propLogic68 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact507 : FirstCountableTopology (sp22) :=
  propLogic66 _ _ _ Shared00.fact163 Shared00.fact450 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact508 : ¬(SecondCountableTopology (sp22)) :=
  propLogic68 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact509 : ¬(BaireSpace (sp22)) :=
  propLogic67 _ _ _ Shared00.fact427 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact510 : T0Space (sp22) :=
  propLogic66 _ _ _ Shared00.fact187 Shared00.fact466 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact511 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic59 _ _ _ Shared03.fact439 («conditional_rule.sum-t-d» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact512 : ¬(T1Space (sp5)) :=
  propLogic59 _ _ _ Shared03.fact441 («conditional_rule.sum-t1» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact513 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic59 _ _ _ Shared03.fact434 («conditional_rule.sum-kc-space» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact514 : ¬(T2Space (sp5)) :=
  propLogic59 _ _ _ Shared03.fact443 («conditional_rule.sum-t2» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact515 : TopologyByExample.DSpace (sp45) :=
  propLogic35 _ _ _ Shared00.fact156 Shared03.fact368 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact516 : TopologyByExample.DSpace (sp5) :=
  propLogic64 _ _ _ fact515 Shared03.fact430 («conditional_rule.sum-d-space» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact517 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic59 _ _ _ Shared03.fact444 («conditional_rule.sum-well-filtered» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact518 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic59 _ _ _ Shared03.fact438 («conditional_rule.sum-sober» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact519 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic59 _ _ _ Shared03.fact419 («conditional_rule.sum-alexandrov» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact520 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic59 _ _ _ Shared03.fact436 («conditional_rule.sum-scott» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact521 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic59 _ _ _ Shared03.fact420 («conditional_rule.sum-b-space» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact522 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic59 _ _ _ Shared03.fact422 («conditional_rule.sum-c-space» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact523 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic35 _ _ _ Shared00.fact153 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact524 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic64 _ _ _ fact523 Shared03.fact428 («conditional_rule.sum-core-compact» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact525 : CompactSpace (sp45) :=
  propLogic35 _ _ _ Shared00.fact144 Shared03.fact363 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact526 : CompactSpace (sp5) :=
  propLogic64 _ _ _ fact525 Shared03.fact426 («conditional_rule.sum-compact» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact527 : LocallyCompactSpace (sp45) :=
  propLogic35 _ _ _ Shared00.fact169 Shared03.fact355 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact528 : LocallyCompactSpace (sp5) :=
  propLogic64 _ _ _ fact527 Shared03.fact435 («conditional_rule.sum-locally-compact» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact529 : PrespectralSpace (sp45) :=
  propLogic35 _ _ _ Shared00.fact148 Shared03.fact354 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact530 : PrespectralSpace (sp5) :=
  propLogic64 _ _ _ fact529 Shared03.fact427 («conditional_rule.sum-compact-open-basis» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition531 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1059 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1059
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition532 : Nonempty (sp63) := by
  have h1060 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition531
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1060
  have h1058 : Nonempty (sp63) := inferInstance
  exact h1058
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition533 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1062 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1062
private theorem fact534 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  have _h1061 : Nonempty (sp63) := condition532
  have _h1063 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic56 _ _ _ _ _ Shared03.fact361 («conditional_rule.product-coherent-transfers» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact535 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic57 _ _ _ fact534 («conditional_rule.sum-coherent» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h1068 : Nonempty (sp63) := condition532
  have _h1069 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared02.fact354 («conditional_rule.product-noetherian» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact537 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic57 _ _ _ fact536 («conditional_rule.sum-noetherian» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic59 _ _ _ Shared03.fact447 («conditional_rule.sum-zero-dimensional» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact539 : ¬(Finite (sp5)) :=
  propLogic59 _ _ _ Shared03.fact431 («conditional_rule.sum-finite» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact540 : ¬(Countable (sp45)) :=
  have _h1078 : Nonempty (sp63) := condition532
  have _h1079 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared02.fact336 («conditional_rule.product-countable» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact541 : ¬(Countable (sp5)) :=
  propLogic57 _ _ _ fact540 («conditional_rule.sum-countable» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact542 : FirstCountableTopology (sp45) :=
  propLogic35 _ _ _ Shared00.fact163 Shared03.fact371 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact543 : FirstCountableTopology (sp5) :=
  propLogic64 _ _ _ fact542 Shared03.fact432 («conditional_rule.sum-first-countable» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact544 : ¬(SecondCountableTopology (sp45)) :=
  have _h1088 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic12 _ _ Shared00.fact175 («conditional_rule.product-second-countable-first-factor» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact545 : ¬(SecondCountableTopology (sp5)) :=
  propLogic57 _ _ _ fact544 («conditional_rule.sum-second-countable» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact546 : ¬(BaireSpace (sp5)) :=
  propLogic59 _ _ _ Shared03.fact421 («conditional_rule.sum-baire» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact547 : T0Space (sp45) :=
  propLogic35 _ _ _ Shared00.fact187 Shared03.fact378 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact548 : T0Space (sp5) :=
  propLogic64 _ _ _ fact547 Shared03.fact440 («conditional_rule.sum-t0» (X := (sp45)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact549 : TopologyByExample.TDSpace (sp33) :=
  propLogic66 _ _ _ Shared00.fact186 Shared02.fact368 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact550 : ¬(T1Space (sp33)) :=
  propLogic68 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact551 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic68 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact552 : ¬(T2Space (sp33)) :=
  propLogic68 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact553 : TopologyByExample.DSpace (sp33) :=
  propLogic66 _ _ _ Shared00.fact156 Shared02.fact341 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact554 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic67 _ _ _ Shared02.fact376 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact555 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic67 _ _ _ Shared02.fact364 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact556 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic67 _ _ _ Shared02.fact318 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact557 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic67 _ _ _ Shared02.fact358 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact558 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic67 _ _ _ Shared02.fact322 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact559 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic67 _ _ _ Shared02.fact331 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact560 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic66 _ _ _ Shared00.fact153 Shared02.fact486 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact561 : CompactSpace (sp33) :=
  propLogic66 _ _ _ Shared00.fact144 Shared02.fact477 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact562 : LocallyCompactSpace (sp33) :=
  propLogic66 _ _ _ Shared00.fact169 Shared02.fact489 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact563 : PrespectralSpace (sp33) :=
  propLogic66 _ _ _ Shared00.fact148 Shared02.fact481 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact564 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic67 _ _ _ Shared02.fact334 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact565 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic68 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact566 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic68 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact567 : ¬(Finite (sp33)) :=
  propLogic68 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact568 : ¬(Countable (sp33)) :=
  propLogic68 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact569 : FirstCountableTopology (sp33) :=
  propLogic66 _ _ _ Shared00.fact163 Shared02.fact350 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact570 : ¬(SecondCountableTopology (sp33)) :=
  propLogic68 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact571 : ¬(BaireSpace (sp33)) :=
  propLogic67 _ _ _ Shared02.fact329 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact572 : T0Space (sp33) :=
  propLogic66 _ _ _ Shared00.fact187 Shared02.fact372 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact573 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic68 _ _ _ Shared03.fact938 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact574 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic59 _ _ _ fact573 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact575 : ¬(T1Space (sp2)) :=
  propLogic57 _ _ _ Shared03.fact492 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact576 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic57 _ _ _ Shared03.fact636 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact577 : ¬(T2Space (sp2)) :=
  propLogic57 _ _ _ Shared03.fact649 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact578 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic57 _ _ _ Shared03.fact475 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact579 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic57 _ _ _ Shared03.fact643 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact580 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic57 _ _ _ Shared03.fact644 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact581 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic68 _ _ _ Shared03.fact939 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact582 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic59 _ _ _ fact581 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact583 : TopologyByExample.CSpace (sp43) :=
  propLogic35 _ _ _ Shared00.fact140 Shared01.fact313 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact584 : TopologyByExample.DSpace (sp43) :=
  propLogic35 _ _ _ Shared00.fact156 Shared01.fact320 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact585 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic24 _ _ _ fact583 fact584 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp43)))
private theorem fact586 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact962 fact585 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact587 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic64 _ _ _ Shared03.fact899 fact586 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact588 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic68 _ _ _ Shared03.fact942 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact589 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic59 _ _ _ fact588 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact590 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic68 _ _ _ Shared03.fact941 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact591 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic59 _ _ _ fact590 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact592 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic35 _ _ _ Shared00.fact153 Shared01.fact318 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact593 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact953 fact592 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact594 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic64 _ _ _ Shared03.fact399 fact593 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact595 : CompactSpace (sp43) :=
  propLogic35 _ _ _ Shared00.fact144 Shared01.fact315 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact596 : CompactSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact979 fact595 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact597 : CompactSpace (sp2) :=
  propLogic64 _ _ _ Shared03.fact394 fact596 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact598 : LocallyCompactSpace (sp43) :=
  propLogic35 _ _ _ Shared00.fact169 Shared01.fact317 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact599 : LocallyCompactSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact952 fact598 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact600 : LocallyCompactSpace (sp2) :=
  propLogic64 _ _ _ Shared03.fact398 fact599 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact601 : PrespectralSpace (sp43) :=
  propLogic35 _ _ _ Shared00.fact148 Shared01.fact316 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact602 : PrespectralSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact950 fact601 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact603 : PrespectralSpace (sp2) :=
  propLogic64 _ _ _ Shared03.fact396 fact602 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition604 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1211 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1211
private theorem fact605 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have _h1210 : Nonempty (sp63) := condition532
  have _h1212 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic56 _ _ _ _ _ Shared01.fact314 («conditional_rule.product-coherent-transfers» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact606 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic67 _ _ _ fact605 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact607 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic59 _ _ _ fact606 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact608 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h1219 : Nonempty (sp63) := condition532
  have _h1220 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic57 _ _ _ Shared00.fact157 («conditional_rule.product-noetherian» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact609 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic67 _ _ _ fact608 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact610 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic59 _ _ _ fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact611 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic57 _ _ _ Shared03.fact653 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact612 : ¬(Finite (sp2)) :=
  propLogic57 _ _ _ Shared03.fact635 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact613 : ¬(Countable (sp43)) :=
  have _h1231 : Nonempty (sp63) := condition532
  have _h1232 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic57 _ _ _ Shared00.fact155 («conditional_rule.product-countable» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact614 : ¬(Countable (sp13)) :=
  propLogic67 _ _ _ fact613 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact615 : ¬(Countable (sp2)) :=
  propLogic59 _ _ _ fact614 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact616 : FirstCountableTopology (sp43) :=
  propLogic35 _ _ _ Shared00.fact163 Shared01.fact322 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact617 : FirstCountableTopology (sp13) :=
  propLogic66 _ _ _ Shared03.fact957 fact616 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact618 : FirstCountableTopology (sp2) :=
  propLogic64 _ _ _ Shared03.fact404 fact617 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact619 : ¬(SecondCountableTopology (sp43)) :=
  have _h1245 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic12 _ _ Shared00.fact175 («conditional_rule.product-second-countable-first-factor» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact620 : ¬(SecondCountableTopology (sp13)) :=
  propLogic67 _ _ _ fact619 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact621 : ¬(SecondCountableTopology (sp2)) :=
  propLogic59 _ _ _ fact620 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact622 : ¬(BaireSpace (sp2)) :=
  propLogic57 _ _ _ Shared03.fact385 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact623 : T0Space (sp43) :=
  propLogic35 _ _ _ Shared00.fact187 Shared01.fact327 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact624 : T0Space (sp13) :=
  propLogic66 _ _ _ Shared03.fact937 fact623 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact625 : T0Space (sp2) :=
  propLogic64 _ _ _ Shared03.fact411 fact624 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact626 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic67 _ _ _ Shared02.fact824 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact627 : ¬(T1Space (sp4)) :=
  propLogic68 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact628 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic68 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact629 : ¬(T2Space (sp4)) :=
  propLogic68 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact630 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic67 _ _ _ Shared02.fact816 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact631 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic67 _ _ _ Shared02.fact828 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact632 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic67 _ _ _ Shared02.fact823 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact633 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic67 _ _ _ Shared02.fact805 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact634 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic66 _ _ _ Shared00.fact173 Shared02.fact821 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact635 : TopologyByExample.BSpace (sp4) :=
  propLogic66 _ _ _ Shared00.fact130 Shared02.fact807 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact636 : TopologyByExample.CSpace (sp4) :=
  propLogic66 _ _ _ Shared00.fact140 Shared02.fact810 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact637 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic66 _ _ _ Shared00.fact153 Shared02.fact814 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact638 : CompactSpace (sp4) :=
  propLogic66 _ _ _ Shared00.fact144 Shared02.fact812 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact639 : LocallyCompactSpace (sp4) :=
  propLogic66 _ _ _ Shared00.fact169 Shared02.fact819 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact640 : PrespectralSpace (sp4) :=
  propLogic66 _ _ _ Shared00.fact148 Shared02.fact813 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact641 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic67 _ _ _ Shared02.fact811 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact642 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic68 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact643 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic68 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact644 : ¬(Finite (sp4)) :=
  propLogic68 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact645 : ¬(Countable (sp4)) :=
  propLogic68 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact646 : FirstCountableTopology (sp4) :=
  propLogic66 _ _ _ Shared00.fact163 Shared02.fact817 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact647 : ¬(SecondCountableTopology (sp4)) :=
  propLogic68 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact648 : ¬(BaireSpace (sp4)) :=
  propLogic67 _ _ _ Shared02.fact808 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact649 : T0Space (sp4) :=
  propLogic66 _ _ _ Shared00.fact187 Shared02.fact825 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact650 : TopologyByExample.TDSpace (sp43) :=
  propLogic35 _ _ _ Shared00.fact186 Shared01.fact328 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact651 : TopologyByExample.TDSpace (sp18) :=
  propLogic64 _ _ _ Shared03.fact412 fact650 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact652 : ¬(T1Space (sp18)) :=
  propLogic57 _ _ _ Shared03.fact492 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact653 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic57 _ _ _ Shared03.fact636 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact654 : ¬(T2Space (sp18)) :=
  propLogic57 _ _ _ Shared03.fact649 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact655 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic57 _ _ _ Shared03.fact475 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact656 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic57 _ _ _ Shared03.fact643 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact657 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic57 _ _ _ Shared03.fact644 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact658 : AlexandrovDiscrete (sp63) :=
  propLogic20 _ _ _ Shared01.fact197 Shared02.fact106 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact659 : AlexandrovDiscrete (sp43) :=
  propLogic35 _ _ _ fact658 Shared01.fact311 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact660 : AlexandrovDiscrete (sp18) :=
  propLogic64 _ _ _ Shared03.fact381 fact659 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact661 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic64 _ _ _ Shared03.fact899 fact585 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact662 : TopologyByExample.BSpace (sp43) :=
  propLogic35 _ _ _ Shared00.fact130 Shared01.fact312 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact663 : TopologyByExample.BSpace (sp18) :=
  propLogic64 _ _ _ Shared03.fact383 fact662 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact664 : TopologyByExample.CSpace (sp18) :=
  propLogic64 _ _ _ Shared03.fact389 fact583 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact665 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic64 _ _ _ Shared03.fact399 fact592 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact666 : CompactSpace (sp18) :=
  propLogic64 _ _ _ Shared03.fact394 fact595 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact667 : LocallyCompactSpace (sp18) :=
  propLogic64 _ _ _ Shared03.fact398 fact598 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact668 : PrespectralSpace (sp18) :=
  propLogic64 _ _ _ Shared03.fact396 fact601 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact669 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic59 _ _ _ fact605 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact670 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic59 _ _ _ fact608 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact671 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic57 _ _ _ Shared03.fact653 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact672 : ¬(Finite (sp18)) :=
  propLogic57 _ _ _ Shared03.fact635 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact673 : ¬(Countable (sp18)) :=
  propLogic59 _ _ _ fact613 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact674 : FirstCountableTopology (sp18) :=
  propLogic64 _ _ _ Shared03.fact404 fact616 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact675 : ¬(SecondCountableTopology (sp18)) :=
  propLogic59 _ _ _ fact619 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact676 : ¬(BaireSpace (sp18)) :=
  propLogic57 _ _ _ Shared03.fact385 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact677 : T0Space (sp18) :=
  propLogic64 _ _ _ Shared03.fact411 fact623 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact678 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic59 _ _ _ Shared02.fact921 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact679 : ¬(T1Space (sp20)) :=
  propLogic57 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact680 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic57 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact681 : ¬(T2Space (sp20)) :=
  propLogic57 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact682 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic59 _ _ _ Shared02.fact916 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact683 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic59 _ _ _ Shared02.fact923 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact684 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic59 _ _ _ Shared02.fact920 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact685 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic59 _ _ _ Shared02.fact906 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact686 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic64 _ _ _ Shared00.fact173 Shared02.fact919 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact687 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic59 _ _ _ Shared02.fact907 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact688 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic59 _ _ _ Shared02.fact909 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact689 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic64 _ _ _ Shared00.fact153 Shared02.fact915 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact690 : ¬(CompactSpace (sp20)) :=
  propLogic59 _ _ _ Shared02.fact913 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact691 : LocallyCompactSpace (sp20) :=
  propLogic64 _ _ _ Shared00.fact169 Shared02.fact918 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact692 : ¬(PrespectralSpace (sp20)) :=
  propLogic59 _ _ _ Shared02.fact914 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact693 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic64 _ _ _ Shared00.fact141 Shared02.fact911 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact694 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic57 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact695 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic57 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact696 : ¬(Finite (sp20)) :=
  propLogic57 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact697 : ¬(Countable (sp20)) :=
  propLogic57 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact698 : FirstCountableTopology (sp20) :=
  propLogic64 _ _ _ Shared00.fact163 Shared02.fact917 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact699 : ¬(SecondCountableTopology (sp20)) :=
  propLogic57 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact700 : ¬(BaireSpace (sp20)) :=
  propLogic59 _ _ _ Shared02.fact908 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact701 : T0Space (sp20) :=
  propLogic64 _ _ _ Shared00.fact187 Shared02.fact922 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact702 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic40 _ _ _ Shared03.fact560 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact703 : ¬(T1Space (sp50)) :=
  propLogic38 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact704 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic38 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact705 : ¬(T2Space (sp50)) :=
  propLogic38 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact706 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic40 _ _ _ Shared03.fact548 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact707 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic40 _ _ _ Shared03.fact557 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact708 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic40 _ _ _ Shared03.fact558 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact709 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic40 _ _ _ Shared02.fact873 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact710 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic65 _ _ _ Shared00.fact173 Shared02.fact896 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact711 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic40 _ _ _ Shared02.fact876 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact712 : TopologyByExample.CSpace (sp50) :=
  propLogic65 _ _ _ Shared00.fact140 Shared03.fact544 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact713 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic65 _ _ _ Shared00.fact153 Shared03.fact546 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact714 : ¬(CompactSpace (sp50)) :=
  propLogic40 _ _ _ Shared02.fact912 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact715 : LocallyCompactSpace (sp50) :=
  propLogic65 _ _ _ Shared00.fact169 Shared03.fact545 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact716 : ¬(PrespectralSpace (sp50)) :=
  propLogic40 _ _ _ Shared02.fact875 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact717 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic65 _ _ _ Shared00.fact141 Shared02.fact910 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact718 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic38 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact719 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic38 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact720 : ¬(Finite (sp50)) :=
  propLogic38 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact721 : ¬(Countable (sp50)) :=
  propLogic38 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact722 : FirstCountableTopology (sp50) :=
  propLogic65 _ _ _ Shared00.fact163 Shared03.fact551 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact723 : ¬(SecondCountableTopology (sp50)) :=
  propLogic38 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact724 : ¬(BaireSpace (sp50)) :=
  propLogic40 _ _ _ Shared03.fact540 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact725 : T0Space (sp50) :=
  propLogic65 _ _ _ Shared00.fact187 Shared03.fact556 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact726 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic36 _ _ fact678 («conditional_rule.open-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition727 : Nonempty (sp20) := by
  have h1461 : Nonempty (sp63) := condition532
  let : Nonempty (sp63) := h1461
  have h1460 : Nonempty (sp20) := inferInstance
  exact h1460
private theorem fact728 : ¬(T1Space (sp3)) :=
  have _h1462 : Nonempty (sp20) := condition727
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp20)))
private theorem fact729 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1465 : Nonempty (sp20) := condition727
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp20)))
private theorem fact730 : ¬(T2Space (sp3)) :=
  have _h1468 : Nonempty (sp20) := condition727
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp20)))
private theorem fact731 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic36 _ _ fact682 («conditional_rule.open-extension-d-space» (X := (sp20)))
private theorem fact732 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic36 _ _ fact683 («conditional_rule.open-extension-well-filtered» (X := (sp20)))
private theorem fact733 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic36 _ _ fact684 («conditional_rule.open-extension-sober» (X := (sp20)))
private theorem fact734 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic36 _ _ fact685 («conditional_rule.open-extension-alexandrov» (X := (sp20)))
private theorem fact735 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic37 _ _ fact686 («conditional_rule.open-extension-scott» (X := (sp20)))
private theorem fact736 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic36 _ _ fact687 («conditional_rule.open-extension-b-space» (X := (sp20)))
private theorem fact737 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic36 _ _ fact688 («conditional_rule.open-extension-c-space» (X := (sp20)))
private theorem fact738 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic37 _ _ fact689 («conditional_rule.open-extension-core-compact» (X := (sp20)))
private theorem fact739 : CompactSpace (sp3) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp20)))
private theorem fact740 : LocallyCompactSpace (sp3) :=
  propLogic37 _ _ fact691 («conditional_rule.open-extension-locally-compact» (X := (sp20)))
private theorem fact741 : ¬(PrespectralSpace (sp3)) :=
  propLogic36 _ _ fact692 («conditional_rule.open-extension-compact-open-basis» (X := (sp20)))
private theorem fact742 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic37 _ _ fact693 («conditional_rule.open-extension-coherent» (X := (sp20)))
private theorem fact743 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic36 _ _ fact694 («conditional_rule.open-extension-noetherian» (X := (sp20)))
private theorem fact744 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1497 : Nonempty (sp20) := condition727
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact745 : ¬(Finite (sp3)) :=
  propLogic36 _ _ fact696 («conditional_rule.open-extension-finite» (X := (sp20)))
private theorem fact746 : ¬(Countable (sp3)) :=
  propLogic36 _ _ fact697 («conditional_rule.open-extension-countable» (X := (sp20)))
private theorem fact747 : FirstCountableTopology (sp3) :=
  propLogic37 _ _ fact698 («conditional_rule.open-extension-first-countable» (X := (sp20)))
private theorem fact748 : ¬(SecondCountableTopology (sp3)) :=
  propLogic36 _ _ fact699 («conditional_rule.open-extension-second-countable» (X := (sp20)))
private theorem fact749 : ¬(BaireSpace (sp3)) :=
  propLogic36 _ _ fact700 («conditional_rule.open-extension-baire» (X := (sp20)))
private theorem fact750 : T0Space (sp3) :=
  propLogic37 _ _ fact701 («conditional_rule.open-extension-t0» (X := (sp20)))
private theorem fact751 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic36 _ _ fact702 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition752 : Nonempty (sp50) := by
  have h1515 : Nonempty (sp63) := condition532
  let : Nonempty (sp63) := h1515
  have h1514 : Nonempty (sp50) := inferInstance
  exact h1514
private theorem fact753 : ¬(T1Space (sp29)) :=
  have _h1516 : Nonempty (sp50) := condition752
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact754 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1519 : Nonempty (sp50) := condition752
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact755 : ¬(T2Space (sp29)) :=
  have _h1522 : Nonempty (sp50) := condition752
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact756 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic36 _ _ fact706 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact757 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic36 _ _ fact707 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact758 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic36 _ _ fact708 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact759 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic36 _ _ fact709 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact760 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic37 _ _ fact710 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact761 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic36 _ _ fact711 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact762 : TopologyByExample.CSpace (sp29) :=
  propLogic37 _ _ fact712 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact763 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic37 _ _ fact713 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact764 : CompactSpace (sp29) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact765 : LocallyCompactSpace (sp29) :=
  propLogic37 _ _ fact715 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact766 : ¬(PrespectralSpace (sp29)) :=
  propLogic36 _ _ fact716 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact767 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic37 _ _ fact717 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact768 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic36 _ _ fact718 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact769 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1551 : Nonempty (sp50) := condition752
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact770 : ¬(Finite (sp29)) :=
  propLogic36 _ _ fact720 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact771 : ¬(Countable (sp29)) :=
  propLogic36 _ _ fact721 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact772 : FirstCountableTopology (sp29) :=
  propLogic37 _ _ fact722 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact773 : ¬(SecondCountableTopology (sp29)) :=
  propLogic36 _ _ fact723 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact774 : ¬(BaireSpace (sp29)) :=
  propLogic36 _ _ fact724 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact775 : T0Space (sp29) :=
  propLogic37 _ _ fact725 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact776 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact439 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact777 : ¬(T1Space (sp37)) :=
  propLogic68 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact778 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic68 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact779 : ¬(T2Space (sp37)) :=
  propLogic68 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact780 : TopologyByExample.DSpace (sp37) :=
  propLogic66 _ _ _ Shared00.fact156 Shared03.fact430 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact781 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact444 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact438 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact783 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic67 _ _ _ Shared03.fact419 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact436 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact785 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact420 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact786 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact422 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact787 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic66 _ _ _ Shared00.fact153 Shared03.fact428 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact788 : CompactSpace (sp37) :=
  propLogic66 _ _ _ Shared00.fact144 Shared03.fact426 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact789 : LocallyCompactSpace (sp37) :=
  propLogic66 _ _ _ Shared00.fact169 Shared03.fact435 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact790 : PrespectralSpace (sp37) :=
  propLogic66 _ _ _ Shared00.fact148 Shared03.fact427 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact791 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic66 _ _ _ Shared00.fact141 Shared03.fact424 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact792 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic68 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact793 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic68 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact794 : ¬(Finite (sp37)) :=
  propLogic68 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact795 : ¬(Countable (sp37)) :=
  propLogic68 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact796 : FirstCountableTopology (sp37) :=
  propLogic66 _ _ _ Shared00.fact163 Shared03.fact432 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact797 : ¬(SecondCountableTopology (sp37)) :=
  propLogic68 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact798 : ¬(BaireSpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact421 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact799 : T0Space (sp37) :=
  propLogic66 _ _ _ Shared00.fact187 Shared03.fact440 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact800 : TopologyByExample.TDSpace (sp57) :=
  propLogic64 _ _ _ Shared00.fact186 Shared03.fact145 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact801 : ¬(T1Space (sp57)) :=
  propLogic57 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact802 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact433 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact803 : ¬(T2Space (sp57)) :=
  propLogic59 _ _ _ Shared03.fact442 («conditional_rule.sum-t2» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact804 : TopologyByExample.DSpace (sp57) :=
  propLogic64 _ _ _ Shared00.fact156 Shared03.fact113 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact805 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact114 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact806 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact115 («conditional_rule.sum-sober» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact807 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic59 _ _ _ Shared03.fact110 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact808 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact146 («conditional_rule.sum-scott» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact809 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact117 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact810 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact116 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact811 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic64 _ _ _ Shared00.fact153 Shared03.fact132 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact812 : CompactSpace (sp57) :=
  propLogic64 _ _ _ Shared00.fact144 Shared03.fact425 («conditional_rule.sum-compact» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact813 : LocallyCompactSpace (sp57) :=
  propLogic64 _ _ _ Shared00.fact169 Shared03.fact131 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact814 : PrespectralSpace (sp57) :=
  propLogic64 _ _ _ Shared00.fact148 Shared03.fact129 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact815 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic64 _ _ _ Shared00.fact141 Shared03.fact127 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact816 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic57 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact817 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact446 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact818 : ¬(Finite (sp57)) :=
  propLogic59 _ _ _ Shared03.fact138 («conditional_rule.sum-finite» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact819 : ¬(Countable (sp57)) :=
  propLogic57 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact820 : FirstCountableTopology (sp57) :=
  propLogic64 _ _ _ Shared00.fact163 Shared03.fact141 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact821 : ¬(SecondCountableTopology (sp57)) :=
  propLogic57 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact822 : ¬(BaireSpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact123 («conditional_rule.sum-baire» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact823 : T0Space (sp57) :=
  propLogic64 _ _ _ Shared00.fact187 Shared03.fact151 («conditional_rule.sum-t0» (X := (sp63)) (Y := (CofiniteTopology ℕ)))
private theorem fact824 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic67 _ _ _ Shared02.fact861 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact825 : ¬(T1Space (sp21)) :=
  propLogic68 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact826 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic68 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact827 : ¬(T2Space (sp21)) :=
  propLogic68 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact828 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic67 _ _ _ Shared02.fact852 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact829 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic67 _ _ _ Shared02.fact863 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact830 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic67 _ _ _ Shared02.fact860 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact831 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic67 _ _ _ Shared02.fact835 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact832 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic66 _ _ _ Shared00.fact173 Shared02.fact858 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact833 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic67 _ _ _ Shared02.fact838 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact834 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic67 _ _ _ Shared02.fact840 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact835 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic66 _ _ _ Shared00.fact153 Shared02.fact851 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact836 : CompactSpace (sp21) :=
  propLogic66 _ _ _ Shared00.fact144 Shared02.fact846 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact837 : LocallyCompactSpace (sp21) :=
  propLogic66 _ _ _ Shared00.fact169 Shared02.fact856 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact838 : PrespectralSpace (sp21) :=
  propLogic66 _ _ _ Shared00.fact148 Shared02.fact848 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact839 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic66 _ _ _ Shared00.fact141 Shared02.fact844 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact840 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic68 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact841 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic68 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact842 : ¬(Finite (sp21)) :=
  propLogic68 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact843 : ¬(Countable (sp21)) :=
  propLogic68 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact844 : FirstCountableTopology (sp21) :=
  propLogic66 _ _ _ Shared00.fact163 Shared02.fact855 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact845 : ¬(SecondCountableTopology (sp21)) :=
  propLogic68 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact846 : ¬(BaireSpace (sp21)) :=
  propLogic67 _ _ _ Shared02.fact839 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact847 : T0Space (sp21) :=
  propLogic66 _ _ _ Shared00.fact187 Shared02.fact862 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact848 : TopologyByExample.TDSpace (sp15) :=
  propLogic66 _ _ _ Shared00.fact186 Shared03.fact413 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact849 : ¬(T1Space (sp15)) :=
  propLogic68 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact850 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic68 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact851 : ¬(T2Space (sp15)) :=
  propLogic68 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact852 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic67 _ _ _ Shared03.fact402 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact853 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic67 _ _ _ Shared03.fact417 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact854 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic67 _ _ _ Shared03.fact410 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact855 : AlexandrovDiscrete (sp15) :=
  propLogic66 _ _ _ fact658 Shared03.fact382 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact856 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic67 _ _ _ Shared03.fact408 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact857 : TopologyByExample.BSpace (sp15) :=
  propLogic66 _ _ _ Shared00.fact130 Shared03.fact384 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact858 : TopologyByExample.CSpace (sp15) :=
  propLogic66 _ _ _ Shared00.fact140 Shared03.fact390 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact859 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic66 _ _ _ Shared00.fact153 Shared03.fact400 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact860 : CompactSpace (sp15) :=
  propLogic66 _ _ _ Shared00.fact144 Shared03.fact395 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact861 : LocallyCompactSpace (sp15) :=
  propLogic66 _ _ _ Shared00.fact169 Shared03.fact407 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact862 : PrespectralSpace (sp15) :=
  propLogic66 _ _ _ Shared00.fact148 Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact863 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic66 _ _ _ Shared00.fact141 Shared03.fact393 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact864 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic68 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact865 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic68 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact866 : ¬(Finite (sp15)) :=
  propLogic68 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact867 : ¬(Countable (sp15)) :=
  propLogic68 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact868 : FirstCountableTopology (sp15) :=
  propLogic66 _ _ _ Shared00.fact163 Shared03.fact405 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact869 : ¬(SecondCountableTopology (sp15)) :=
  propLogic68 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact870 : ¬(BaireSpace (sp15)) :=
  propLogic67 _ _ _ Shared03.fact388 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact871 : T0Space (sp15) :=
  propLogic66 _ _ _ Shared00.fact187 Shared03.fact414 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact872 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic67 _ _ _ Shared00.fact1071 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact873 : ¬(T1Space (sp23)) :=
  propLogic68 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact874 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic68 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact875 : ¬(T2Space (sp23)) :=
  propLogic68 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact876 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic67 _ _ _ Shared00.fact1062 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact877 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic67 _ _ _ Shared00.fact1075 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact878 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic67 _ _ _ Shared00.fact1070 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact879 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic67 _ _ _ Shared00.fact1049 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact880 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic66 _ _ _ Shared00.fact173 Shared00.fact1068 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact881 : TopologyByExample.BSpace (sp23) :=
  propLogic66 _ _ _ Shared00.fact130 Shared00.fact1051 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact882 : TopologyByExample.CSpace (sp23) :=
  propLogic66 _ _ _ Shared00.fact140 Shared00.fact1054 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact883 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic66 _ _ _ Shared00.fact153 Shared00.fact1060 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact884 : CompactSpace (sp23) :=
  propLogic66 _ _ _ Shared00.fact144 Shared00.fact1058 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact885 : LocallyCompactSpace (sp23) :=
  propLogic66 _ _ _ Shared00.fact169 Shared00.fact1065 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact886 : PrespectralSpace (sp23) :=
  propLogic66 _ _ _ Shared00.fact148 Shared00.fact1059 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact887 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic66 _ _ _ Shared00.fact141 Shared00.fact1056 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact888 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic68 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact889 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic68 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact890 : ¬(Finite (sp23)) :=
  propLogic68 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact891 : ¬(Countable (sp23)) :=
  propLogic68 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact892 : FirstCountableTopology (sp23) :=
  propLogic66 _ _ _ Shared00.fact163 Shared00.fact1063 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact893 : ¬(SecondCountableTopology (sp23)) :=
  propLogic68 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact894 : ¬(BaireSpace (sp23)) :=
  propLogic67 _ _ _ Shared00.fact1052 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact895 : T0Space (sp23) :=
  propLogic66 _ _ _ Shared00.fact187 Shared00.fact1072 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact896 : TopologyByExample.TDSpace (sp52) :=
  propLogic64 _ _ _ Shared00.fact186 Shared03.fact412 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact897 : ¬(T1Space (sp52)) :=
  propLogic57 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact898 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic57 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact899 : ¬(T2Space (sp52)) :=
  propLogic57 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact900 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic59 _ _ _ Shared03.fact475 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact901 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic59 _ _ _ Shared03.fact643 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact902 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic59 _ _ _ Shared03.fact644 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact903 : AlexandrovDiscrete (sp52) :=
  propLogic64 _ _ _ fact658 Shared03.fact381 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact904 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic64 _ _ _ Shared00.fact173 Shared03.fact899 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact905 : TopologyByExample.BSpace (sp52) :=
  propLogic64 _ _ _ Shared00.fact130 Shared03.fact383 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact906 : TopologyByExample.CSpace (sp52) :=
  propLogic64 _ _ _ Shared00.fact140 Shared03.fact389 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact907 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic64 _ _ _ Shared00.fact153 Shared03.fact399 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact908 : CompactSpace (sp52) :=
  propLogic64 _ _ _ Shared00.fact144 Shared03.fact394 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact909 : LocallyCompactSpace (sp52) :=
  propLogic64 _ _ _ Shared00.fact169 Shared03.fact398 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact910 : PrespectralSpace (sp52) :=
  propLogic64 _ _ _ Shared00.fact148 Shared03.fact396 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact911 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic64 _ _ _ Shared00.fact141 Shared02.fact841 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact912 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic57 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact913 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic57 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact914 : ¬(Finite (sp52)) :=
  propLogic57 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact915 : ¬(Countable (sp52)) :=
  propLogic57 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact916 : FirstCountableTopology (sp52) :=
  propLogic64 _ _ _ Shared00.fact163 Shared03.fact404 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact917 : ¬(SecondCountableTopology (sp52)) :=
  propLogic57 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact918 : ¬(BaireSpace (sp52)) :=
  propLogic59 _ _ _ Shared03.fact385 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact919 : T0Space (sp52) :=
  propLogic64 _ _ _ Shared00.fact187 Shared03.fact411 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact920 : TopologyByExample.TDSpace (sp60) :=
  propLogic34 _ _ _ Shared00.fact229 Shared01.fact328 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition921 : Nonempty TopologyByExample.ErdosSpace := by
  have h1856 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1856
private theorem fact922 : ¬(T1Space (sp60)) :=
  have _h1857 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1858 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic40 _ _ _ Shared01.fact329 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact923 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1861 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1862 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic82 _ _ _ Shared01.fact323 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact924 : ¬(T2Space (sp60)) :=
  have _h1865 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1866 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic40 _ _ _ Shared01.fact330 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact925 : TopologyByExample.DSpace (sp60) :=
  propLogic34 _ _ _ Shared00.fact225 Shared01.fact320 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact926 : TopologyByExample.SoberSpace (sp60) :=
  propLogic34 _ _ _ Shared00.fact222 Shared01.fact326 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact927 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic2 _ _ fact926 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp60)))
private theorem fact928 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h1875 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1876 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic38 _ _ _ Shared00.fact207 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact929 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h1879 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1880 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic42 _ _ _ _ _ Shared00.fact230 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact930 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h1883 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1884 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic38 _ _ _ Shared00.fact210 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact931 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h1887 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1888 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic38 _ _ _ Shared00.fact219 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact932 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  have _h1891 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1892 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic38 _ _ _ Shared00.fact223 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact933 : ¬(CompactSpace (sp60)) :=
  have _h1895 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1896 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic38 _ _ _ Shared00.fact221 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact934 : ¬(LocallyCompactSpace (sp60)) :=
  have _h1899 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1900 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic41 _ _ _ Shared00.fact218 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact935 : ¬(PrespectralSpace (sp60)) :=
  have _h1903 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1904 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic38 _ _ _ Shared00.fact209 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact936 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h1907 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1908 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic47 _ _ _ _ _ Shared01.fact314 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact937 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h1911 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1912 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic38 _ _ _ Shared00.fact228 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact938 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1915 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1916 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic38 _ _ _ Shared00.fact205 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact939 : ¬(Finite (sp60)) :=
  have _h1919 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1920 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic38 _ _ _ Shared00.fact226 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact940 : ¬(Countable (sp60)) :=
  have _h1923 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1924 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic38 _ _ _ Shared00.fact224 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact941 : FirstCountableTopology (sp60) :=
  propLogic34 _ _ _ Shared00.fact227 Shared01.fact322 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact942 : SecondCountableTopology (sp60) :=
  propLogic34 _ _ _ Shared00.fact214 Shared01.fact325 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact943 : ¬(BaireSpace (sp60)) :=
  have _h1931 : Nonempty TopologyByExample.ErdosSpace := condition921
  have _h1932 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic39 _ _ _ _ _ _ _ Shared00.fact213 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact944 : T0Space (sp60) :=
  propLogic34 _ _ _ Shared00.fact231 Shared01.fact327 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact945 : TopologyByExample.TDSpace (sp64) :=
  propLogic37 _ _ Shared00.fact229 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ErdosSpace)))
private theorem fact946 : ¬(T1Space (sp64)) :=
  have _h1939 : Nonempty TopologyByExample.ErdosSpace := condition921
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact947 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1942 : Nonempty TopologyByExample.ErdosSpace := condition921
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact948 : ¬(T2Space (sp64)) :=
  have _h1945 : Nonempty TopologyByExample.ErdosSpace := condition921
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact949 : TopologyByExample.DSpace (sp64) :=
  propLogic37 _ _ Shared00.fact225 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact950 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic37 _ _ Shared00.fact232 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ErdosSpace)))
private theorem fact951 : TopologyByExample.SoberSpace (sp64) :=
  propLogic37 _ _ Shared00.fact222 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ErdosSpace)))
private theorem fact952 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic36 _ _ Shared00.fact207 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ErdosSpace)))
private theorem fact953 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic36 _ _ Shared00.fact230 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ErdosSpace)))
private theorem fact954 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic36 _ _ Shared00.fact210 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact955 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic36 _ _ Shared00.fact219 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact956 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic36 _ _ Shared00.fact223 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact957 : CompactSpace (sp64) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact958 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic36 _ _ Shared00.fact218 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact959 : ¬(PrespectralSpace (sp64)) :=
  propLogic36 _ _ Shared00.fact209 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
private theorem fact960 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic37 _ _ Shared00.fact220 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ErdosSpace)))
private theorem fact961 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic36 _ _ Shared00.fact228 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ErdosSpace)))
private theorem fact962 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h1974 : Nonempty TopologyByExample.ErdosSpace := condition921
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact963 : ¬(Finite (sp64)) :=
  propLogic36 _ _ Shared00.fact226 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact964 : ¬(Countable (sp64)) :=
  propLogic36 _ _ Shared00.fact224 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact965 : FirstCountableTopology (sp64) :=
  propLogic37 _ _ Shared00.fact227 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact966 : SecondCountableTopology (sp64) :=
  propLogic37 _ _ Shared00.fact214 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact967 : ¬(BaireSpace (sp64)) :=
  propLogic36 _ _ Shared00.fact213 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ErdosSpace)))
private theorem fact968 : T0Space (sp64) :=
  propLogic37 _ _ Shared00.fact231 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact969 : TopologyByExample.TDSpace (sp30) :=
  propLogic66 _ _ _ fact4 Shared01.fact454 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact970 : ¬(T1Space (sp30)) :=
  propLogic67 _ _ _ Shared01.fact457 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact971 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic67 _ _ _ Shared01.fact442 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact972 : ¬(T2Space (sp30)) :=
  propLogic67 _ _ _ Shared01.fact458 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact973 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic67 _ _ _ Shared01.fact438 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact974 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic67 _ _ _ Shared01.fact459 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact975 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic67 _ _ _ Shared01.fact452 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact976 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic68 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact977 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic68 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact978 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic68 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact979 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic68 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact980 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic66 _ _ _ fact28 Shared01.fact435 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact981 : CompactSpace (sp30) :=
  propLogic66 _ _ _ fact12 Shared01.fact428 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact982 : LocallyCompactSpace (sp30) :=
  propLogic66 _ _ _ fact27 Shared01.fact443 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact983 : PrespectralSpace (sp30) :=
  propLogic66 _ _ _ fact36 Shared01.fact431 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact984 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic67 _ _ _ Shared01.fact426 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact985 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic68 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact986 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic67 _ _ _ Shared01.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact987 : ¬(Finite (sp30)) :=
  propLogic68 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact988 : ¬(Countable (sp30)) :=
  propLogic68 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact989 : ¬(FirstCountableTopology (sp30)) :=
  propLogic68 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact990 : ¬(SecondCountableTopology (sp30)) :=
  propLogic68 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact991 : BaireSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact992 : BaireSpace (sp30) :=
  propLogic66 _ _ _ fact991 Shared01.fact424 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact993 : T0Space (sp30) :=
  propLogic66 _ _ _ fact54 Shared01.fact455 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact994 : TopologyByExample.TDSpace (sp59) :=
  propLogic35 _ _ _ fact4 Shared02.fact367 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact995 : T1Space (sp59) :=
  propLogic35 _ _ _ fact3 Shared03.fact345 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition996 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h2043 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h2043
private theorem fact997 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h2044 : Nonempty TopologyByExample.FortTwoToC.Space := condition996
  have _h2045 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic58 _ _ _ Shared03.fact553 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact998 : ¬(T2Space (sp59)) :=
  have _h2048 : Nonempty TopologyByExample.FortTwoToC.Space := condition996
  have _h2049 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared03.fact565 («conditional_rule.product-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact999 : TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1000 : TopologyByExample.DSpace (sp59) :=
  propLogic35 _ _ _ fact999 Shared03.fact368 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1001 : TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1002 : TopologyByExample.SoberSpace (sp59) :=
  propLogic35 _ _ _ fact1001 Shared03.fact356 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1003 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic2 _ _ fact1002 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp59)))
private theorem fact1004 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h2062 : Nonempty TopologyByExample.FortTwoToC.Space := condition996
  have _h2063 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared03.fact348 («conditional_rule.product-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1005 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h2066 : Nonempty TopologyByExample.FortTwoToC.Space := condition996
  have _h2067 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic86 _ _ _ _ _ Shared03.fact374 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1006 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h2070 : Nonempty TopologyByExample.FortTwoToC.Space := condition996
  have _h2071 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared03.fact352 («conditional_rule.product-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1007 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h2074 : Nonempty TopologyByExample.FortTwoToC.Space := condition996
  have _h2075 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared03.fact351 («conditional_rule.product-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1008 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic35 _ _ _ fact28 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1009 : CompactSpace (sp59) :=
  propLogic35 _ _ _ fact12 Shared03.fact363 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1010 : LocallyCompactSpace (sp59) :=
  propLogic35 _ _ _ fact27 Shared03.fact355 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1011 : PrespectralSpace (sp59) :=
  propLogic35 _ _ _ fact36 Shared03.fact354 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1012 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h2086 : Nonempty TopologyByExample.FortTwoToC.Space := condition996
  have _h2087 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic56 _ _ _ _ _ Shared03.fact361 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1013 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h2090 : Nonempty TopologyByExample.FortTwoToC.Space := condition996
  have _h2091 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared02.fact354 («conditional_rule.product-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1014 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h2094 : Nonempty TopologyByExample.FortTwoToC.Space := condition996
  have _h2095 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared03.fact346 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1015 : ¬(Finite (sp59)) :=
  have _h2098 : Nonempty TopologyByExample.FortTwoToC.Space := condition996
  have _h2099 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared02.fact343 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1016 : ¬(Countable (sp59)) :=
  have _h2102 : Nonempty TopologyByExample.FortTwoToC.Space := condition996
  have _h2103 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared02.fact336 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1017 : ¬(FirstCountableTopology (sp59)) :=
  have _h2106 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic12 _ _ fact50 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1018 : ¬(SecondCountableTopology (sp59)) :=
  have _h2109 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic12 _ _ fact14 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1019 : BaireSpace (sp59) :=
  have _h2112 : Nonempty TopologyByExample.FortTwoToC.Space := condition996
  have _h2113 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic55 _ _ _ _ _ _ _ fact991 Shared03.fact355 Shared03.fact357 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1020 : T0Space (sp59) :=
  propLogic35 _ _ _ fact54 Shared03.fact378 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1021 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic67 _ _ _ Shared01.fact496 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1022 : ¬(T1Space (sp16)) :=
  propLogic68 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1023 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic68 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1024 : ¬(T2Space (sp16)) :=
  propLogic68 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1025 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic67 _ _ _ Shared01.fact484 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1026 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic67 _ _ _ Shared01.fact502 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1027 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic67 _ _ _ Shared01.fact494 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1028 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic67 _ _ _ Shared01.fact464 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1029 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic67 _ _ _ Shared01.fact492 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1030 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic67 _ _ _ Shared01.fact467 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1031 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic67 _ _ _ Shared01.fact474 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1032 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic66 _ _ _ Shared00.fact153 Shared01.fact481 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1033 : CompactSpace (sp16) :=
  propLogic66 _ _ _ Shared00.fact144 Shared01.fact478 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1034 : LocallyCompactSpace (sp16) :=
  propLogic66 _ _ _ Shared00.fact169 Shared01.fact491 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1035 : PrespectralSpace (sp16) :=
  propLogic66 _ _ _ Shared00.fact148 Shared01.fact479 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1036 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic66 _ _ _ Shared00.fact141 Shared01.fact476 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1037 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic68 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1038 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic68 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1039 : ¬(Finite (sp16)) :=
  propLogic68 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1040 : ¬(Countable (sp16)) :=
  propLogic68 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1041 : ¬(FirstCountableTopology (sp16)) :=
  propLogic67 _ _ _ Shared01.fact488 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1042 : ¬(SecondCountableTopology (sp16)) :=
  propLogic68 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1043 : BaireSpace (sp16) :=
  propLogic66 _ _ _ Shared00.fact137 Shared01.fact473 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1044 : T0Space (sp16) :=
  propLogic66 _ _ _ Shared00.fact187 Shared01.fact498 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1045 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic40 _ _ _ Shared03.fact737 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1046 : ¬(T1Space (sp53)) :=
  propLogic38 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1047 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic38 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1048 : ¬(T2Space (sp53)) :=
  propLogic38 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1049 : TopologyByExample.DSpace (sp53) :=
  propLogic65 _ _ _ Shared00.fact156 Shared03.fact732 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1050 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic65 _ _ _ Shared00.fact194 Shared03.fact731 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1051 : TopologyByExample.SoberSpace (sp53) :=
  propLogic65 _ _ _ Shared00.fact180 Shared03.fact730 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1052 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic40 _ _ _ Shared03.fact718 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1053 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic40 _ _ _ Shared03.fact735 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1054 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic40 _ _ _ Shared03.fact720 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1055 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic40 _ _ _ Shared03.fact719 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1056 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic65 _ _ _ Shared00.fact153 Shared03.fact727 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1057 : CompactSpace (sp53) :=
  propLogic65 _ _ _ Shared00.fact144 Shared03.fact724 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1058 : LocallyCompactSpace (sp53) :=
  propLogic65 _ _ _ Shared00.fact169 Shared03.fact726 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1059 : PrespectralSpace (sp53) :=
  propLogic65 _ _ _ Shared00.fact148 Shared03.fact725 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1060 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic65 _ _ _ Shared00.fact141 Shared03.fact723 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1061 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic38 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1062 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic38 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1063 : ¬(Finite (sp53)) :=
  propLogic38 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1064 : ¬(Countable (sp53)) :=
  propLogic38 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1065 : ¬(FirstCountableTopology (sp53)) :=
  propLogic40 _ _ _ Shared03.fact717 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1066 : ¬(SecondCountableTopology (sp53)) :=
  propLogic38 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1067 : BaireSpace (sp53) :=
  propLogic65 _ _ _ Shared00.fact137 Shared03.fact721 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1068 : T0Space (sp53) :=
  propLogic65 _ _ _ Shared00.fact187 Shared03.fact729 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1069 : TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1070 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1071 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic36 _ _ fact313 («conditional_rule.closed-extension-t-d» (X := (sp26)))
private theorem fact1072 : ¬(T1Space (sp6)) :=
  have _h2220 : Nonempty (sp26) := condition365
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp26)))
private theorem fact1073 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2223 : Nonempty (sp26) := condition365
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp26)))
private theorem fact1074 : ¬(T2Space (sp6)) :=
  have _h2226 : Nonempty (sp26) := condition365
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp26)))
private theorem fact1075 : TopologyByExample.DSpace (sp6) :=
  propLogic37 _ _ fact317 («conditional_rule.closed-extension-d-space» (X := (sp26)))
private theorem fact1076 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic37 _ _ fact318 («conditional_rule.closed-extension-well-filtered» (X := (sp26)))
private theorem fact1077 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic36 _ _ fact319 («conditional_rule.closed-extension-sober» (X := (sp26)))
private theorem fact1078 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic71 _ _ fact320 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp26)))
private theorem fact1079 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic97 _ _ _ fact321 («conditional_rule.closed-extension-scott» (X := (sp26)))
private theorem fact1080 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic36 _ _ fact322 («conditional_rule.closed-extension-b-space» (X := (sp26)))
private theorem fact1081 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic36 _ _ fact323 («conditional_rule.closed-extension-c-space» (X := (sp26)))
private theorem fact1082 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic36 _ _ fact324 («conditional_rule.closed-extension-core-compact» (X := (sp26)))
private theorem fact1083 : ¬(CompactSpace (sp6)) :=
  propLogic36 _ _ fact325 («conditional_rule.closed-extension-compact» (X := (sp26)))
private theorem fact1084 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic36 _ _ fact326 («conditional_rule.closed-extension-locally-compact» (X := (sp26)))
private theorem fact1085 : ¬(PrespectralSpace (sp6)) :=
  propLogic36 _ _ fact327 («conditional_rule.closed-extension-compact-open-basis» (X := (sp26)))
private theorem fact1086 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic36 _ _ fact328 («conditional_rule.closed-extension-coherent» (X := (sp26)))
private theorem fact1087 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic36 _ _ fact329 («conditional_rule.closed-extension-noetherian» (X := (sp26)))
private theorem fact1088 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2255 : Nonempty (sp26) := condition365
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact1089 : ¬(Finite (sp6)) :=
  propLogic36 _ _ fact331 («conditional_rule.closed-extension-finite» (X := (sp26)))
private theorem fact1090 : Countable (sp6) :=
  propLogic37 _ _ fact332 («conditional_rule.closed-extension-countable» (X := (sp26)))
private theorem fact1091 : ¬(FirstCountableTopology (sp6)) :=
  propLogic36 _ _ fact333 («conditional_rule.closed-extension-first-countable» (X := (sp26)))
private theorem fact1092 : ¬(SecondCountableTopology (sp6)) :=
  propLogic36 _ _ fact334 («conditional_rule.closed-extension-second-countable» (X := (sp26)))
private theorem fact1093 : BaireSpace (sp6) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp26)))
private theorem fact1094 : T0Space (sp6) :=
  propLogic37 _ _ fact336 («conditional_rule.closed-extension-t0» (X := (sp26)))
private theorem fact1095 : TopologyByExample.TDSpace (sp34) :=
  propLogic37 _ _ fact337 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1096 : ¬(T1Space (sp34)) :=
  have _h2272 : Nonempty (sp54) := condition390
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1097 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h2275 : Nonempty (sp54) := condition390
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1098 : ¬(T2Space (sp34)) :=
  have _h2278 : Nonempty (sp54) := condition390
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1099 : TopologyByExample.DSpace (sp34) :=
  propLogic37 _ _ fact341 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1100 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic37 _ _ fact342 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1101 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic36 _ _ fact343 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1102 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic71 _ _ fact344 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1103 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic97 _ _ _ fact345 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1104 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic36 _ _ fact346 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1105 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic36 _ _ fact347 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1106 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic36 _ _ fact348 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1107 : ¬(CompactSpace (sp34)) :=
  propLogic36 _ _ fact349 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1108 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic36 _ _ fact350 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1109 : ¬(PrespectralSpace (sp34)) :=
  propLogic36 _ _ fact351 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1110 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic36 _ _ fact352 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1111 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic36 _ _ fact353 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1112 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h2307 : Nonempty (sp54) := condition390
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1113 : ¬(Finite (sp34)) :=
  propLogic36 _ _ fact355 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1114 : Countable (sp34) :=
  propLogic37 _ _ fact356 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1115 : ¬(FirstCountableTopology (sp34)) :=
  propLogic36 _ _ fact357 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1116 : ¬(SecondCountableTopology (sp34)) :=
  propLogic36 _ _ fact358 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1117 : BaireSpace (sp34) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1118 : T0Space (sp34) :=
  propLogic37 _ _ fact360 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1119 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic13 _ _ fact361 («conditional_rule.closed-extension-t-d» (X := (sp7)))
private theorem fact1120 : ¬(T1Space (sp1)) :=
  propLogic3 _ _ fact1119 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1121 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic13 _ _ fact380 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact1122 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic3 _ _ fact1121 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1123 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp7)))
private theorem fact1124 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h2334 : Nonempty (sp26) := condition365
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp26)))
private theorem fact1125 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic12 _ _ fact1124 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp7)))
private theorem fact1126 : ¬(T2Space (sp1)) :=
  propLogic25 _ _ _ fact1123 fact1125 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1127 : TopologyByExample.DSpace (sp1) :=
  propLogic15 _ _ fact369 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact1128 : TopologyByExample.WellFilteredSpace (sp1) :=
  propLogic15 _ _ fact370 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact1129 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic13 _ _ fact371 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact1130 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic12 _ _ fact372 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact1131 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic98 _ _ _ fact373 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact1132 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic13 _ _ fact374 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact1133 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic13 _ _ fact375 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact1134 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic13 _ _ fact376 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact1135 : CompactSpace (sp1) :=
  propLogic15 _ _ fact377 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact1136 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic13 _ _ fact378 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact1137 : ¬(PrespectralSpace (sp1)) :=
  propLogic13 _ _ fact379 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact1138 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic13 _ _ fact381 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact1139 : LocallyPathConnectedSpace (sp1) :=
  propLogic14 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp7)))
private theorem fact1140 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ fact1139 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1141 : CountablyCompactSpace (sp7) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (sp26)))
private theorem fact1142 : CountablyCompactSpace (sp1) :=
  propLogic15 _ _ fact1141 («conditional_rule.closed-extension-countably-compact» (X := (sp7)))
private theorem fact1143 : ¬(FirstCountableTopology (sp1)) :=
  propLogic13 _ _ fact385 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact1144 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic23 _ _ _ fact1142 fact1143 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact1145 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic23 _ _ _ fact1140 fact1144 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1146 : ¬(Finite (sp1)) :=
  propLogic13 _ _ fact383 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact1147 : Countable (sp1) :=
  propLogic15 _ _ fact384 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact1148 : ¬(SecondCountableTopology (sp1)) :=
  propLogic13 _ _ fact386 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact1149 : BaireSpace (sp1) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact1150 : T0Space (sp1) :=
  propLogic15 _ _ fact388 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact1151 : TopologyByExample.TDSpace (sp10) :=
  propLogic15 _ _ fact389 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1152 : Countable (sp10) :=
  propLogic15 _ _ fact409 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1153 : TopologyByExample.UltraconnectedSpace (sp35) :=
  propLogic14 _ («conditional_rule.open-extension-ultraconnected» (X := (sp54)))
private theorem fact1154 : TopologyByExample.UltraconnectedSpace (sp10) :=
  propLogic15 _ _ fact1153 («conditional_rule.closed-extension-ultraconnected» (X := (sp35)))
private theorem fact1155 : NormalSpace (sp10) :=
  propLogic1 _ _ fact1154 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp10)))
private theorem fact1156 : CountablyCompactSpace (sp35) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (sp54)))
private theorem fact1157 : CountablyCompactSpace (sp10) :=
  propLogic15 _ _ fact1156 («conditional_rule.closed-extension-countably-compact» (X := (sp35)))
private theorem fact1158 : ¬(FirstCountableTopology (sp10)) :=
  propLogic13 _ _ fact410 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1159 : ¬(PerfectlyNormalSpace (sp10)) :=
  propLogic23 _ _ _ fact1157 fact1158 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp10)))
private theorem fact1160 : ¬(T1Space (sp10)) :=
  propLogic4 _ _ _ _ fact1152 fact1155 fact1159 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp10)))
private theorem fact1161 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic13 _ _ fact405 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1162 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic3 _ _ fact1161 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp10)))
private theorem fact1163 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1164 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have _h2415 : Nonempty (sp54) := condition390
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp54)))
private theorem fact1165 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  propLogic12 _ _ fact1164 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1166 : ¬(T2Space (sp10)) :=
  propLogic25 _ _ _ fact1163 fact1165 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact1167 : TopologyByExample.DSpace (sp10) :=
  propLogic15 _ _ fact394 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1168 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic15 _ _ fact395 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1169 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic13 _ _ fact396 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1170 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic12 _ _ fact397 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1171 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic98 _ _ _ fact398 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1172 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic13 _ _ fact399 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1173 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic13 _ _ fact400 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1174 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic13 _ _ fact401 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1175 : CompactSpace (sp10) :=
  propLogic15 _ _ fact402 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1176 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic13 _ _ fact403 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1177 : ¬(PrespectralSpace (sp10)) :=
  propLogic13 _ _ fact404 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1178 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic13 _ _ fact406 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1179 : LocallyPathConnectedSpace (sp10) :=
  propLogic14 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp35)))
private theorem fact1180 : LocallyConnectedSpace (sp10) :=
  propLogic1 _ _ fact1179 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp10)))
private theorem fact1181 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic23 _ _ _ fact1180 fact1159 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp10)))
private theorem fact1182 : ¬(Finite (sp10)) :=
  propLogic13 _ _ fact408 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1183 : ¬(SecondCountableTopology (sp10)) :=
  propLogic13 _ _ fact411 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1184 : BaireSpace (sp10) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1185 : T0Space (sp10) :=
  propLogic15 _ _ fact413 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1186 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic36 _ _ fact414 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact1187 : ¬(T1Space (sp28)) :=
  have _h2460 : Nonempty (sp51) := condition439
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1188 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2463 : Nonempty (sp51) := condition439
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1189 : ¬(T2Space (sp28)) :=
  have _h2466 : Nonempty (sp51) := condition439
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1190 : TopologyByExample.DSpace (sp28) :=
  propLogic37 _ _ fact418 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1191 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic37 _ _ fact419 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1192 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic36 _ _ fact420 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1193 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic71 _ _ fact421 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1194 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic97 _ _ _ fact422 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1195 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic36 _ _ fact423 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1196 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic36 _ _ fact424 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1197 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic36 _ _ fact425 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1198 : ¬(CompactSpace (sp28)) :=
  propLogic36 _ _ fact426 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1199 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic36 _ _ fact427 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1200 : ¬(PrespectralSpace (sp28)) :=
  propLogic36 _ _ fact428 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1201 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic37 _ _ fact429 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1202 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic36 _ _ fact430 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1203 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2495 : Nonempty (sp51) := condition439
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1204 : ¬(Finite (sp28)) :=
  propLogic36 _ _ fact432 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1205 : Countable (sp28) :=
  propLogic37 _ _ fact433 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1206 : ¬(FirstCountableTopology (sp28)) :=
  propLogic36 _ _ fact434 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1207 : ¬(SecondCountableTopology (sp28)) :=
  propLogic36 _ _ fact435 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1208 : BaireSpace (sp28) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1209 : T0Space (sp28) :=
  propLogic37 _ _ fact437 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1210 : TopologyByExample.TDSpace (sp55) :=
  propLogic15 _ _ Shared03.fact220 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1211 : TopologyByExample.PathPreconnectedSpace (sp55) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp65)))
private theorem fact1212 : PreconnectedSpace (sp55) :=
  propLogic1 _ _ fact1211 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp55)))
private theorem fact1213 : TopologyByExample.HasIsolatedPoint (sp55) :=
  propLogic14 _ («conditional_rule.closed-extension-isolated-point» (X := (sp65)))
private theorem fact1214 : ¬(Finite (sp55)) :=
  propLogic13 _ _ Shared03.fact196 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1215 : ¬(Subsingleton (sp55)) :=
  propLogic3 _ _ fact1214 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp55)))
private theorem fact1216 : ¬(T1Space (sp55)) :=
  propLogic4 _ _ _ _ fact1212 fact1213 fact1215 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp55)))
private theorem fact1217 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp55)) :=
  propLogic3 _ _ fact1216 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp55)))
private theorem fact1218 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic0 _ _ fact1217 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp55)))
private theorem fact1219 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic13 _ _ Shared03.fact225 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1220 : ¬(T2Space (sp55)) :=
  propLogic3 _ _ fact1219 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp55)))
private theorem fact1221 : TopologyByExample.DSpace (sp55) :=
  propLogic15 _ _ Shared03.fact194 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1222 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic15 _ _ Shared03.fact190 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1223 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic12 _ _ Shared03.fact160 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1224 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic98 _ _ _ Shared03.fact221 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1225 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic13 _ _ Shared03.fact164 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1226 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic13 _ _ Shared03.fact163 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1227 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic13 _ _ Shared03.fact191 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1228 : ¬(CompactSpace (sp55)) :=
  propLogic13 _ _ Shared03.fact171 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1229 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic13 _ _ Shared03.fact162 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1230 : ¬(PrespectralSpace (sp55)) :=
  propLogic13 _ _ Shared03.fact183 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1231 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic15 _ _ Shared03.fact180 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1232 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic13 _ _ Shared03.fact213 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1233 : ¬(SecondCountableTopology (sp55)) :=
  propLogic13 _ _ Shared03.fact223 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1234 : ¬(IndiscreteTopology (sp55)) :=
  propLogic0 _ _ fact1233 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp55)))
private theorem fact1235 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic23 _ _ _ fact1212 fact1234 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp55)))
private theorem fact1236 : Countable (sp55) :=
  propLogic15 _ _ Shared03.fact167 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1237 : ¬(FirstCountableTopology (sp55)) :=
  propLogic13 _ _ Shared03.fact200 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1238 : BaireSpace (sp55) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1239 : T0Space (sp55) :=
  propLogic15 _ _ Shared03.fact228 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1240 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic13 _ _ fact438 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact1241 : ¬(T1Space (sp8)) :=
  propLogic3 _ _ fact1240 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp8)))
private theorem fact1242 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp8)) :=
  propLogic3 _ _ fact1241 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp8)))
private theorem fact1243 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic0 _ _ fact1242 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp8)))
private theorem fact1244 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp32)))
private theorem fact1245 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp32)) :=
  have _h2582 : Nonempty (sp51) := condition439
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp51)))
private theorem fact1246 : ¬(TopologyByExample.ArcConnectedSpace (sp8)) :=
  propLogic12 _ _ fact1245 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp32)))
private theorem fact1247 : ¬(T2Space (sp8)) :=
  propLogic25 _ _ _ fact1244 fact1246 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp8)))
private theorem fact1248 : TopologyByExample.DSpace (sp8) :=
  propLogic15 _ _ fact443 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1249 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic15 _ _ fact444 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1250 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic13 _ _ fact445 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1251 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic12 _ _ fact446 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1252 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic98 _ _ _ fact447 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1253 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic13 _ _ fact448 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1254 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic13 _ _ fact449 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1255 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic13 _ _ fact450 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1256 : CompactSpace (sp8) :=
  propLogic15 _ _ fact451 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1257 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic13 _ _ fact452 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1258 : ¬(PrespectralSpace (sp8)) :=
  propLogic13 _ _ fact453 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1259 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic15 _ _ fact454 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1260 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic13 _ _ fact455 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1261 : LocallyPathConnectedSpace (sp8) :=
  propLogic14 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp32)))
private theorem fact1262 : LocallyConnectedSpace (sp8) :=
  propLogic1 _ _ fact1261 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp8)))
private theorem fact1263 : CountablyCompactSpace (sp32) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (sp51)))
private theorem fact1264 : CountablyCompactSpace (sp8) :=
  propLogic15 _ _ fact1263 («conditional_rule.closed-extension-countably-compact» (X := (sp32)))
private theorem fact1265 : ¬(FirstCountableTopology (sp8)) :=
  propLogic13 _ _ fact459 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1266 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic23 _ _ _ fact1264 fact1265 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp8)))
private theorem fact1267 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic23 _ _ _ fact1262 fact1266 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp8)))
private theorem fact1268 : ¬(Finite (sp8)) :=
  propLogic13 _ _ fact457 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1269 : Countable (sp8) :=
  propLogic15 _ _ fact458 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1270 : ¬(SecondCountableTopology (sp8)) :=
  propLogic13 _ _ fact460 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1271 : BaireSpace (sp8) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1272 : T0Space (sp8) :=
  propLogic15 _ _ fact462 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1273 : TopologyByExample.TDSpace (sp36) :=
  propLogic15 _ _ Shared03.fact227 («conditional_rule.closed-extension-t-d» (X := (sp56)))
private theorem fact1274 : Countable (sp36) :=
  propLogic15 _ _ Shared03.fact193 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact1275 : TopologyByExample.UltraconnectedSpace (sp56) :=
  propLogic14 _ («conditional_rule.open-extension-ultraconnected» (X := (sp65)))
private theorem fact1276 : TopologyByExample.UltraconnectedSpace (sp36) :=
  propLogic15 _ _ fact1275 («conditional_rule.closed-extension-ultraconnected» (X := (sp56)))
private theorem fact1277 : NormalSpace (sp36) :=
  propLogic1 _ _ fact1276 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp36)))
private theorem fact1278 : CountablyCompactSpace (sp56) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (sp65)))
private theorem fact1279 : CountablyCompactSpace (sp36) :=
  propLogic15 _ _ fact1278 («conditional_rule.closed-extension-countably-compact» (X := (sp56)))
private theorem fact1280 : ¬(FirstCountableTopology (sp36)) :=
  propLogic13 _ _ Shared03.fact201 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact1281 : ¬(PerfectlyNormalSpace (sp36)) :=
  propLogic23 _ _ _ fact1279 fact1280 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp36)))
private theorem fact1282 : ¬(T1Space (sp36)) :=
  propLogic4 _ _ _ _ fact1274 fact1277 fact1281 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp36)))
private theorem fact1283 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp36)) :=
  propLogic3 _ _ fact1282 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp36)))
private theorem fact1284 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic0 _ _ fact1283 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp36)))
private theorem fact1285 : TopologyByExample.PathPreconnectedSpace (sp36) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp56)))
private theorem fact1286 : TopologyByExample.PathPreconnectedSpace (sp56) :=
  propLogic14 _ («conditional_rule.open-extension-path-connected» (X := (sp65)))
private theorem fact1287 : ¬(Subsingleton (sp56)) :=
  propLogic3 _ _ Shared03.fact197 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp56)))
private theorem fact1288 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp56)) :=
  propLogic5 _ _ _ fact1286 fact1287 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp56)))
private theorem fact1289 : ¬(TopologyByExample.ArcConnectedSpace (sp36)) :=
  propLogic12 _ _ fact1288 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp56)))
private theorem fact1290 : ¬(T2Space (sp36)) :=
  propLogic25 _ _ _ fact1285 fact1289 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp36)))
private theorem fact1291 : TopologyByExample.DSpace (sp36) :=
  propLogic15 _ _ Shared03.fact195 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact1292 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic15 _ _ Shared03.fact231 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact1293 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic13 _ _ Shared03.fact226 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact1294 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic12 _ _ Shared03.fact161 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact1295 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic98 _ _ _ Shared03.fact222 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact1296 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic13 _ _ Shared03.fact165 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact1297 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic13 _ _ Shared03.fact177 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact1298 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic13 _ _ Shared03.fact192 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact1299 : CompactSpace (sp36) :=
  propLogic15 _ _ Shared03.fact182 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact1300 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic13 _ _ Shared03.fact207 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact1301 : ¬(PrespectralSpace (sp36)) :=
  propLogic13 _ _ Shared03.fact184 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact1302 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic15 _ _ Shared03.fact181 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact1303 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic13 _ _ Shared03.fact214 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact1304 : LocallyPathConnectedSpace (sp36) :=
  propLogic14 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp56)))
private theorem fact1305 : LocallyConnectedSpace (sp36) :=
  propLogic1 _ _ fact1304 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp36)))
private theorem fact1306 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic23 _ _ _ fact1305 fact1281 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp36)))
private theorem fact1307 : ¬(Finite (sp36)) :=
  propLogic13 _ _ Shared03.fact197 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact1308 : ¬(SecondCountableTopology (sp36)) :=
  propLogic13 _ _ Shared03.fact224 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact1309 : BaireSpace (sp36) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact1310 : T0Space (sp36) :=
  propLogic15 _ _ Shared03.fact229 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact1311 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic59 _ _ _ Shared01.fact779 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1312 : ¬(T1Space (sp27)) :=
  propLogic57 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1313 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic57 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1314 : ¬(T2Space (sp27)) :=
  propLogic57 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1315 : TopologyByExample.DSpace (sp27) :=
  propLogic64 _ _ _ Shared00.fact156 Shared01.fact763 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1316 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic64 _ _ _ Shared00.fact194 Shared01.fact786 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1317 : TopologyByExample.SoberSpace (sp27) :=
  propLogic64 _ _ _ Shared00.fact180 Shared01.fact778 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1318 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic59 _ _ _ Shared01.fact734 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1319 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic59 _ _ _ Shared01.fact775 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1320 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic59 _ _ _ Shared01.fact737 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1321 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic59 _ _ _ Shared01.fact750 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1322 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic64 _ _ _ Shared00.fact153 Shared01.fact761 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1323 : CompactSpace (sp27) :=
  propLogic64 _ _ _ Shared00.fact144 Shared01.fact756 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1324 : LocallyCompactSpace (sp27) :=
  propLogic64 _ _ _ Shared00.fact169 Shared01.fact773 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1325 : ¬(PrespectralSpace (sp27)) :=
  propLogic59 _ _ _ Shared01.fact757 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1326 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic59 _ _ _ Shared01.fact752 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1327 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic57 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1328 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic57 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1329 : ¬(Finite (sp27)) :=
  propLogic57 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1330 : ¬(Countable (sp27)) :=
  propLogic57 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1331 : FirstCountableTopology (sp27) :=
  propLogic64 _ _ _ Shared00.fact163 Shared01.fact769 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1332 : ¬(SecondCountableTopology (sp27)) :=
  propLogic57 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1333 : BaireSpace (sp27) :=
  propLogic64 _ _ _ Shared00.fact137 Shared01.fact745 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1334 : T0Space (sp27) :=
  propLogic64 _ _ _ Shared00.fact187 Shared01.fact781 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1335 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic36 _ _ fact511 («conditional_rule.closed-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1336 : Nonempty (sp45) := by
  have h2765 : Nonempty (sp63) := condition532
  let : Nonempty (sp63) := h2765
  have h2766 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2766
  have h2764 : Nonempty (sp45) := inferInstance
  exact h2764
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1337 : Nonempty (sp5) := by
  have h2767 : Nonempty (sp45) := condition1336
  let : Nonempty (sp45) := h2767
  have h2763 : Nonempty (sp5) := inferInstance
  exact h2763
private theorem fact1338 : ¬(T1Space (sp0)) :=
  have _h2768 : Nonempty (sp5) := condition1337
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp5)))
private theorem fact1339 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2771 : Nonempty (sp5) := condition1337
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp5)))
private theorem fact1340 : ¬(T2Space (sp0)) :=
  have _h2774 : Nonempty (sp5) := condition1337
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp5)))
private theorem fact1341 : TopologyByExample.DSpace (sp0) :=
  propLogic37 _ _ fact516 («conditional_rule.closed-extension-d-space» (X := (sp5)))
private theorem fact1342 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic36 _ _ fact517 («conditional_rule.closed-extension-well-filtered» (X := (sp5)))
private theorem fact1343 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic36 _ _ fact518 («conditional_rule.closed-extension-sober» (X := (sp5)))
private theorem fact1344 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic71 _ _ fact519 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp5)))
private theorem fact1345 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic97 _ _ _ fact520 («conditional_rule.closed-extension-scott» (X := (sp5)))
private theorem fact1346 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic36 _ _ fact521 («conditional_rule.closed-extension-b-space» (X := (sp5)))
private theorem fact1347 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic36 _ _ fact522 («conditional_rule.closed-extension-c-space» (X := (sp5)))
private theorem fact1348 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic37 _ _ fact524 («conditional_rule.closed-extension-core-compact» (X := (sp5)))
private theorem fact1349 : CompactSpace (sp0) :=
  propLogic37 _ _ fact526 («conditional_rule.closed-extension-compact» (X := (sp5)))
private theorem fact1350 : LocallyCompactSpace (sp0) :=
  propLogic37 _ _ fact528 («conditional_rule.closed-extension-locally-compact» (X := (sp5)))
private theorem fact1351 : PrespectralSpace (sp0) :=
  propLogic37 _ _ fact530 («conditional_rule.closed-extension-compact-open-basis» (X := (sp5)))
private theorem fact1352 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic36 _ _ fact535 («conditional_rule.closed-extension-coherent» (X := (sp5)))
private theorem fact1353 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic36 _ _ fact537 («conditional_rule.closed-extension-noetherian» (X := (sp5)))
private theorem fact1354 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2803 : Nonempty (sp5) := condition1337
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact1355 : ¬(Finite (sp0)) :=
  propLogic36 _ _ fact539 («conditional_rule.closed-extension-finite» (X := (sp5)))
private theorem fact1356 : ¬(Countable (sp0)) :=
  propLogic36 _ _ fact541 («conditional_rule.closed-extension-countable» (X := (sp5)))
private theorem fact1357 : FirstCountableTopology (sp0) :=
  propLogic37 _ _ fact543 («conditional_rule.closed-extension-first-countable» (X := (sp5)))
private theorem fact1358 : ¬(SecondCountableTopology (sp0)) :=
  propLogic36 _ _ fact545 («conditional_rule.closed-extension-second-countable» (X := (sp5)))
private theorem fact1359 : BaireSpace (sp0) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp5)))
private theorem fact1360 : T0Space (sp0) :=
  propLogic37 _ _ fact548 («conditional_rule.closed-extension-t0» (X := (sp5)))
private theorem fact1361 : TopologyByExample.TDSpace (sp9) :=
  propLogic37 _ _ fact549 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1362 : Nonempty (sp33) := by
  have h2821 : Nonempty (sp63) := condition532
  let : Nonempty (sp63) := h2821
  have h2820 : Nonempty (sp33) := inferInstance
  exact h2820
private theorem fact1363 : ¬(T1Space (sp9)) :=
  have _h2822 : Nonempty (sp33) := condition1362
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1364 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h2825 : Nonempty (sp33) := condition1362
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1365 : ¬(T2Space (sp9)) :=
  have _h2828 : Nonempty (sp33) := condition1362
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1366 : TopologyByExample.DSpace (sp9) :=
  propLogic37 _ _ fact553 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1367 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic36 _ _ fact554 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1368 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic36 _ _ fact555 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1369 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic71 _ _ fact556 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1370 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic97 _ _ _ fact557 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1371 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic36 _ _ fact558 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1372 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic36 _ _ fact559 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1373 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic37 _ _ fact560 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1374 : CompactSpace (sp9) :=
  propLogic37 _ _ fact561 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1375 : LocallyCompactSpace (sp9) :=
  propLogic37 _ _ fact562 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1376 : PrespectralSpace (sp9) :=
  propLogic37 _ _ fact563 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1377 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic36 _ _ fact564 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1378 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic36 _ _ fact565 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1379 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h2857 : Nonempty (sp33) := condition1362
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1380 : ¬(Finite (sp9)) :=
  propLogic36 _ _ fact567 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1381 : ¬(Countable (sp9)) :=
  propLogic36 _ _ fact568 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1382 : FirstCountableTopology (sp9) :=
  propLogic37 _ _ fact569 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1383 : ¬(SecondCountableTopology (sp9)) :=
  propLogic36 _ _ fact570 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1384 : BaireSpace (sp9) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1385 : T0Space (sp9) :=
  propLogic37 _ _ fact572 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1386 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic67 _ _ _ Shared03.fact377 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1387 : ¬(T1Space (sp19)) :=
  propLogic68 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1388 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic68 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1389 : ¬(T2Space (sp19)) :=
  propLogic68 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1390 : TopologyByExample.DSpace (sp19) :=
  propLogic66 _ _ _ Shared00.fact156 Shared03.fact369 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1391 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic66 _ _ _ Shared00.fact194 Shared03.fact380 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1392 : TopologyByExample.SoberSpace (sp19) :=
  propLogic66 _ _ _ Shared00.fact180 Shared03.fact376 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1393 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic67 _ _ _ Shared03.fact350 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1394 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic67 _ _ _ Shared03.fact375 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1395 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic67 _ _ _ Shared03.fact353 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1396 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic67 _ _ _ Shared03.fact360 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1397 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic66 _ _ _ Shared00.fact153 Shared03.fact367 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1398 : CompactSpace (sp19) :=
  propLogic66 _ _ _ Shared00.fact144 Shared03.fact364 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1399 : LocallyCompactSpace (sp19) :=
  propLogic66 _ _ _ Shared00.fact169 Shared03.fact373 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1400 : PrespectralSpace (sp19) :=
  propLogic66 _ _ _ Shared00.fact148 Shared03.fact365 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1401 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic67 _ _ _ Shared03.fact362 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1402 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic68 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1403 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic68 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1404 : ¬(Finite (sp19)) :=
  propLogic68 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1405 : ¬(Countable (sp19)) :=
  propLogic68 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1406 : FirstCountableTopology (sp19) :=
  propLogic66 _ _ _ Shared00.fact163 Shared03.fact372 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1407 : ¬(SecondCountableTopology (sp19)) :=
  propLogic68 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1408 : BaireSpace (sp19) :=
  propLogic66 _ _ _ Shared00.fact137 Shared03.fact359 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1409 : T0Space (sp19) :=
  propLogic66 _ _ _ Shared00.fact187 Shared03.fact379 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1410 : TopologyByExample.TDSpace (sp45) :=
  propLogic35 _ _ _ Shared00.fact186 Shared02.fact367 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1411 : ¬(T1Space (sp45)) :=
  have _h2922 : Nonempty (sp63) := condition532
  have _h2923 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic57 _ _ _ Shared00.fact188 («conditional_rule.product-t1» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1412 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h2926 : Nonempty (sp63) := condition532
  have _h2927 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic58 _ _ _ Shared03.fact553 («conditional_rule.product-kc-space-factors» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1413 : ¬(T2Space (sp45)) :=
  have _h2930 : Nonempty (sp63) := condition532
  have _h2931 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared03.fact565 («conditional_rule.product-t2» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1414 : TopologyByExample.SoberSpace (sp45) :=
  propLogic35 _ _ _ Shared00.fact180 Shared03.fact356 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1415 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic2 _ _ fact1414 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp45)))
private theorem fact1416 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h2938 : Nonempty (sp63) := condition532
  have _h2939 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared03.fact348 («conditional_rule.product-alexandrov» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1417 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h2942 : Nonempty (sp63) := condition532
  have _h2943 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic86 _ _ _ _ _ Shared03.fact374 («conditional_rule.product-scott-transfers» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1418 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h2946 : Nonempty (sp63) := condition532
  have _h2947 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared03.fact352 («conditional_rule.product-b-space» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1419 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h2950 : Nonempty (sp63) := condition532
  have _h2951 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared03.fact351 («conditional_rule.product-c-space» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1420 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2954 : Nonempty (sp63) := condition532
  have _h2955 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared03.fact346 («conditional_rule.product-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1421 : ¬(Finite (sp45)) :=
  have _h2958 : Nonempty (sp63) := condition532
  have _h2959 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic59 _ _ _ Shared02.fact343 («conditional_rule.product-finite» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1422 : BaireSpace (sp45) :=
  have _h2962 : Nonempty (sp63) := condition532
  have _h2963 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition533
  propLogic55 _ _ _ _ _ _ _ Shared00.fact137 Shared03.fact355 Shared03.fact357 («conditional_rule.product-baire-transfers» (X := (sp63)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1423 : ¬(T1Space (sp43)) :=
  have _h2967 : Nonempty (sp63) := condition532
  have _h2968 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic57 _ _ _ Shared00.fact188 («conditional_rule.product-t1» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1424 : ¬(T1Space (sp13)) :=
  propLogic67 _ _ _ fact1423 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1425 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h2973 : Nonempty (sp63) := condition532
  have _h2974 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic100 _ _ _ Shared00.fact168 («conditional_rule.product-kc-space-factors» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1426 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic67 _ _ _ fact1425 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1427 : ¬(T2Space (sp43)) :=
  have _h2979 : Nonempty (sp63) := condition532
  have _h2980 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic57 _ _ _ Shared00.fact190 («conditional_rule.product-t2» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1428 : ¬(T2Space (sp13)) :=
  propLogic67 _ _ _ fact1427 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1429 : TopologyByExample.DSpace (sp13) :=
  propLogic66 _ _ _ Shared02.fact958 fact584 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1430 : TopologyByExample.SoberSpace (sp43) :=
  propLogic35 _ _ _ Shared00.fact180 Shared01.fact326 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1431 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic2 _ _ fact1430 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp43)))
private theorem fact1432 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic66 _ _ _ Shared02.fact965 fact1431 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1433 : TopologyByExample.SoberSpace (sp13) :=
  propLogic66 _ _ _ Shared02.fact961 fact1430 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1434 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h2995 : Nonempty (sp63) := condition532
  have _h2996 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic57 _ _ _ Shared00.fact201 («conditional_rule.product-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1435 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic67 _ _ _ fact1434 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1436 : ¬(Finite (sp43)) :=
  have _h3001 : Nonempty (sp63) := condition532
  have _h3002 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic57 _ _ _ Shared00.fact158 («conditional_rule.product-finite» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1437 : ¬(Finite (sp13)) :=
  propLogic67 _ _ _ fact1436 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1438 : BaireSpace (sp43) :=
  have _h3007 : Nonempty (sp63) := condition532
  have _h3008 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition604
  propLogic55 _ _ _ _ _ _ _ Shared00.fact137 Shared01.fact317 Shared01.fact332 («conditional_rule.product-baire-transfers» (X := (sp63)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1439 : BaireSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact945 fact1438 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp43)))
private theorem fact1440 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic59 _ _ _ Shared02.fact674 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1441 : ¬(T1Space (sp24)) :=
  propLogic57 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1442 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic57 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1443 : ¬(T2Space (sp24)) :=
  propLogic57 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1444 : TopologyByExample.DSpace (sp24) :=
  propLogic64 _ _ _ Shared00.fact156 Shared02.fact662 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1445 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic64 _ _ _ Shared00.fact194 Shared02.fact680 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1446 : TopologyByExample.SoberSpace (sp24) :=
  propLogic64 _ _ _ Shared00.fact180 Shared02.fact673 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1447 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic59 _ _ _ Shared02.fact652 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1448 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic64 _ _ _ Shared00.fact173 Shared02.fact670 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1449 : TopologyByExample.BSpace (sp24) :=
  propLogic64 _ _ _ Shared00.fact130 Shared02.fact653 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1450 : TopologyByExample.CSpace (sp24) :=
  propLogic64 _ _ _ Shared00.fact140 Shared02.fact655 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1451 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic64 _ _ _ Shared00.fact153 Shared02.fact660 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1452 : CompactSpace (sp24) :=
  propLogic64 _ _ _ Shared00.fact144 Shared02.fact658 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1453 : LocallyCompactSpace (sp24) :=
  propLogic64 _ _ _ Shared00.fact169 Shared02.fact668 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1454 : PrespectralSpace (sp24) :=
  propLogic64 _ _ _ Shared00.fact148 Shared02.fact659 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1455 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic59 _ _ _ Shared02.fact656 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1456 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic57 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1457 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic57 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1458 : ¬(Finite (sp24)) :=
  propLogic57 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1459 : ¬(Countable (sp24)) :=
  propLogic57 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1460 : FirstCountableTopology (sp24) :=
  propLogic64 _ _ _ Shared00.fact163 Shared02.fact665 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1461 : ¬(SecondCountableTopology (sp24)) :=
  propLogic57 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1462 : BaireSpace (sp24) :=
  propLogic64 _ _ _ Shared00.fact137 Shared02.fact654 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1463 : T0Space (sp24) :=
  propLogic64 _ _ _ Shared00.fact187 Shared02.fact675 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1464 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic67 _ _ _ Shared00.fact610 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1465 : ¬(T1Space (sp11)) :=
  propLogic68 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1466 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic68 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1467 : ¬(T2Space (sp11)) :=
  propLogic68 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1468 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic67 _ _ _ Shared00.fact603 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1469 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic67 _ _ _ Shared00.fact612 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1470 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic67 _ _ _ Shared00.fact609 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1471 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic67 _ _ _ Shared00.fact585 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1472 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic67 _ _ _ Shared00.fact608 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1473 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic67 _ _ _ Shared00.fact588 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1474 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic67 _ _ _ Shared00.fact595 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1475 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic66 _ _ _ Shared00.fact153 Shared00.fact602 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1476 : CompactSpace (sp11) :=
  propLogic66 _ _ _ Shared00.fact144 Shared00.fact599 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1477 : LocallyCompactSpace (sp11) :=
  propLogic66 _ _ _ Shared00.fact169 Shared00.fact607 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1478 : PrespectralSpace (sp11) :=
  propLogic66 _ _ _ Shared00.fact148 Shared00.fact600 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1479 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic66 _ _ _ Shared00.fact141 Shared00.fact597 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1480 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic68 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1481 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic68 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1482 : ¬(Finite (sp11)) :=
  propLogic68 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1483 : ¬(Countable (sp11)) :=
  propLogic68 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1484 : FirstCountableTopology (sp11) :=
  propLogic66 _ _ _ Shared00.fact163 Shared00.fact606 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1485 : ¬(SecondCountableTopology (sp11)) :=
  propLogic68 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1486 : BaireSpace (sp11) :=
  propLogic66 _ _ _ Shared00.fact137 Shared00.fact594 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1487 : T0Space (sp11) :=
  propLogic66 _ _ _ Shared00.fact187 Shared00.fact611 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1488 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic36 _ _ fact776 («conditional_rule.closed-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1489 : Nonempty (sp37) := by
  have h3111 : Nonempty (sp63) := condition532
  let : Nonempty (sp63) := h3111
  have h3110 : Nonempty (sp37) := inferInstance
  exact h3110
private theorem fact1490 : ¬(T1Space (sp12)) :=
  have _h3112 : Nonempty (sp37) := condition1489
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1491 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h3115 : Nonempty (sp37) := condition1489
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1492 : ¬(T2Space (sp12)) :=
  have _h3118 : Nonempty (sp37) := condition1489
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1493 : TopologyByExample.DSpace (sp12) :=
  propLogic37 _ _ fact780 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1494 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic36 _ _ fact781 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1495 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic36 _ _ fact782 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1496 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic71 _ _ fact783 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1497 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic97 _ _ _ fact784 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1498 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic36 _ _ fact785 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1499 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic36 _ _ fact786 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1500 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic37 _ _ fact787 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1501 : CompactSpace (sp12) :=
  propLogic37 _ _ fact788 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1502 : LocallyCompactSpace (sp12) :=
  propLogic37 _ _ fact789 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1503 : PrespectralSpace (sp12) :=
  propLogic37 _ _ fact790 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1504 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic37 _ _ fact791 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1505 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic36 _ _ fact792 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1506 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h3147 : Nonempty (sp37) := condition1489
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1507 : ¬(Finite (sp12)) :=
  propLogic36 _ _ fact794 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1508 : ¬(Countable (sp12)) :=
  propLogic36 _ _ fact795 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1509 : FirstCountableTopology (sp12) :=
  propLogic37 _ _ fact796 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1510 : ¬(SecondCountableTopology (sp12)) :=
  propLogic36 _ _ fact797 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1511 : BaireSpace (sp12) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1512 : T0Space (sp12) :=
  propLogic37 _ _ fact799 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1513 : TopologyByExample.TDSpace (sp39) :=
  propLogic37 _ _ fact800 («conditional_rule.closed-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1514 : Nonempty (sp57) := by
  have h3165 : Nonempty (sp63) := condition532
  let : Nonempty (sp63) := h3165
  have h3164 : Nonempty (sp57) := inferInstance
  exact h3164
private theorem fact1515 : ¬(T1Space (sp39)) :=
  have _h3166 : Nonempty (sp57) := condition1514
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact1516 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h3169 : Nonempty (sp57) := condition1514
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact1517 : ¬(T2Space (sp39)) :=
  have _h3172 : Nonempty (sp57) := condition1514
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact1518 : TopologyByExample.DSpace (sp39) :=
  propLogic37 _ _ fact804 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1519 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic36 _ _ fact805 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1520 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic36 _ _ fact806 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1521 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic71 _ _ fact807 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1522 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic97 _ _ _ fact808 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1523 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic36 _ _ fact809 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1524 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic36 _ _ fact810 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1525 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic37 _ _ fact811 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1526 : CompactSpace (sp39) :=
  propLogic37 _ _ fact812 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1527 : LocallyCompactSpace (sp39) :=
  propLogic37 _ _ fact813 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1528 : PrespectralSpace (sp39) :=
  propLogic37 _ _ fact814 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1529 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic37 _ _ fact815 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1530 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic36 _ _ fact816 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1531 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h3201 : Nonempty (sp57) := condition1514
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1532 : ¬(Finite (sp39)) :=
  propLogic36 _ _ fact818 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1533 : ¬(Countable (sp39)) :=
  propLogic36 _ _ fact819 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1534 : FirstCountableTopology (sp39) :=
  propLogic37 _ _ fact820 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1535 : ¬(SecondCountableTopology (sp39)) :=
  propLogic36 _ _ fact821 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1536 : BaireSpace (sp39) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1537 : T0Space (sp39) :=
  propLogic37 _ _ fact823 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1538 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic59 _ _ _ Shared03.fact1006 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1539 : ¬(T1Space (sp17)) :=
  propLogic57 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1540 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic57 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1541 : ¬(T2Space (sp17)) :=
  propLogic57 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1542 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic59 _ _ _ Shared03.fact989 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1543 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic59 _ _ _ Shared03.fact1012 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1544 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic59 _ _ _ Shared03.fact1005 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1545 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic59 _ _ _ Shared03.fact970 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1546 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic64 _ _ _ Shared00.fact173 Shared03.fact998 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1547 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic59 _ _ _ Shared03.fact971 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1548 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic59 _ _ _ Shared03.fact974 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1549 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic64 _ _ _ Shared00.fact153 Shared03.fact987 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1550 : CompactSpace (sp17) :=
  propLogic64 _ _ _ Shared00.fact144 Shared03.fact981 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1551 : LocallyCompactSpace (sp17) :=
  propLogic64 _ _ _ Shared00.fact169 Shared03.fact996 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1552 : PrespectralSpace (sp17) :=
  propLogic64 _ _ _ Shared00.fact148 Shared03.fact983 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1553 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic64 _ _ _ Shared00.fact141 Shared03.fact978 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1554 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic57 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1555 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic57 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1556 : ¬(Finite (sp17)) :=
  propLogic57 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1557 : ¬(Countable (sp17)) :=
  propLogic57 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1558 : FirstCountableTopology (sp17) :=
  propLogic64 _ _ _ Shared00.fact163 Shared03.fact993 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1559 : ¬(SecondCountableTopology (sp17)) :=
  propLogic57 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1560 : BaireSpace (sp17) :=
  propLogic64 _ _ _ Shared00.fact137 Shared03.fact973 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1561 : T0Space (sp17) :=
  propLogic64 _ _ _ Shared00.fact187 Shared03.fact1007 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1562 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic40 _ _ _ Shared03.fact938 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1563 : ¬(T1Space (sp44)) :=
  propLogic38 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1564 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic38 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1565 : ¬(T2Space (sp44)) :=
  propLogic38 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1566 : TopologyByExample.DSpace (sp44) :=
  propLogic65 _ _ _ Shared00.fact156 Shared02.fact958 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1567 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic65 _ _ _ Shared00.fact194 Shared02.fact965 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1568 : TopologyByExample.SoberSpace (sp44) :=
  propLogic65 _ _ _ Shared00.fact180 Shared02.fact961 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1569 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic40 _ _ _ Shared03.fact939 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1570 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic65 _ _ _ Shared00.fact173 Shared03.fact962 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1571 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic40 _ _ _ Shared03.fact942 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1572 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic40 _ _ _ Shared03.fact941 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1573 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic65 _ _ _ Shared00.fact153 Shared03.fact953 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1574 : CompactSpace (sp44) :=
  propLogic65 _ _ _ Shared00.fact144 Shared03.fact979 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1575 : LocallyCompactSpace (sp44) :=
  propLogic65 _ _ _ Shared00.fact169 Shared03.fact952 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1576 : PrespectralSpace (sp44) :=
  propLogic65 _ _ _ Shared00.fact148 Shared03.fact950 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1577 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic65 _ _ _ Shared00.fact141 Shared03.fact975 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1578 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic38 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1579 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic38 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1580 : ¬(Finite (sp44)) :=
  propLogic38 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1581 : ¬(Countable (sp44)) :=
  propLogic38 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1582 : FirstCountableTopology (sp44) :=
  propLogic65 _ _ _ Shared00.fact163 Shared03.fact957 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1583 : ¬(SecondCountableTopology (sp44)) :=
  propLogic38 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1584 : BaireSpace (sp44) :=
  propLogic65 _ _ _ Shared00.fact137 Shared03.fact945 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1585 : T0Space (sp44) :=
  propLogic65 _ _ _ Shared00.fact187 Shared03.fact937 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1586 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic67 _ _ _ Shared02.fact461 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1587 : ¬(T1Space (sp14)) :=
  propLogic68 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1588 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic68 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1589 : ¬(T2Space (sp14)) :=
  propLogic68 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1590 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic67 _ _ _ Shared02.fact442 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1591 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic67 _ _ _ Shared02.fact467 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1592 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic67 _ _ _ Shared02.fact460 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1593 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic67 _ _ _ Shared02.fact410 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1594 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic67 _ _ _ Shared02.fact456 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1595 : TopologyByExample.BSpace (sp14) :=
  propLogic66 _ _ _ Shared00.fact130 Shared02.fact414 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1596 : TopologyByExample.CSpace (sp14) :=
  propLogic66 _ _ _ Shared00.fact140 Shared02.fact423 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1597 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic66 _ _ _ Shared00.fact153 Shared02.fact437 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1598 : CompactSpace (sp14) :=
  propLogic66 _ _ _ Shared00.fact144 Shared02.fact430 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1599 : LocallyCompactSpace (sp14) :=
  propLogic66 _ _ _ Shared00.fact169 Shared02.fact455 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1600 : PrespectralSpace (sp14) :=
  propLogic66 _ _ _ Shared00.fact148 Shared02.fact433 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1601 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic66 _ _ _ Shared00.fact141 Shared02.fact427 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1602 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic68 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1603 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic68 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1604 : ¬(Finite (sp14)) :=
  propLogic68 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1605 : ¬(Countable (sp14)) :=
  propLogic68 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1606 : FirstCountableTopology (sp14) :=
  propLogic66 _ _ _ Shared00.fact163 Shared02.fact450 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1607 : ¬(SecondCountableTopology (sp14)) :=
  propLogic68 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1608 : BaireSpace (sp14) :=
  propLogic66 _ _ _ Shared00.fact137 Shared02.fact421 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1609 : T0Space (sp14) :=
  propLogic66 _ _ _ Shared00.fact187 Shared02.fact462 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1610 : TopologyByExample.TDSpace (sp41) :=
  propLogic64 _ _ _ Shared00.fact186 Shared03.fact40 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1611 : ¬(T1Space (sp41)) :=
  propLogic59 _ _ _ Shared03.fact41 («conditional_rule.sum-t1» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1612 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic59 _ _ _ Shared03.fact38 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1613 : ¬(T2Space (sp41)) :=
  propLogic59 _ _ _ Shared03.fact42 («conditional_rule.sum-t2» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1614 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic59 _ _ _ Shared03.fact32 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1615 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic59 _ _ _ Shared03.fact37 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1616 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic59 _ _ _ Shared03.fact39 («conditional_rule.sum-sober» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1617 : AlexandrovDiscrete (sp41) :=
  propLogic64 _ _ _ fact658 Shared03.fact14 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1618 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic59 _ _ _ Shared03.fact33 («conditional_rule.sum-scott» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1619 : TopologyByExample.BSpace (sp41) :=
  propLogic64 _ _ _ Shared00.fact130 Shared03.fact15 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1620 : TopologyByExample.CSpace (sp41) :=
  propLogic64 _ _ _ Shared00.fact140 Shared03.fact17 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1621 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic64 _ _ _ Shared00.fact153 Shared03.fact30 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1622 : CompactSpace (sp41) :=
  propLogic64 _ _ _ Shared00.fact144 Shared03.fact20 («conditional_rule.sum-compact» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1623 : LocallyCompactSpace (sp41) :=
  propLogic64 _ _ _ Shared00.fact169 Shared03.fact29 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1624 : PrespectralSpace (sp41) :=
  propLogic64 _ _ _ Shared00.fact148 Shared03.fact21 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1625 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic64 _ _ _ Shared00.fact141 Shared03.fact19 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1626 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic57 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1627 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic59 _ _ _ Shared03.fact43 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1628 : ¬(Finite (sp41)) :=
  propLogic59 _ _ _ Shared03.fact34 («conditional_rule.sum-finite» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1629 : ¬(Countable (sp41)) :=
  propLogic59 _ _ _ Shared03.fact31 («conditional_rule.sum-countable» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1630 : FirstCountableTopology (sp41) :=
  propLogic64 _ _ _ Shared00.fact163 Shared03.fact35 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1631 : ¬(SecondCountableTopology (sp41)) :=
  propLogic59 _ _ _ Shared03.fact26 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1632 : BaireSpace (sp41) :=
  propLogic64 _ _ _ Shared00.fact137 Shared03.fact16 («conditional_rule.sum-baire» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1633 : T0Space (sp41) :=
  propLogic64 _ _ _ Shared00.fact187 Shared03.fact36 («conditional_rule.sum-t0» (X := (sp63)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1634 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic59 _ _ _ Shared03.fact83 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1635 : ¬(T1Space (sp49)) :=
  propLogic57 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1636 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic57 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1637 : ¬(T2Space (sp49)) :=
  propLogic57 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1638 : TopologyByExample.DSpace (sp49) :=
  propLogic64 _ _ _ Shared00.fact156 Shared03.fact88 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1639 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic64 _ _ _ Shared00.fact194 Shared03.fact90 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1640 : TopologyByExample.SoberSpace (sp49) :=
  propLogic64 _ _ _ Shared00.fact180 Shared03.fact89 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1641 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic59 _ _ _ Shared03.fact84 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1642 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic64 _ _ _ Shared00.fact173 Shared03.fact102 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1643 : TopologyByExample.BSpace (sp49) :=
  propLogic64 _ _ _ Shared00.fact130 Shared03.fact85 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1644 : TopologyByExample.CSpace (sp49) :=
  propLogic64 _ _ _ Shared00.fact140 Shared03.fact86 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1645 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic64 _ _ _ Shared00.fact153 Shared03.fact96 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1646 : CompactSpace (sp49) :=
  propLogic64 _ _ _ Shared00.fact144 Shared03.fact94 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1647 : LocallyCompactSpace (sp49) :=
  propLogic64 _ _ _ Shared00.fact169 Shared03.fact87 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1648 : PrespectralSpace (sp49) :=
  propLogic64 _ _ _ Shared00.fact148 Shared03.fact95 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1649 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic64 _ _ _ Shared00.fact141 Shared03.fact93 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1650 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic57 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1651 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic57 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1652 : ¬(Finite (sp49)) :=
  propLogic57 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1653 : ¬(Countable (sp49)) :=
  propLogic57 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1654 : FirstCountableTopology (sp49) :=
  propLogic64 _ _ _ Shared00.fact163 Shared03.fact100 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1655 : ¬(SecondCountableTopology (sp49)) :=
  propLogic57 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1656 : BaireSpace (sp49) :=
  propLogic64 _ _ _ Shared00.fact137 Shared03.fact91 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1657 : T0Space (sp49) :=
  propLogic64 _ _ _ Shared00.fact187 Shared03.fact82 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1658 : TopologyByExample.TDSpace (sp46) :=
  propLogic64 _ _ _ Shared00.fact186 Shared00.fact326 («conditional_rule.sum-t-d» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1659 : ¬(T1Space (sp46)) :=
  propLogic57 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1660 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic57 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1661 : ¬(T2Space (sp46)) :=
  propLogic57 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1662 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic59 _ _ _ Shared03.fact988 («conditional_rule.sum-d-space» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1663 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic59 _ _ _ Shared03.fact1003 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1664 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic59 _ _ _ Shared03.fact1004 («conditional_rule.sum-sober» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1665 : AlexandrovDiscrete (sp46) :=
  propLogic64 _ _ _ fact658 Shared03.fact984 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1666 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic64 _ _ _ Shared00.fact173 Shared03.fact997 («conditional_rule.sum-scott» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1667 : TopologyByExample.BSpace (sp46) :=
  propLogic64 _ _ _ Shared00.fact130 Shared00.fact307 («conditional_rule.sum-b-space» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1668 : TopologyByExample.CSpace (sp46) :=
  propLogic64 _ _ _ Shared00.fact140 Shared00.fact309 («conditional_rule.sum-c-space» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1669 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic64 _ _ _ Shared00.fact153 Shared03.fact986 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1670 : CompactSpace (sp46) :=
  propLogic64 _ _ _ Shared00.fact144 Shared03.fact980 («conditional_rule.sum-compact» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1671 : LocallyCompactSpace (sp46) :=
  propLogic64 _ _ _ Shared00.fact169 Shared03.fact985 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1672 : PrespectralSpace (sp46) :=
  propLogic64 _ _ _ Shared00.fact148 Shared03.fact982 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1673 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic64 _ _ _ Shared00.fact141 Shared03.fact977 («conditional_rule.sum-coherent» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1674 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic57 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1675 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic57 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1676 : ¬(Finite (sp46)) :=
  propLogic57 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1677 : ¬(Countable (sp46)) :=
  propLogic57 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1678 : FirstCountableTopology (sp46) :=
  propLogic64 _ _ _ Shared00.fact163 Shared03.fact992 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1679 : ¬(SecondCountableTopology (sp46)) :=
  propLogic57 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1680 : BaireSpace (sp46) :=
  propLogic64 _ _ _ Shared00.fact137 Shared03.fact972 («conditional_rule.sum-baire» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1681 : T0Space (sp46) :=
  propLogic64 _ _ _ Shared00.fact187 Shared03.fact1002 («conditional_rule.sum-t0» (X := (sp63)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1682 : TopologyByExample.DSpace Bool :=
  propLogic1 _ _ Shared02.fact8 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Bool)))
private theorem fact1683 : TopologyByExample.CoherentSpace Bool :=
  propLogic1 _ _ Shared02.fact110 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Bool)))
private theorem fact1684 : Countable Bool :=
  propLogic1 _ _ Shared02.fact19 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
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
-- 00001100000000000001000: sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524336 : Nat).testBit i.val) :=
  Core.mk_realises 524336 (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact336, realises136⟩
-- 10001100000000000001000: sum(poset-two-zeros, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524337 : Nat).testBit i.val) :=
  Core.mk_realises 524337 (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact360, realises137⟩
-- 00001100000010000001000: open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact361, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (528432 : Nat).testBit i.val) :=
  Core.mk_realises 528432 (dec_false fact361) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_true fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact388, realises149⟩
-- 10001100000010000001000: open-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact389, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (528433 : Nat).testBit i.val) :=
  Core.mk_realises 528433 (dec_true fact389) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_true fact394) (dec_true fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact413, realises150⟩
-- 00001100000000010001000: sum(nat-top-scott, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557104 : Nat).testBit i.val) :=
  Core.mk_realises 557104 (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_true fact418) (dec_true fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557104 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact437, realises171⟩
-- 11101100000000010001000: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨Shared03.fact220, Shared03.fact157, Shared03.fact179, Shared00.fact278, Shared03.fact194, Shared03.fact190, Shared03.fact225, Shared03.fact160, Shared03.fact221, Shared03.fact164, Shared03.fact163, Shared03.fact191, Shared03.fact171, Shared03.fact162, Shared03.fact183, Shared03.fact180, Shared03.fact213, Shared00.fact280, Shared03.fact196, Shared03.fact167, Shared03.fact200, Shared03.fact223, Shared03.fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (557111 : Nat).testBit i.val) :=
  Core.mk_realises 557111 (dec_true Shared03.fact220) (dec_true Shared03.fact157) (dec_true Shared03.fact179) (dec_false Shared00.fact278) (dec_true Shared03.fact194) (dec_true Shared03.fact190) (dec_false Shared03.fact225) (dec_false Shared03.fact160) (dec_false Shared03.fact221) (dec_false Shared03.fact164) (dec_false Shared03.fact163) (dec_false Shared03.fact191) (dec_false Shared03.fact171) (dec_false Shared03.fact162) (dec_false Shared03.fact183) (dec_true Shared03.fact180) (dec_false Shared03.fact213) (dec_false Shared00.fact280) (dec_false Shared03.fact196) (dec_true Shared03.fact167) (dec_false Shared03.fact200) (dec_false Shared03.fact223) (dec_false Shared03.fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, Shared03.fact228, realises174⟩
-- 00001100000010010001000: open-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact438, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (561200 : Nat).testBit i.val) :=
  Core.mk_realises 561200 (dec_false fact438) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_true fact443) (dec_true fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_true fact451) (dec_false fact452) (dec_false fact453) (dec_true fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_true fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact462, realises187⟩
-- 10001100000010010001000: open-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared03.fact227, Shared03.fact204, Shared03.fact206, Shared03.fact230, Shared03.fact195, Shared03.fact231, Shared03.fact226, Shared03.fact161, Shared03.fact222, Shared03.fact165, Shared03.fact177, Shared03.fact192, Shared03.fact182, Shared03.fact207, Shared03.fact184, Shared03.fact181, Shared03.fact214, Shared03.fact232, Shared03.fact197, Shared03.fact193, Shared03.fact201, Shared03.fact224, Shared03.fact176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (561201 : Nat).testBit i.val) :=
  Core.mk_realises 561201 (dec_true Shared03.fact227) (dec_false Shared03.fact204) (dec_false Shared03.fact206) (dec_false Shared03.fact230) (dec_true Shared03.fact195) (dec_true Shared03.fact231) (dec_false Shared03.fact226) (dec_false Shared03.fact161) (dec_false Shared03.fact222) (dec_false Shared03.fact165) (dec_false Shared03.fact177) (dec_false Shared03.fact192) (dec_true Shared03.fact182) (dec_false Shared03.fact207) (dec_false Shared03.fact184) (dec_true Shared03.fact181) (dec_false Shared03.fact214) (dec_false Shared03.fact232) (dec_false Shared03.fact197) (dec_true Shared03.fact193) (dec_false Shared03.fact201) (dec_false Shared03.fact224) (dec_false Shared03.fact176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared03.fact229, realises188⟩
-- 10000000000111000000100: sum(either-or, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  Core.mk_realises 1062913 (dec_true fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_true fact474) (dec_true fact475) (dec_true fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_true fact483) (dec_false fact484) (dec_false fact485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact486, realises236⟩
-- 10000000000111100000100: sum(either-or, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness254 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises254 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  Core.mk_realises 1079297 (dec_true fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_true fact498) (dec_true fact499) (dec_true fact500) (dec_true fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_true fact507) (dec_false fact508) (dec_false fact509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow254 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact510, realises254⟩
-- 00001000000111100000100: sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness255 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact511, fact512, fact513, fact514, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact524, fact526, fact528, fact530, fact535, fact537, fact538, fact539, fact541, fact543, fact545, fact546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises255 : Core.studyRow (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  Core.mk_realises 1079312 (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_true fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_true fact524) (dec_true fact526) (dec_true fact528) (dec_true fact530) (dec_false fact535) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact541) (dec_true fact543) (dec_false fact545) (dec_false fact546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow255 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact548, realises255⟩
-- 10001000000111100000100: sum(either-or, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness256 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises256 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  Core.mk_realises 1079313 (dec_true fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_true fact560) (dec_true fact561) (dec_true fact562) (dec_true fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_true fact569) (dec_false fact570) (dec_false fact571)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow256 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact572, realises256⟩
-- 00000000100111100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness258 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact582, fact587, fact589, fact591, fact594, fact597, fact600, fact603, fact607, fact610, fact611, fact612, fact615, fact618, fact621, fact622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises258 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  Core.mk_realises 1079552 (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact582) (dec_true fact587) (dec_false fact589) (dec_false fact591) (dec_true fact594) (dec_true fact597) (dec_true fact600) (dec_true fact603) (dec_false fact607) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact615) (dec_true fact618) (dec_false fact621) (dec_false fact622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact625, realises258⟩
-- 00000000111111100000100: sum(either-or, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  Core.mk_realises 1081088 (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_true fact634) (dec_true fact635) (dec_true fact636) (dec_true fact637) (dec_true fact638) (dec_true fact639) (dec_true fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_true fact646) (dec_false fact647) (dec_false fact648)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact649, realises261⟩
-- 10000001111111100000100: sum(nat-upper-alexandrov, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness262 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact660, fact661, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises262 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  Core.mk_realises 1081217 (dec_true fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_true fact660) (dec_true fact661) (dec_true fact663) (dec_true fact664) (dec_true fact665) (dec_true fact666) (dec_true fact667) (dec_true fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_true fact674) (dec_false fact675) (dec_false fact676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact677, realises262⟩
-- 00000000100101010000100: sum(either-or, sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness284 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises284 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  Core.mk_realises 1091840 (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_true fact686) (dec_false fact687) (dec_false fact688) (dec_true fact689) (dec_false fact690) (dec_true fact691) (dec_false fact692) (dec_true fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_true fact698) (dec_false fact699) (dec_false fact700)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow284 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact701, realises284⟩
-- 00000000101101010000100: sum(either-or, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness286 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises286 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  Core.mk_realises 1092864 (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_true fact710) (dec_false fact711) (dec_true fact712) (dec_true fact713) (dec_false fact714) (dec_true fact715) (dec_false fact716) (dec_true fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_true fact722) (dec_false fact723) (dec_false fact724)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow286 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact725, realises286⟩
-- 00000000100111010000100: open-extension(sum(either-or, sum(real-scott, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness292 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact726, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises292 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  Core.mk_realises 1095936 (dec_false fact726) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_false fact736) (dec_false fact737) (dec_true fact738) (dec_true fact739) (dec_true fact740) (dec_false fact741) (dec_true fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747) (dec_false fact748) (dec_false fact749)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow292 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, fact750, realises292⟩
-- 00000000101111010000100: open-extension(sum(either-or, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness294 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact751, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises294 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  Core.mk_realises 1096960 (dec_false fact751) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_false fact761) (dec_true fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_false fact766) (dec_true fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772) (dec_false fact773) (dec_false fact774)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow294 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact775, realises294⟩
-- 00001000000111110000100: sum(either-or, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness307 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises307 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  Core.mk_realises 1112080 (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_true fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787) (dec_true fact788) (dec_true fact789) (dec_true fact790) (dec_true fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow307 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact799, realises307⟩
-- 10001000000111110000100: sum(either-or, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness308 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises308 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  Core.mk_realises 1112081 (dec_true fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_true fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811) (dec_true fact812) (dec_true fact813) (dec_true fact814) (dec_true fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_false fact821) (dec_false fact822)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow308 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact823, realises308⟩
-- 00000000100111110000100: sum(either-or, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness310 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises310 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  Core.mk_realises 1112320 (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_true fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835) (dec_true fact836) (dec_true fact837) (dec_true fact838) (dec_true fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_true fact844) (dec_false fact845) (dec_false fact846)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow310 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact847, realises310⟩
-- 10000001011111110000100: sum(either-or, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness312 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises312 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  Core.mk_realises 1113729 (dec_true fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_true fact855) (dec_false fact856) (dec_true fact857) (dec_true fact858) (dec_true fact859) (dec_true fact860) (dec_true fact861) (dec_true fact862) (dec_true fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_true fact868) (dec_false fact869) (dec_false fact870)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow312 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact871, realises312⟩
-- 00000000111111110000100: sum(either-or, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness313 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises313 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  Core.mk_realises 1113856 (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880) (dec_true fact881) (dec_true fact882) (dec_true fact883) (dec_true fact884) (dec_true fact885) (dec_true fact886) (dec_true fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_true fact892) (dec_false fact893) (dec_false fact894)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow313 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact895, realises313⟩
-- 10000001111111110000100: sum(either-or, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness314 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises314 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  Core.mk_realises 1113985 (dec_true fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_true fact903) (dec_true fact904) (dec_true fact905) (dec_true fact906) (dec_true fact907) (dec_true fact908) (dec_true fact909) (dec_true fact910) (dec_true fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_true fact916) (dec_false fact917) (dec_false fact918)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow314 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact919, realises314⟩
-- 10001110000000000000110: product(erdos-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness329 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact920, fact922, fact923, fact924, fact925, fact927, fact926, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises329 : Core.studyRow ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  Core.mk_realises 3145841 (dec_true fact920) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925) (dec_true fact927) (dec_true fact926) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941) (dec_true fact942) (dec_false fact943)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow329 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact944, realises329⟩
-- 11111110000000010000110: erdos-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness378 : (TopologyByExample.TDSpace TopologyByExample.ErdosSpace) ∧ (T1Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ErdosSpace) ∧ (T2Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ErdosSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(CompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ErdosSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace)) ∧ (¬(Finite TopologyByExample.ErdosSpace)) ∧ (¬(Countable TopologyByExample.ErdosSpace)) ∧ (FirstCountableTopology TopologyByExample.ErdosSpace) ∧ (SecondCountableTopology TopologyByExample.ErdosSpace) ∧ (¬(BaireSpace TopologyByExample.ErdosSpace)) := ⟨Shared00.fact229, Shared00.fact204, Shared00.fact208, Shared00.fact203, Shared00.fact225, Shared00.fact232, Shared00.fact222, Shared00.fact207, Shared00.fact230, Shared00.fact210, Shared00.fact219, Shared00.fact223, Shared00.fact221, Shared00.fact218, Shared00.fact209, Shared00.fact220, Shared00.fact228, Shared00.fact205, Shared00.fact226, Shared00.fact224, Shared00.fact227, Shared00.fact214, Shared00.fact213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises378 : Core.studyRow (TopologyByExample.ErdosSpace) = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  Core.mk_realises 3178623 (dec_true Shared00.fact229) (dec_true Shared00.fact204) (dec_true Shared00.fact208) (dec_true Shared00.fact203) (dec_true Shared00.fact225) (dec_true Shared00.fact232) (dec_true Shared00.fact222) (dec_false Shared00.fact207) (dec_false Shared00.fact230) (dec_false Shared00.fact210) (dec_false Shared00.fact219) (dec_false Shared00.fact223) (dec_false Shared00.fact221) (dec_false Shared00.fact218) (dec_false Shared00.fact209) (dec_true Shared00.fact220) (dec_false Shared00.fact228) (dec_false Shared00.fact205) (dec_false Shared00.fact226) (dec_false Shared00.fact224) (dec_true Shared00.fact227) (dec_true Shared00.fact214) (dec_false Shared00.fact213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow378 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosSpace), inferInstance, Shared00.fact231, realises378⟩
-- 10001110000010010000110: open-extension(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness385 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) := ⟨fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises385 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)) = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  Core.mk_realises 3182705 (dec_true fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_true fact950) (dec_true fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957) (dec_false fact958) (dec_false fact959) (dec_true fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_true fact965) (dec_true fact966) (dec_false fact967)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow385 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)), inferInstance, fact968, realises385⟩
-- 10000000000111100000001: sum(fort-two-to-c, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness566 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact992⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises566 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  Core.mk_realises 4225025 (dec_true fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980) (dec_true fact981) (dec_true fact982) (dec_true fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_true fact992)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow566 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact993, realises566⟩
-- 11001110000111100000001: product(fort-two-to-c, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness572 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact994, fact995, fact997, fact998, fact1000, fact1003, fact1002, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises572 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  Core.mk_realises 4225139 (dec_true fact994) (dec_true fact995) (dec_false fact997) (dec_false fact998) (dec_true fact1000) (dec_true fact1003) (dec_true fact1002) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008) (dec_true fact1009) (dec_true fact1010) (dec_true fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow572 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1020, realises572⟩
-- 00000000000111110000001: sum(either-or, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness647 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises647 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  Core.mk_realises 4257792 (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_true fact1032) (dec_true fact1033) (dec_true fact1034) (dec_true fact1035) (dec_true fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_true fact1043)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow647 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1044, realises647⟩
-- 00001110000111110000001: sum(either-or, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness652 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises652 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  Core.mk_realises 4257904 (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_true fact1049) (dec_true fact1050) (dec_true fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056) (dec_true fact1057) (dec_true fact1058) (dec_true fact1059) (dec_true fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1067)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow652 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1068, realises652⟩
-- 11111110000111110100001: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness672 : (TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (LocallyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (PrespectralSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (BaireSpace TopologyByExample.FortTwoToC.Space) := ⟨fact4, fact3, fact39, fact2, fact999, fact1069, fact1001, fact17, fact19, fact22, fact21, fact28, fact12, fact27, fact36, fact1070, fact40, fact35, fact15, fact48, fact50, fact14, fact991⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises672 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  Core.mk_realises 4388991 (dec_true fact4) (dec_true fact3) (dec_true fact39) (dec_true fact2) (dec_true fact999) (dec_true fact1069) (dec_true fact1001) (dec_false fact17) (dec_false fact19) (dec_false fact22) (dec_false fact21) (dec_true fact28) (dec_true fact12) (dec_true fact27) (dec_true fact36) (dec_true fact1070) (dec_false fact40) (dec_true fact35) (dec_false fact15) (dec_false fact48) (dec_false fact50) (dec_false fact14) (dec_true fact991)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow672 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact54, realises672⟩
-- 00001100000000000001001: closed-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness677 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises677 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  Core.mk_realises 4718640 (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_true fact1075) (dec_true fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1090) (dec_false fact1091) (dec_false fact1092) (dec_true fact1093)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow677 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1094, realises677⟩
-- 10001100000000000001001: closed-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness678 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises678 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  Core.mk_realises 4718641 (dec_true fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_true fact1099) (dec_true fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1114) (dec_false fact1115) (dec_false fact1116) (dec_true fact1117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow678 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1118, realises678⟩
-- 00001100000010000001001: closed-extension(open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness688 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1119, fact1120, fact1122, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1121, fact1138, fact1145, fact1146, fact1147, fact1143, fact1148, fact1149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises688 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  Core.mk_realises 4722736 (dec_false fact1119) (dec_false fact1120) (dec_false fact1122) (dec_false fact1126) (dec_true fact1127) (dec_true fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_true fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1121) (dec_false fact1138) (dec_false fact1145) (dec_false fact1146) (dec_true fact1147) (dec_false fact1143) (dec_false fact1148) (dec_true fact1149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow688 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1150, realises688⟩
-- 10001100000010000001001: closed-extension(open-extension(sum(poset-two-zeros, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness689 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1151, fact1160, fact1162, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1161, fact1178, fact1181, fact1182, fact1152, fact1158, fact1183, fact1184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises689 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  Core.mk_realises 4722737 (dec_true fact1151) (dec_false fact1160) (dec_false fact1162) (dec_false fact1166) (dec_true fact1167) (dec_true fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_true fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1161) (dec_false fact1178) (dec_false fact1181) (dec_false fact1182) (dec_true fact1152) (dec_false fact1158) (dec_false fact1183) (dec_true fact1184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow689 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1185, realises689⟩
-- 00001100000000010001001: closed-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness707 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises707 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  Core.mk_realises 4751408 (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_true fact1190) (dec_true fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_true fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow707 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1209, realises707⟩
-- 10001100000000010001001: closed-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness708 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact1210, fact1216, fact1218, fact1220, fact1221, fact1222, fact1219, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1235, fact1214, fact1236, fact1237, fact1233, fact1238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises708 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  Core.mk_realises 4751409 (dec_true fact1210) (dec_false fact1216) (dec_false fact1218) (dec_false fact1220) (dec_true fact1221) (dec_true fact1222) (dec_false fact1219) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231) (dec_false fact1232) (dec_false fact1235) (dec_false fact1214) (dec_true fact1236) (dec_false fact1237) (dec_false fact1233) (dec_true fact1238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow708 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact1239, realises708⟩
-- 00001100000010010001001: closed-extension(open-extension(sum(nat-top-scott, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness720 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1240, fact1241, fact1243, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1267, fact1268, fact1269, fact1265, fact1270, fact1271⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises720 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  Core.mk_realises 4755504 (dec_false fact1240) (dec_false fact1241) (dec_false fact1243) (dec_false fact1247) (dec_true fact1248) (dec_true fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_false fact1260) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_false fact1265) (dec_false fact1270) (dec_true fact1271)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow720 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1272, realises720⟩
-- 10001100000010010001001: closed-extension(open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness721 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1273, fact1282, fact1284, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1306, fact1307, fact1274, fact1280, fact1308, fact1309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises721 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  Core.mk_realises 4755505 (dec_true fact1273) (dec_false fact1282) (dec_false fact1284) (dec_false fact1290) (dec_true fact1291) (dec_true fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_true fact1299) (dec_false fact1300) (dec_false fact1301) (dec_true fact1302) (dec_false fact1303) (dec_false fact1306) (dec_false fact1307) (dec_true fact1274) (dec_false fact1280) (dec_false fact1308) (dec_true fact1309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow721 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1310, realises721⟩
-- 00001110000111000000101: sum(either-or, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness772 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises772 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  Core.mk_realises 5257328 (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_true fact1315) (dec_true fact1316) (dec_true fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_true fact1323) (dec_true fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_true fact1331) (dec_false fact1332) (dec_true fact1333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow772 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1334, realises772⟩
-- 00001000000111100000101: closed-extension(sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness797 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1335, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises797 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  Core.mk_realises 5273616 (dec_false fact1335) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_true fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_true fact1349) (dec_true fact1350) (dec_true fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_true fact1357) (dec_false fact1358) (dec_true fact1359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow797 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1360, realises797⟩
-- 10001000000111100000101: closed-extension(sum(either-or, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness798 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1361, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises798 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  Core.mk_realises 5273617 (dec_true fact1361) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_true fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_true fact1374) (dec_true fact1375) (dec_true fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_true fact1382) (dec_false fact1383) (dec_true fact1384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow798 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1385, realises798⟩
-- 00001110000111100000101: sum(either-or, product(cantor-two-origins, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness799 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises799 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  Core.mk_realises 5273712 (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_true fact1390) (dec_true fact1391) (dec_true fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact1397) (dec_true fact1398) (dec_true fact1399) (dec_true fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_true fact1406) (dec_false fact1407) (dec_true fact1408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow799 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1409, realises799⟩
-- 10001110000111100000101: product(either-or, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness800 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1410, fact1411, fact1412, fact1413, fact515, fact1415, fact1414, fact1416, fact1417, fact1418, fact1419, fact523, fact525, fact527, fact529, fact534, fact536, fact1420, fact1421, fact540, fact542, fact544, fact1422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises800 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  Core.mk_realises 5273713 (dec_true fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact515) (dec_true fact1415) (dec_true fact1414) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_true fact523) (dec_true fact525) (dec_true fact527) (dec_true fact529) (dec_false fact534) (dec_false fact536) (dec_false fact1420) (dec_false fact1421) (dec_false fact540) (dec_true fact542) (dec_false fact544) (dec_true fact1422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow800 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact547, realises800⟩
-- 00001110100111100000101: sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness803 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact573, fact1424, fact1426, fact1428, fact1429, fact1432, fact1433, fact581, fact586, fact588, fact590, fact593, fact596, fact599, fact602, fact606, fact609, fact1435, fact1437, fact614, fact617, fact620, fact1439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises803 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  Core.mk_realises 5273968 (dec_false fact573) (dec_false fact1424) (dec_false fact1426) (dec_false fact1428) (dec_true fact1429) (dec_true fact1432) (dec_true fact1433) (dec_false fact581) (dec_true fact586) (dec_false fact588) (dec_false fact590) (dec_true fact593) (dec_true fact596) (dec_true fact599) (dec_true fact602) (dec_false fact606) (dec_false fact609) (dec_false fact1435) (dec_false fact1437) (dec_false fact614) (dec_true fact617) (dec_false fact620) (dec_true fact1439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow803 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact624, realises803⟩
-- 00001110111111100000101: sum(either-or, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness807 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises807 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  Core.mk_realises 5275504 (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_true fact1444) (dec_true fact1445) (dec_true fact1446) (dec_false fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450) (dec_true fact1451) (dec_true fact1452) (dec_true fact1453) (dec_true fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_true fact1460) (dec_false fact1461) (dec_true fact1462)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow807 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1463, realises807⟩
-- 10001111111111100000101: product(either-or, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness809 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact650, fact1423, fact1425, fact1427, fact584, fact1431, fact1430, fact659, fact585, fact662, fact583, fact592, fact595, fact598, fact601, fact605, fact608, fact1434, fact1436, fact613, fact616, fact619, fact1438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises809 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  Core.mk_realises 5275633 (dec_true fact650) (dec_false fact1423) (dec_false fact1425) (dec_false fact1427) (dec_true fact584) (dec_true fact1431) (dec_true fact1430) (dec_true fact659) (dec_true fact585) (dec_true fact662) (dec_true fact583) (dec_true fact592) (dec_true fact595) (dec_true fact598) (dec_true fact601) (dec_false fact605) (dec_false fact608) (dec_false fact1434) (dec_false fact1436) (dec_false fact613) (dec_true fact616) (dec_false fact619) (dec_true fact1438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow809 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact623, realises809⟩
-- 00000000000111110000101: sum(either-or, product(closed-ray-omega-one, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness863 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises863 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  Core.mk_realises 5306368 (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_true fact1475) (dec_true fact1476) (dec_true fact1477) (dec_true fact1478) (dec_true fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_true fact1484) (dec_false fact1485) (dec_true fact1486)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow863 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1487, realises863⟩
-- 00001000000111110000101: closed-extension(sum(either-or, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness865 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1488, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises865 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  Core.mk_realises 5306384 (dec_false fact1488) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_true fact1500) (dec_true fact1501) (dec_true fact1502) (dec_true fact1503) (dec_true fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_true fact1509) (dec_false fact1510) (dec_true fact1511)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow865 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1512, realises865⟩
-- 10001000000111110000101: closed-extension(sum(either-or, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness866 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1513, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises866 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  Core.mk_realises 5306385 (dec_true fact1513) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_true fact1525) (dec_true fact1526) (dec_true fact1527) (dec_true fact1528) (dec_true fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_true fact1534) (dec_false fact1535) (dec_true fact1536)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow866 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1537, realises866⟩
-- 00000000100111110000101: sum(either-or, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness869 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises869 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  Core.mk_realises 5306624 (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_false fact1547) (dec_false fact1548) (dec_true fact1549) (dec_true fact1550) (dec_true fact1551) (dec_true fact1552) (dec_true fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_true fact1558) (dec_false fact1559) (dec_true fact1560)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow869 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1561, realises869⟩
-- 00001110100111110000101: sum(either-or, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness870 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises870 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  Core.mk_realises 5306736 (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_true fact1566) (dec_true fact1567) (dec_true fact1568) (dec_false fact1569) (dec_true fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true fact1573) (dec_true fact1574) (dec_true fact1575) (dec_true fact1576) (dec_true fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_true fact1582) (dec_false fact1583) (dec_true fact1584)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow870 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1585, realises870⟩
-- 00000000011111110000101: sum(either-or, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness871 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises871 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  Core.mk_realises 5307904 (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595) (dec_true fact1596) (dec_true fact1597) (dec_true fact1598) (dec_true fact1599) (dec_true fact1600) (dec_true fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_true fact1606) (dec_false fact1607) (dec_true fact1608)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow871 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1609, realises871⟩
-- 10000001011111110000101: sum(either-or, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness872 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises872 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  Core.mk_realises 5308033 (dec_true fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_true fact1617) (dec_false fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621) (dec_true fact1622) (dec_true fact1623) (dec_true fact1624) (dec_true fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_true fact1630) (dec_false fact1631) (dec_true fact1632)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow872 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1633, realises872⟩
-- 00001110111111110000101: sum(either-or, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness874 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises874 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  Core.mk_realises 5308272 (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_true fact1638) (dec_true fact1639) (dec_true fact1640) (dec_false fact1641) (dec_true fact1642) (dec_true fact1643) (dec_true fact1644) (dec_true fact1645) (dec_true fact1646) (dec_true fact1647) (dec_true fact1648) (dec_true fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_true fact1654) (dec_false fact1655) (dec_true fact1656)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow874 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1657, realises874⟩
-- 10000001111111110000101: sum(either-or, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness875 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises875 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  Core.mk_realises 5308289 (dec_true fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_true fact1665) (dec_true fact1666) (dec_true fact1667) (dec_true fact1668) (dec_true fact1669) (dec_true fact1670) (dec_true fact1671) (dec_true fact1672) (dec_true fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_true fact1678) (dec_false fact1679) (dec_true fact1680)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow875 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1681, realises875⟩
-- 10001111111111110000101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness876 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared00.fact186, Shared00.fact188, Shared00.fact168, Shared00.fact190, Shared00.fact156, Shared00.fact194, Shared00.fact180, fact658, Shared00.fact173, Shared00.fact130, Shared00.fact140, Shared00.fact153, Shared00.fact144, Shared00.fact169, Shared00.fact148, Shared00.fact141, Shared00.fact157, Shared00.fact201, Shared00.fact158, Shared00.fact155, Shared00.fact163, Shared00.fact175, Shared00.fact137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises876 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  Core.mk_realises 5308401 (dec_true Shared00.fact186) (dec_false Shared00.fact188) (dec_false Shared00.fact168) (dec_false Shared00.fact190) (dec_true Shared00.fact156) (dec_true Shared00.fact194) (dec_true Shared00.fact180) (dec_true fact658) (dec_true Shared00.fact173) (dec_true Shared00.fact130) (dec_true Shared00.fact140) (dec_true Shared00.fact153) (dec_true Shared00.fact144) (dec_true Shared00.fact169) (dec_true Shared00.fact148) (dec_true Shared00.fact141) (dec_false Shared00.fact157) (dec_false Shared00.fact201) (dec_false Shared00.fact158) (dec_false Shared00.fact155) (dec_true Shared00.fact163) (dec_false Shared00.fact175) (dec_true Shared00.fact137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow876 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, Shared00.fact187, realises876⟩
-- 11111111111111111111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1116 : (TopologyByExample.TDSpace Bool) ∧ (T1Space Bool) ∧ (TopologyByExample.KCSpace Bool) ∧ (T2Space Bool) ∧ (TopologyByExample.DSpace Bool) ∧ (TopologyByExample.WellFilteredSpace Bool) ∧ (TopologyByExample.SoberSpace Bool) ∧ (AlexandrovDiscrete Bool) ∧ (TopologyByExample.ScottTopologySpace Bool) ∧ (TopologyByExample.BSpace Bool) ∧ (TopologyByExample.CSpace Bool) ∧ (TopologyByExample.CoreCompactSpace Bool) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (PrespectralSpace Bool) ∧ (TopologyByExample.CoherentSpace Bool) ∧ (TopologicalSpace.NoetherianSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (Finite Bool) ∧ (Countable Bool) ∧ (FirstCountableTopology Bool) ∧ (SecondCountableTopology Bool) ∧ (BaireSpace Bool) := ⟨Shared02.fact117, Shared02.fact8, Shared02.fact114, Shared02.fact7, fact1682, Shared02.fact118, Shared02.fact116, Shared02.fact106, Shared02.fact115, Shared02.fact107, Shared02.fact109, Shared02.fact113, Shared02.fact20, Shared02.fact112, Shared02.fact111, fact1683, Shared02.fact110, Shared02.fact22, Shared02.fact19, fact1684, Shared02.fact35, Shared02.fact34, Shared02.fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1116 : Core.studyRow (Bool) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared02.fact117) (dec_true Shared02.fact8) (dec_true Shared02.fact114) (dec_true Shared02.fact7) (dec_true fact1682) (dec_true Shared02.fact118) (dec_true Shared02.fact116) (dec_true Shared02.fact106) (dec_true Shared02.fact115) (dec_true Shared02.fact107) (dec_true Shared02.fact109) (dec_true Shared02.fact113) (dec_true Shared02.fact20) (dec_true Shared02.fact112) (dec_true Shared02.fact111) (dec_true fact1683) (dec_true Shared02.fact110) (dec_true Shared02.fact22) (dec_true Shared02.fact19) (dec_true fact1684) (dec_true Shared02.fact35) (dec_true Shared02.fact34) (dec_true Shared02.fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared02.fact38, realises1116⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
