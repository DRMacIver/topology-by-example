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
public import TopologyByExample.Spaces.CodedCylinderSpace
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
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Spaces.HalfDisc
import TopologyByExample.Spaces.LambdaConnectedness
import TopologyByExample.Spaces.LambdaCovering
import TopologyByExample.Spaces.LambdaLargeSubspace
public import TopologyByExample.Spaces.LambdaMetacompactness
import TopologyByExample.Spaces.LambdaPaths
public import TopologyByExample.Spaces.LambdaProfile
public import TopologyByExample.Spaces.LambdaPseudocompact
public import TopologyByExample.Spaces.LambdaRemainder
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
Generated witness proof shard 04 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp2 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp12 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp13 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp14 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp15 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp16 := (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp17 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp18 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp19 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp20 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp21 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp22 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp23 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp24 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp25 := ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp26 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp29 := (TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp30 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp33 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp34 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp39 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp40 := (TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp41 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp43 := (TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp45 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp46 := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)
private noncomputable abbrev sp47 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp49 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp50 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp51 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp52 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp53 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp54 := (TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp55 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp56 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp57 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp58 := TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp59 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp61 := (TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp62 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp63 := (TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp64 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp65 := (TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp66 := TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)
private noncomputable abbrev sp67 := (TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp68 := (ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp69 := (TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp70 := TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp71 := TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp72 := TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp73 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev sp74 := OnePoint (TopologyByExample.ErdosSpace)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic36 _ _ _ Shared02.fact1253 («conditional_rule.sum-t-d» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp34)) :=
  propLogic36 _ _ _ Shared02.fact1255 («conditional_rule.sum-t1» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic36 _ _ _ Shared02.fact1250 («conditional_rule.sum-kc-space» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp34)) :=
  propLogic34 _ _ _ Shared01.fact597 («conditional_rule.sum-t2» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp34) :=
  propLogic37 _ _ _ Shared02.fact745 Shared02.fact1247 («conditional_rule.sum-d-space» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic37 _ _ _ Shared02.fact768 Shared02.fact1259 («conditional_rule.sum-well-filtered» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic34 _ _ _ Shared02.fact760 («conditional_rule.sum-sober» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic34 _ _ _ Shared01.fact562 («conditional_rule.sum-alexandrov» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic34 _ _ _ Shared01.fact593 («conditional_rule.sum-scott» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic34 _ _ _ Shared01.fact565 («conditional_rule.sum-b-space» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic34 _ _ _ Shared01.fact564 («conditional_rule.sum-c-space» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic34 _ _ _ Shared02.fact747 («conditional_rule.sum-core-compact» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact12 : ¬(CompactSpace (sp34)) :=
  propLogic34 _ _ _ Shared02.fact731 («conditional_rule.sum-compact» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic34 _ _ _ Shared02.fact746 («conditional_rule.sum-locally-compact» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp34)) :=
  propLogic34 _ _ _ Shared01.fact579 («conditional_rule.sum-compact-open-basis» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic36 _ _ _ Shared02.fact1244 («conditional_rule.sum-coherent» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic34 _ _ _ Shared01.fact591 («conditional_rule.sum-noetherian» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic34 _ _ _ Shared01.fact600 («conditional_rule.sum-zero-dimensional» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact18 : ¬(Finite (sp34)) :=
  propLogic34 _ _ _ Shared01.fact586 («conditional_rule.sum-finite» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact19 : ¬(Countable (sp34)) :=
  propLogic36 _ _ _ Shared02.fact1246 («conditional_rule.sum-countable» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp34)) :=
  propLogic34 _ _ _ Shared02.fact753 («conditional_rule.sum-first-countable» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp34)) :=
  propLogic34 _ _ _ Shared02.fact758 («conditional_rule.sum-second-countable» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : ¬(BaireSpace (sp34)) :=
  propLogic34 _ _ _ Shared02.fact736 («conditional_rule.sum-baire» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact23 : T0Space (sp34) :=
  propLogic37 _ _ _ Shared02.fact764 Shared02.fact1254 («conditional_rule.sum-t0» (X := (sp73)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp59) :=
  propLogic83 _ _ _ Shared03.fact1061 Shared02.fact762 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact25 : T1Space (sp59) :=
  propLogic83 _ _ _ Shared03.fact1036 Shared02.fact726 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic35 _ _ _ Shared02.fact1696 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact27 : ¬(T2Space (sp59)) :=
  propLogic38 _ _ _ Shared01.fact597 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact28 : TopologyByExample.DSpace (sp59) :=
  propLogic83 _ _ _ Shared03.fact1037 Shared02.fact745 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact29 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic83 _ _ _ Shared03.fact1096 Shared02.fact768 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic38 _ _ _ Shared02.fact760 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact31 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic38 _ _ _ Shared01.fact562 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic38 _ _ _ Shared01.fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic38 _ _ _ Shared01.fact565 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic38 _ _ _ Shared01.fact564 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic38 _ _ _ Shared02.fact747 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact36 : ¬(CompactSpace (sp59)) :=
  propLogic38 _ _ _ Shared02.fact731 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact37 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic38 _ _ _ Shared02.fact746 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact38 : ¬(PrespectralSpace (sp59)) :=
  propLogic38 _ _ _ Shared01.fact579 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic35 _ _ _ Shared03.fact1065 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic38 _ _ _ Shared01.fact591 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic38 _ _ _ Shared01.fact600 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact42 : ¬(Finite (sp59)) :=
  propLogic38 _ _ _ Shared01.fact586 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact43 : ¬(Countable (sp59)) :=
  propLogic35 _ _ _ Shared03.fact1074 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact44 : ¬(FirstCountableTopology (sp59)) :=
  propLogic38 _ _ _ Shared02.fact753 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact45 : ¬(SecondCountableTopology (sp59)) :=
  propLogic38 _ _ _ Shared02.fact758 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact46 : ¬(BaireSpace (sp59)) :=
  propLogic38 _ _ _ Shared02.fact736 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact47 : T0Space (sp59) :=
  propLogic83 _ _ _ Shared03.fact1049 Shared02.fact764 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp73)))
private theorem fact48 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic14 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition49 : Nonempty TopologyByExample.Telophase := by
  have h102 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty TopologyByExample.SpecRealSpace := by
  have h104 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := by
  have h103 : Nonempty TopologyByExample.Telophase := condition49
  let : Nonempty TopologyByExample.Telophase := h103
  have h105 : Nonempty TopologyByExample.SpecRealSpace := condition50
  let : Nonempty TopologyByExample.SpecRealSpace := h105
  have h101 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := inferInstance
  exact h101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty (sp34) := by
  have h106 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := condition51
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := h106
  have h100 : Nonempty (sp34) := inferInstance
  exact h100
private theorem fact53 : ¬(T1Space (sp12)) :=
  have _h107 : Nonempty (sp34) := condition52
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact54 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h110 : Nonempty (sp34) := condition52
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact55 : ¬(T2Space (sp12)) :=
  have _h113 : Nonempty (sp34) := condition52
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact56 : TopologyByExample.DSpace (sp12) :=
  propLogic18 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact57 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic18 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact58 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic14 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact59 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic14 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact60 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic14 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic14 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic14 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact63 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic14 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact64 : CompactSpace (sp12) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact65 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic14 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact66 : ¬(PrespectralSpace (sp12)) :=
  propLogic14 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic14 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact68 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic14 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact69 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h142 : Nonempty (sp34) := condition52
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact70 : ¬(Finite (sp12)) :=
  propLogic14 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact71 : ¬(Countable (sp12)) :=
  propLogic14 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact72 : ¬(FirstCountableTopology (sp12)) :=
  propLogic14 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact73 : ¬(SecondCountableTopology (sp12)) :=
  propLogic14 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact74 : ¬(BaireSpace (sp12)) :=
  propLogic14 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact75 : T0Space (sp12) :=
  propLogic18 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact76 : TopologyByExample.TDSpace (sp39) :=
  propLogic18 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty (sp59) := by
  have h160 : Nonempty TopologyByExample.Telophase := condition49
  let : Nonempty TopologyByExample.Telophase := h160
  have h159 : Nonempty (sp59) := inferInstance
  exact h159
private theorem fact78 : ¬(T1Space (sp39)) :=
  have _h161 : Nonempty (sp59) := condition77
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact79 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h164 : Nonempty (sp59) := condition77
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact80 : ¬(T2Space (sp39)) :=
  have _h167 : Nonempty (sp59) := condition77
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact81 : TopologyByExample.DSpace (sp39) :=
  propLogic18 _ _ fact28 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact82 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic18 _ _ fact29 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact83 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic14 _ _ fact30 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact84 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic14 _ _ fact31 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact85 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic14 _ _ fact32 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact86 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic14 _ _ fact33 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact87 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic14 _ _ fact34 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact88 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic14 _ _ fact35 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact89 : CompactSpace (sp39) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact90 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic14 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact91 : ¬(PrespectralSpace (sp39)) :=
  propLogic14 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact92 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic14 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact93 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic14 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact94 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h196 : Nonempty (sp59) := condition77
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact95 : ¬(Finite (sp39)) :=
  propLogic14 _ _ fact42 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact96 : ¬(Countable (sp39)) :=
  propLogic14 _ _ fact43 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact97 : ¬(FirstCountableTopology (sp39)) :=
  propLogic14 _ _ fact44 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact98 : ¬(SecondCountableTopology (sp39)) :=
  propLogic14 _ _ fact45 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact99 : ¬(BaireSpace (sp39)) :=
  propLogic14 _ _ fact46 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact100 : T0Space (sp39) :=
  propLogic18 _ _ fact47 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact101 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
private theorem fact102 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact101 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact103 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact104 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact105 : TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact106 : TopologyByExample.TDSpace (sp43) :=
  propLogic37 _ _ _ fact105 Shared03.fact858 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact107 : ¬(T1Space (sp43)) :=
  propLogic36 _ _ _ Shared03.fact860 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact108 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic36 _ _ _ Shared03.fact852 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact109 : ¬(T2Space (sp43)) :=
  propLogic36 _ _ _ Shared03.fact861 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact110 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic36 _ _ _ Shared03.fact849 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic36 _ _ _ Shared03.fact862 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact112 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic36 _ _ _ Shared03.fact857 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact102 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact114 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
private theorem fact115 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact116 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact117 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic49 _ _ _ fact113 fact116 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact118 : ¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space) :=
  propLogic3 _ _ _ fact104 fact117 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact119 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic34 _ _ _ fact118 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact120 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ _ fact105 fact118 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact121 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic34 _ _ _ fact120 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact122 : ¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ _ fact105 fact118 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact123 : ¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact124 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic34 _ _ _ fact123 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact125 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic34 _ _ _ fact122 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact126 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact127 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ _ fact103 fact126 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact128 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ _ fact127 fact126 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact129 : TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact128 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact130 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic37 _ _ _ fact129 Shared03.fact847 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact131 : CompactSpace (sp43) :=
  propLogic37 _ _ _ fact113 Shared03.fact845 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact132 : LocallyCompactSpace (sp43) :=
  propLogic37 _ _ _ fact128 Shared03.fact853 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact133 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact134 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact135 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
private theorem fact136 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic138 _ _ _ _ fact134 fact103 fact135 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact137 : PrespectralSpace TopologyByExample.FortTwoToC.Space :=
  propLogic17 _ _ _ fact136 fact128 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact138 : PrespectralSpace (sp43) :=
  propLogic37 _ _ _ fact137 Shared03.fact846 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact139 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic36 _ _ _ Shared03.fact844 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact140 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact103 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact141 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic31 _ _ _ fact140 fact116 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact142 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic34 _ _ _ fact141 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact143 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic36 _ _ _ Shared03.fact863 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact144 : ¬(Finite (sp43)) :=
  propLogic34 _ _ _ fact116 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact145 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact102 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact146 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact147 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic139 _ _ _ _ fact113 fact103 fact114 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
private theorem fact148 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic53 _ _ _ _ fact103 fact146 fact147 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact149 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact150 : ¬(Countable (sp43)) :=
  propLogic34 _ _ _ fact149 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact151 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic140 _ _ _ _ fact113 fact104 fact147 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact152 : ¬(FirstCountableTopology (sp43)) :=
  propLogic34 _ _ _ fact151 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact153 : ¬(SecondCountableTopology (sp43)) :=
  propLogic34 _ _ _ fact115 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact154 : ¬(BaireSpace (sp43)) :=
  propLogic36 _ _ _ Shared03.fact842 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact155 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact156 : T0Space (sp43) :=
  propLogic37 _ _ _ fact155 Shared03.fact859 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact157 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic35 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact158 : ¬(T1Space (sp56)) :=
  propLogic35 _ _ _ Shared03.fact950 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact159 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic35 _ _ _ Shared02.fact1249 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact160 : ¬(T2Space (sp56)) :=
  propLogic38 _ _ _ Shared01.fact597 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact161 : TopologyByExample.DSpace (sp56) :=
  propLogic83 _ _ _ Shared03.fact937 Shared02.fact745 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact162 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic83 _ _ _ Shared03.fact877 Shared02.fact768 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact163 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact760 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact164 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic38 _ _ _ Shared01.fact562 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact165 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic38 _ _ _ Shared01.fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact166 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic38 _ _ _ Shared01.fact565 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact167 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic38 _ _ _ Shared01.fact564 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact168 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact747 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact169 : ¬(CompactSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact731 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact170 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact746 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact171 : ¬(PrespectralSpace (sp56)) :=
  propLogic38 _ _ _ Shared01.fact579 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact172 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic83 _ _ _ Shared02.fact1342 Shared02.fact744 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact173 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic38 _ _ _ Shared01.fact591 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact174 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic38 _ _ _ Shared01.fact600 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact175 : ¬(Finite (sp56)) :=
  propLogic38 _ _ _ Shared01.fact586 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact176 : ¬(Countable (sp56)) :=
  propLogic35 _ _ _ Shared03.fact935 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact177 : ¬(FirstCountableTopology (sp56)) :=
  propLogic38 _ _ _ Shared02.fact753 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact178 : ¬(SecondCountableTopology (sp56)) :=
  propLogic38 _ _ _ Shared02.fact758 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact179 : ¬(BaireSpace (sp56)) :=
  propLogic38 _ _ _ Shared02.fact736 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact180 : T0Space (sp56) :=
  propLogic83 _ _ _ Shared03.fact914 Shared02.fact764 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp73)))
private theorem fact181 : TopologyByExample.TDSpace (sp47) :=
  propLogic66 _ _ _ Shared03.fact1608 Shared02.fact763 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact182 : ¬(T1Space (sp47)) :=
  propLogic12 _ _ _ Shared02.fact766 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact183 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp60)) :=
  propLogic23 _ _ Shared02.fact766 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp60)))
private theorem fact184 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic2 _ _ fact183 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp60)))
private theorem fact185 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic12 _ _ _ fact184 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact186 : CompactSpace (sp60) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact187 : ¬(TopologyByExample.ScatteredSpace (sp73)) :=
  propLogic3 _ _ _ Shared02.fact764 Shared02.fact760 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (sp73)))
private theorem fact188 : ¬(TopologyByExample.ScatteredSpace (sp60)) :=
  propLogic27 _ _ fact187 («conditional_rule.open-extension-scattered» (X := (sp73)))
private theorem fact189 : ¬(T2Space (sp60)) :=
  propLogic108 _ _ _ _ fact186 Shared02.fact749 fact188 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (sp60)))
private theorem fact190 : ¬(T2Space (sp47)) :=
  propLogic12 _ _ _ fact189 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact191 : TopologyByExample.DSpace (sp47) :=
  propLogic66 _ _ _ Shared03.fact1605 Shared02.fact750 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact192 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic66 _ _ _ Shared02.fact931 Shared02.fact769 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact193 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic12 _ _ _ Shared02.fact761 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact194 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic27 _ _ Shared01.fact562 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact195 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic12 _ _ _ fact194 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact196 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic27 _ _ Shared01.fact593 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact197 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic12 _ _ _ fact196 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact198 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic27 _ _ Shared01.fact565 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact199 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic12 _ _ _ fact198 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact200 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic27 _ _ Shared01.fact564 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact201 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic12 _ _ _ fact200 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact202 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic12 _ _ _ Shared02.fact748 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact203 : ¬(CompactSpace (sp47)) :=
  propLogic19 _ _ _ Shared02.fact353 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact204 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic12 _ _ _ Shared02.fact755 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact205 : ¬(PrespectralSpace (sp60)) :=
  propLogic27 _ _ Shared01.fact579 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact206 : ¬(PrespectralSpace (sp47)) :=
  propLogic12 _ _ _ fact205 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact207 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic29 _ _ Shared02.fact744 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact208 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic66 _ _ _ Shared02.fact922 fact207 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact209 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic27 _ _ Shared01.fact591 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact210 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic12 _ _ _ fact209 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact211 : LocallyConnectedSpace (sp73) :=
  propLogic0 _ _ Shared02.fact724 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp73)))
private theorem fact212 : LocallyConnectedSpace (sp60) :=
  propLogic29 _ _ fact211 («conditional_rule.open-extension-locally-connected» (X := (sp73)))
private theorem fact213 : TopologyByExample.TotallyPathDisconnectedSpace (sp73) :=
  propLogic46 _ _ _ Shared02.fact725 Shared02.fact726 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (sp73)))
private theorem fact214 : ¬(LocallyPathConnectedSpace (sp73)) :=
  propLogic7 _ _ _ fact213 Shared02.fact734 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (sp73)))
private theorem fact215 : ¬(LocallyPathConnectedSpace (sp60)) :=
  propLogic27 _ _ fact214 («conditional_rule.open-extension-locally-path-connected» (X := (sp73)))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic43 _ _ _ fact212 fact215 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (sp60)))
private theorem fact217 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic12 _ _ _ fact216 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact218 : ¬(Finite (sp60)) :=
  propLogic27 _ _ Shared01.fact586 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact219 : ¬(Finite (sp47)) :=
  propLogic12 _ _ _ fact218 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact220 : ¬(Countable (sp47)) :=
  propLogic19 _ _ _ Shared02.fact375 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact221 : ¬(FirstCountableTopology (sp47)) :=
  propLogic12 _ _ _ Shared02.fact754 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact222 : ¬(SecondCountableTopology (sp47)) :=
  propLogic12 _ _ _ Shared02.fact759 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact223 : ¬(BaireSpace (sp47)) :=
  propLogic12 _ _ _ Shared02.fact737 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact224 : T0Space (sp47) :=
  propLogic66 _ _ _ Shared03.fact1612 Shared02.fact765 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp60)))
private theorem fact225 : TopologyByExample.TDSpace (sp68) :=
  propLogic66 _ _ _ Shared03.fact1608 Shared02.fact762 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact226 : T1Space (sp68) :=
  propLogic66 _ _ _ Shared02.fact930 Shared02.fact726 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact227 : TopologyByExample.KCSpace (sp68) :=
  propLogic66 _ _ _ Shared02.fact921 Shared02.fact767 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact228 : ¬(T2Space (sp68)) :=
  propLogic12 _ _ _ Shared01.fact597 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact229 : TopologyByExample.DSpace (sp68) :=
  propLogic66 _ _ _ Shared03.fact1605 Shared02.fact745 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact230 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic66 _ _ _ Shared02.fact931 Shared02.fact768 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact231 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic12 _ _ _ Shared02.fact760 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact232 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic12 _ _ _ Shared01.fact562 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact233 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic12 _ _ _ Shared01.fact593 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact234 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic12 _ _ _ Shared01.fact565 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact235 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic12 _ _ _ Shared01.fact564 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact236 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic12 _ _ _ Shared02.fact747 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact237 : ¬(CompactSpace (sp68)) :=
  propLogic12 _ _ _ Shared02.fact731 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact238 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic12 _ _ _ Shared02.fact746 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact239 : ¬(PrespectralSpace (sp68)) :=
  propLogic12 _ _ _ Shared01.fact579 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact240 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic66 _ _ _ Shared02.fact922 Shared02.fact744 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact241 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic12 _ _ _ Shared01.fact591 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact242 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic12 _ _ _ Shared01.fact600 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact243 : ¬(Finite (sp68)) :=
  propLogic12 _ _ _ Shared01.fact586 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact244 : ¬(Countable (sp68)) :=
  propLogic19 _ _ _ Shared02.fact375 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact245 : ¬(FirstCountableTopology (sp68)) :=
  propLogic12 _ _ _ Shared02.fact753 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact246 : ¬(SecondCountableTopology (sp68)) :=
  propLogic12 _ _ _ Shared02.fact758 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact247 : ¬(BaireSpace (sp68)) :=
  propLogic12 _ _ _ Shared02.fact736 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact248 : T0Space (sp68) :=
  propLogic66 _ _ _ Shared03.fact1612 Shared02.fact764 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp73)))
private theorem fact249 : TopologyByExample.TDSpace (sp69) :=
  propLogic66 _ _ _ Shared00.fact411 Shared03.fact1587 («conditional_rule.sum-t-d» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact250 : T1Space (sp69) :=
  propLogic66 _ _ _ Shared03.fact1563 Shared03.fact1561 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact251 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic12 _ _ _ Shared03.fact1576 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact252 : ¬(T2Space (sp69)) :=
  propLogic12 _ _ _ Shared01.fact686 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact253 : TopologyByExample.DSpace (sp69) :=
  propLogic66 _ _ _ Shared00.fact403 Shared03.fact1562 («conditional_rule.sum-d-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact254 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic66 _ _ _ Shared00.fact414 Shared03.fact1597 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact255 : TopologyByExample.SoberSpace (sp69) :=
  propLogic66 _ _ _ Shared03.fact1553 Shared01.fact683 («conditional_rule.sum-sober» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact256 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic19 _ _ _ Shared00.fact385 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact257 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic19 _ _ _ Shared00.fact412 («conditional_rule.sum-scott» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact258 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic19 _ _ _ Shared00.fact388 («conditional_rule.sum-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact259 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic19 _ _ _ Shared00.fact397 («conditional_rule.sum-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact260 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact1554 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact261 : ¬(CompactSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact1567 («conditional_rule.sum-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact262 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact1531 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact263 : ¬(PrespectralSpace (sp69)) :=
  propLogic19 _ _ _ Shared00.fact387 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact264 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic66 _ _ _ Shared00.fact398 Shared03.fact1543 («conditional_rule.sum-coherent» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact265 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact1579 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact266 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact1520 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact267 : ¬(Finite (sp69)) :=
  propLogic19 _ _ _ Shared03.fact1568 («conditional_rule.sum-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact268 : ¬(Countable (sp69)) :=
  propLogic19 _ _ _ Shared03.fact1557 («conditional_rule.sum-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact269 : ¬(FirstCountableTopology (sp69)) :=
  propLogic12 _ _ _ Shared01.fact646 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact270 : ¬(SecondCountableTopology (sp69)) :=
  propLogic12 _ _ _ Shared01.fact682 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact271 : ¬(BaireSpace (sp69)) :=
  propLogic19 _ _ _ Shared03.fact1538 («conditional_rule.sum-baire» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact272 : T0Space (sp69) :=
  propLogic66 _ _ _ Shared03.fact1592 Shared03.fact1591 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact273 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic14 _ _ fact157 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition274 : Nonempty (sp56) := by
  have h550 : Nonempty TopologyByExample.SpecRealSpace := condition50
  let : Nonempty TopologyByExample.SpecRealSpace := h550
  have h549 : Nonempty (sp56) := inferInstance
  exact h549
private theorem fact275 : ¬(T1Space (sp36)) :=
  have _h551 : Nonempty (sp56) := condition274
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact276 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h554 : Nonempty (sp56) := condition274
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact277 : ¬(T2Space (sp36)) :=
  have _h557 : Nonempty (sp56) := condition274
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact278 : TopologyByExample.DSpace (sp36) :=
  propLogic18 _ _ fact161 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact279 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic18 _ _ fact162 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact280 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic14 _ _ fact163 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact281 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic14 _ _ fact164 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact282 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic14 _ _ fact165 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact283 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic14 _ _ fact166 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact284 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic14 _ _ fact167 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact285 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic14 _ _ fact168 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact286 : CompactSpace (sp36) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact287 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic14 _ _ fact170 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact288 : ¬(PrespectralSpace (sp36)) :=
  propLogic14 _ _ fact171 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact289 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic18 _ _ fact172 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact290 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic14 _ _ fact173 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact291 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h586 : Nonempty (sp56) := condition274
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact292 : ¬(Finite (sp36)) :=
  propLogic14 _ _ fact175 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact293 : ¬(Countable (sp36)) :=
  propLogic14 _ _ fact176 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact294 : ¬(FirstCountableTopology (sp36)) :=
  propLogic14 _ _ fact177 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact295 : ¬(SecondCountableTopology (sp36)) :=
  propLogic14 _ _ fact178 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact296 : ¬(BaireSpace (sp36)) :=
  propLogic14 _ _ fact179 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact297 : T0Space (sp36) :=
  propLogic18 _ _ fact180 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact298 : TopologyByExample.TDSpace (sp49) :=
  propLogic18 _ _ fact225 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition299 : Nonempty ℝ := by
  have h605 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h605
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition300 : Nonempty (ℝ × ℝ) := by
  have h606 : Nonempty ℝ := condition299
  let : Nonempty ℝ := h606
  have h607 : Nonempty ℝ := condition299
  let : Nonempty ℝ := h607
  have h604 : Nonempty (ℝ × ℝ) := inferInstance
  exact h604
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition301 : Nonempty (sp68) := by
  have h608 : Nonempty (ℝ × ℝ) := condition300
  let : Nonempty (ℝ × ℝ) := h608
  have h603 : Nonempty (sp68) := inferInstance
  exact h603
private theorem fact302 : ¬(T1Space (sp49)) :=
  have _h609 : Nonempty (sp68) := condition301
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact303 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h612 : Nonempty (sp68) := condition301
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact304 : ¬(T2Space (sp49)) :=
  have _h615 : Nonempty (sp68) := condition301
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact305 : TopologyByExample.DSpace (sp49) :=
  propLogic18 _ _ fact229 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact306 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic18 _ _ fact230 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact307 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic14 _ _ fact231 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact308 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic14 _ _ fact232 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact309 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic14 _ _ fact233 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact310 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic14 _ _ fact234 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact311 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic14 _ _ fact235 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact312 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic14 _ _ fact236 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact313 : CompactSpace (sp49) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact314 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic14 _ _ fact238 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact315 : ¬(PrespectralSpace (sp49)) :=
  propLogic14 _ _ fact239 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact316 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic18 _ _ fact240 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact317 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic14 _ _ fact241 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact318 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h644 : Nonempty (sp68) := condition301
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact319 : ¬(Finite (sp49)) :=
  propLogic14 _ _ fact243 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact320 : ¬(Countable (sp49)) :=
  propLogic14 _ _ fact244 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact321 : ¬(FirstCountableTopology (sp49)) :=
  propLogic14 _ _ fact245 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact322 : ¬(SecondCountableTopology (sp49)) :=
  propLogic14 _ _ fact246 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact323 : ¬(BaireSpace (sp49)) :=
  propLogic14 _ _ fact247 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact324 : T0Space (sp49) :=
  propLogic18 _ _ fact248 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact325 : TopologyByExample.SoberSpace (sp74) :=
  propLogic105 _ _ _ _ _ _ _ _ _ _ Shared03.fact1545 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact326 : TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (sp74)) :=
  propLogic66 _ _ _ Shared01.fact683 fact325 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp74)))
private theorem fact327 : TopologyByExample.KCSpace (sp74) :=
  propLogic137 _ _ _ _ _ _ _ _ _ _ Shared03.fact1545 Shared00.fact405 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact328 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic36 _ _ _ Shared00.fact1132 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact329 : ¬(T1Space (sp23)) :=
  propLogic34 _ _ _ Shared03.fact594 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact330 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic34 _ _ _ Shared03.fact574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact331 : ¬(T2Space (sp23)) :=
  propLogic34 _ _ _ Shared03.fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact332 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic36 _ _ _ Shared00.fact1118 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact333 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic36 _ _ _ Shared00.fact1137 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact334 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic36 _ _ _ Shared00.fact1131 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact335 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic36 _ _ _ Shared00.fact1102 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact336 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic36 _ _ _ Shared00.fact1126 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact337 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic36 _ _ _ Shared00.fact1105 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact338 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic36 _ _ _ Shared00.fact1108 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact339 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic37 _ _ _ Shared03.fact559 Shared00.fact1115 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact340 : CompactSpace (sp23) :=
  propLogic37 _ _ _ Shared03.fact550 Shared00.fact1112 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact341 : LocallyCompactSpace (sp23) :=
  propLogic37 _ _ _ Shared03.fact575 Shared00.fact1124 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact342 : PrespectralSpace (sp23) :=
  propLogic37 _ _ _ Shared03.fact554 Shared00.fact1114 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact343 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic37 _ _ _ Shared03.fact547 Shared00.fact1110 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact344 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic34 _ _ _ Shared03.fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact345 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic34 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact346 : ¬(Finite (sp23)) :=
  propLogic34 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact347 : ¬(Countable (sp23)) :=
  propLogic34 _ _ _ Shared03.fact561 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact348 : ¬(FirstCountableTopology (sp23)) :=
  propLogic36 _ _ _ Shared00.fact1121 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact349 : ¬(SecondCountableTopology (sp23)) :=
  propLogic34 _ _ _ Shared03.fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact350 : ¬(BaireSpace (sp23)) :=
  propLogic36 _ _ _ Shared00.fact1107 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact351 : T0Space (sp23) :=
  propLogic37 _ _ _ Shared03.fact593 Shared00.fact1133 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact352 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic36 _ _ _ Shared03.fact948 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact353 : ¬(T1Space (sp41)) :=
  propLogic34 _ _ _ Shared03.fact594 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact354 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic34 _ _ _ Shared03.fact574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact355 : ¬(T2Space (sp41)) :=
  propLogic34 _ _ _ Shared03.fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact356 : TopologyByExample.DSpace (sp41) :=
  propLogic37 _ _ _ Shared03.fact562 Shared03.fact938 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact357 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic36 _ _ _ Shared03.fact954 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact358 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic36 _ _ _ Shared03.fact947 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact359 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic36 _ _ _ Shared03.fact925 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact360 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic36 _ _ _ Shared03.fact944 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact361 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic36 _ _ _ Shared03.fact926 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact362 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic36 _ _ _ Shared03.fact928 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact363 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic37 _ _ _ Shared03.fact559 Shared03.fact934 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact364 : CompactSpace (sp41) :=
  propLogic37 _ _ _ Shared03.fact550 Shared03.fact932 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact365 : LocallyCompactSpace (sp41) :=
  propLogic37 _ _ _ Shared03.fact575 Shared03.fact943 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact366 : PrespectralSpace (sp41) :=
  propLogic37 _ _ _ Shared03.fact554 Shared03.fact933 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact367 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic37 _ _ _ Shared03.fact547 Shared03.fact930 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact368 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic34 _ _ _ Shared03.fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact369 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic34 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact370 : ¬(Finite (sp41)) :=
  propLogic34 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact371 : ¬(Countable (sp41)) :=
  propLogic34 _ _ _ Shared03.fact561 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact372 : ¬(FirstCountableTopology (sp41)) :=
  propLogic36 _ _ _ Shared03.fact940 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact373 : ¬(SecondCountableTopology (sp41)) :=
  propLogic34 _ _ _ Shared03.fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact374 : ¬(BaireSpace (sp41)) :=
  propLogic36 _ _ _ Shared03.fact927 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact375 : T0Space (sp41) :=
  propLogic37 _ _ _ Shared03.fact593 Shared03.fact949 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact376 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact377 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact376 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact378 : TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact377 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact379 : TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact376 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact380 : TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact377 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact381 : TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact379 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact382 : TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact376 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact383 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
private theorem fact384 : ¬(DiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic23 _ _ fact383 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact385 : ¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ _ fact377 fact384 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact386 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic7 _ _ _ fact378 fact385 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact387 : ¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic7 _ _ _ fact378 fact385 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact388 : ¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact387 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact389 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition390 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := by
  have h785 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  exact h785
private theorem fact391 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h786 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := condition390
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact392 : ¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic44 _ _ _ fact381 fact391 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact393 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic33 _ _ _ fact382 fact392 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact394 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ _ fact376 fact383 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact395 : ¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact392 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact396 : TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact379 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact397 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic23 _ _ fact394 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact398 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact399 : ¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic23 _ _ fact383 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact400 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
private theorem fact401 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic23 _ _ fact400 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact402 : ¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact403 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
private theorem fact404 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact403 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact405 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact404 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact406 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact407 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact377 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact408 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic36 _ _ _ Shared03.fact345 («conditional_rule.sum-t-d» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact409 : ¬(T1Space (sp24)) :=
  propLogic36 _ _ _ Shared02.fact1180 («conditional_rule.sum-t1» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact410 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic36 _ _ _ Shared02.fact1169 («conditional_rule.sum-kc-space» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact411 : ¬(T2Space (sp24)) :=
  propLogic34 _ _ _ Shared01.fact597 («conditional_rule.sum-t2» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact412 : TopologyByExample.DSpace (sp24) :=
  propLogic37 _ _ _ Shared02.fact745 Shared02.fact1161 («conditional_rule.sum-d-space» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact413 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic37 _ _ _ Shared02.fact768 Shared02.fact1184 («conditional_rule.sum-well-filtered» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact414 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic34 _ _ _ Shared02.fact760 («conditional_rule.sum-sober» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact415 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic34 _ _ _ Shared01.fact562 («conditional_rule.sum-alexandrov» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact416 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic34 _ _ _ Shared01.fact593 («conditional_rule.sum-scott» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact417 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic34 _ _ _ Shared01.fact565 («conditional_rule.sum-b-space» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact418 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic34 _ _ _ Shared01.fact564 («conditional_rule.sum-c-space» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact419 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic34 _ _ _ Shared02.fact747 («conditional_rule.sum-core-compact» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact420 : ¬(CompactSpace (sp24)) :=
  propLogic34 _ _ _ Shared02.fact731 («conditional_rule.sum-compact» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact421 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic34 _ _ _ Shared02.fact746 («conditional_rule.sum-locally-compact» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact422 : ¬(PrespectralSpace (sp24)) :=
  propLogic34 _ _ _ Shared01.fact579 («conditional_rule.sum-compact-open-basis» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact423 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic36 _ _ _ Shared03.fact281 («conditional_rule.sum-coherent» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact424 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic34 _ _ _ Shared01.fact591 («conditional_rule.sum-noetherian» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact425 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic34 _ _ _ Shared01.fact600 («conditional_rule.sum-zero-dimensional» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact426 : ¬(Finite (sp24)) :=
  propLogic34 _ _ _ Shared01.fact586 («conditional_rule.sum-finite» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact427 : Countable (sp24) :=
  propLogic37 _ _ _ Shared02.fact725 Shared03.fact306 («conditional_rule.sum-countable» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact428 : ¬(FirstCountableTopology (sp24)) :=
  propLogic34 _ _ _ Shared02.fact753 («conditional_rule.sum-first-countable» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact429 : ¬(SecondCountableTopology (sp24)) :=
  propLogic34 _ _ _ Shared02.fact758 («conditional_rule.sum-second-countable» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact430 : ¬(BaireSpace (sp24)) :=
  propLogic34 _ _ _ Shared02.fact736 («conditional_rule.sum-baire» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact431 : T0Space (sp24) :=
  propLogic37 _ _ _ Shared02.fact764 Shared03.fact350 («conditional_rule.sum-t0» (X := (sp73)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact432 : TopologyByExample.TDSpace (sp55) :=
  propLogic83 _ _ _ Shared03.fact1609 Shared02.fact762 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact433 : ¬(T1Space (sp55)) :=
  propLogic35 _ _ _ Shared03.fact1618 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact434 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic35 _ _ _ Shared02.fact1195 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact435 : ¬(T2Space (sp55)) :=
  propLogic38 _ _ _ Shared01.fact597 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact436 : TopologyByExample.DSpace (sp55) :=
  propLogic83 _ _ _ Shared03.fact769 Shared02.fact745 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact437 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic83 _ _ _ Shared02.fact1183 Shared02.fact768 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact438 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic38 _ _ _ Shared02.fact760 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact439 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic38 _ _ _ Shared01.fact562 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact440 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic38 _ _ _ Shared01.fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact441 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic38 _ _ _ Shared01.fact565 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact442 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic38 _ _ _ Shared01.fact564 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact443 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic38 _ _ _ Shared02.fact747 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact444 : ¬(CompactSpace (sp55)) :=
  propLogic38 _ _ _ Shared02.fact731 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact445 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic38 _ _ _ Shared02.fact746 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact446 : ¬(PrespectralSpace (sp55)) :=
  propLogic38 _ _ _ Shared01.fact579 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact447 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic35 _ _ _ Shared03.fact279 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact448 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic38 _ _ _ Shared01.fact591 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact449 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic38 _ _ _ Shared01.fact600 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact450 : ¬(Finite (sp55)) :=
  propLogic38 _ _ _ Shared01.fact586 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact451 : Countable (sp55) :=
  propLogic83 _ _ _ Shared03.fact305 Shared02.fact725 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact452 : ¬(FirstCountableTopology (sp55)) :=
  propLogic38 _ _ _ Shared02.fact753 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact453 : ¬(SecondCountableTopology (sp55)) :=
  propLogic38 _ _ _ Shared02.fact758 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact454 : ¬(BaireSpace (sp55)) :=
  propLogic38 _ _ _ Shared02.fact736 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact455 : T0Space (sp55) :=
  propLogic83 _ _ _ Shared03.fact349 Shared02.fact764 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp73)))
private theorem fact456 : TopologyByExample.TDSpace (sp54) :=
  propLogic83 _ _ _ Shared03.fact1821 Shared02.fact762 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact457 : T1Space (sp54) :=
  propLogic83 _ _ _ Shared03.fact1817 Shared02.fact726 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact458 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic35 _ _ _ Shared03.fact1835 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact459 : ¬(T2Space (sp54)) :=
  propLogic38 _ _ _ Shared01.fact597 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact460 : TopologyByExample.DSpace (sp54) :=
  propLogic83 _ _ _ Shared03.fact1833 Shared02.fact745 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact461 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic83 _ _ _ Shared03.fact1842 Shared02.fact768 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact462 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic38 _ _ _ Shared02.fact760 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact463 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic38 _ _ _ Shared01.fact562 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact464 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic38 _ _ _ Shared01.fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact465 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic38 _ _ _ Shared01.fact565 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact466 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic38 _ _ _ Shared01.fact564 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact467 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic38 _ _ _ Shared02.fact747 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact468 : ¬(CompactSpace (sp54)) :=
  propLogic38 _ _ _ Shared02.fact731 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact469 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic38 _ _ _ Shared02.fact746 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact470 : ¬(PrespectralSpace (sp54)) :=
  propLogic38 _ _ _ Shared01.fact579 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact471 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic35 _ _ _ Shared03.fact1826 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact472 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic38 _ _ _ Shared01.fact591 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact473 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic38 _ _ _ Shared01.fact600 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact474 : ¬(Finite (sp54)) :=
  propLogic38 _ _ _ Shared01.fact586 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact475 : Countable (sp54) :=
  propLogic83 _ _ _ Shared03.fact1832 Shared02.fact725 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact476 : ¬(FirstCountableTopology (sp54)) :=
  propLogic38 _ _ _ Shared02.fact753 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact477 : ¬(SecondCountableTopology (sp54)) :=
  propLogic38 _ _ _ Shared02.fact758 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact478 : ¬(BaireSpace (sp54)) :=
  propLogic38 _ _ _ Shared02.fact736 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact479 : T0Space (sp54) :=
  propLogic83 _ _ _ Shared03.fact1839 Shared02.fact764 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp73)))
private theorem fact480 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic14 _ _ fact408 («conditional_rule.open-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition481 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h961 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h961
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition482 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h963 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h963
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition483 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h962 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  let : Nonempty TopologyByExample.PosetTwoZeros := h962
  have h964 : Nonempty TopologyByExample.NatTopScottSpace := condition482
  let : Nonempty TopologyByExample.NatTopScottSpace := h964
  have h960 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h960
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition484 : Nonempty (sp24) := by
  have h965 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition483
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h965
  have h959 : Nonempty (sp24) := inferInstance
  exact h959
private theorem fact485 : ¬(T1Space (sp7)) :=
  have _h966 : Nonempty (sp24) := condition484
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp24)))
private theorem fact486 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h969 : Nonempty (sp24) := condition484
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp24)))
private theorem fact487 : ¬(T2Space (sp7)) :=
  have _h972 : Nonempty (sp24) := condition484
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp24)))
private theorem fact488 : TopologyByExample.DSpace (sp7) :=
  propLogic18 _ _ fact412 («conditional_rule.open-extension-d-space» (X := (sp24)))
private theorem fact489 : TopologyByExample.WellFilteredSpace (sp7) :=
  propLogic18 _ _ fact413 («conditional_rule.open-extension-well-filtered» (X := (sp24)))
private theorem fact490 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic14 _ _ fact414 («conditional_rule.open-extension-sober» (X := (sp24)))
private theorem fact491 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic14 _ _ fact415 («conditional_rule.open-extension-alexandrov» (X := (sp24)))
private theorem fact492 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic14 _ _ fact416 («conditional_rule.open-extension-scott» (X := (sp24)))
private theorem fact493 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic14 _ _ fact417 («conditional_rule.open-extension-b-space» (X := (sp24)))
private theorem fact494 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic14 _ _ fact418 («conditional_rule.open-extension-c-space» (X := (sp24)))
private theorem fact495 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic14 _ _ fact419 («conditional_rule.open-extension-core-compact» (X := (sp24)))
private theorem fact496 : CompactSpace (sp7) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp24)))
private theorem fact497 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic14 _ _ fact421 («conditional_rule.open-extension-locally-compact» (X := (sp24)))
private theorem fact498 : ¬(PrespectralSpace (sp7)) :=
  propLogic14 _ _ fact422 («conditional_rule.open-extension-compact-open-basis» (X := (sp24)))
private theorem fact499 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic14 _ _ fact423 («conditional_rule.open-extension-coherent» (X := (sp24)))
private theorem fact500 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic14 _ _ fact424 («conditional_rule.open-extension-noetherian» (X := (sp24)))
private theorem fact501 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1001 : Nonempty (sp24) := condition484
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact502 : ¬(Finite (sp7)) :=
  propLogic14 _ _ fact426 («conditional_rule.open-extension-finite» (X := (sp24)))
private theorem fact503 : Countable (sp7) :=
  propLogic18 _ _ fact427 («conditional_rule.open-extension-countable» (X := (sp24)))
private theorem fact504 : ¬(FirstCountableTopology (sp7)) :=
  propLogic14 _ _ fact428 («conditional_rule.open-extension-first-countable» (X := (sp24)))
private theorem fact505 : ¬(SecondCountableTopology (sp7)) :=
  propLogic14 _ _ fact429 («conditional_rule.open-extension-second-countable» (X := (sp24)))
private theorem fact506 : ¬(BaireSpace (sp7)) :=
  propLogic14 _ _ fact430 («conditional_rule.open-extension-baire» (X := (sp24)))
private theorem fact507 : T0Space (sp7) :=
  propLogic18 _ _ fact431 («conditional_rule.open-extension-t0» (X := (sp24)))
private theorem fact508 : TopologyByExample.TDSpace (sp35) :=
  propLogic18 _ _ fact432 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition509 : Nonempty (sp55) := by
  have h1019 : Nonempty TopologyByExample.PosetTwoZeros := condition481
  let : Nonempty TopologyByExample.PosetTwoZeros := h1019
  have h1018 : Nonempty (sp55) := inferInstance
  exact h1018
private theorem fact510 : ¬(T1Space (sp35)) :=
  have _h1020 : Nonempty (sp55) := condition509
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact511 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1023 : Nonempty (sp55) := condition509
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact512 : ¬(T2Space (sp35)) :=
  have _h1026 : Nonempty (sp55) := condition509
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact513 : TopologyByExample.DSpace (sp35) :=
  propLogic18 _ _ fact436 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact514 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic18 _ _ fact437 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact515 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic14 _ _ fact438 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact516 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic14 _ _ fact439 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact517 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic14 _ _ fact440 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact518 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic14 _ _ fact441 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact519 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic14 _ _ fact442 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact520 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic14 _ _ fact443 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact521 : CompactSpace (sp35) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact522 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic14 _ _ fact445 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact523 : ¬(PrespectralSpace (sp35)) :=
  propLogic14 _ _ fact446 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact524 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic14 _ _ fact447 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact525 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic14 _ _ fact448 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact526 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1055 : Nonempty (sp55) := condition509
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact527 : ¬(Finite (sp35)) :=
  propLogic14 _ _ fact450 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact528 : Countable (sp35) :=
  propLogic18 _ _ fact451 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact529 : ¬(FirstCountableTopology (sp35)) :=
  propLogic14 _ _ fact452 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact530 : ¬(SecondCountableTopology (sp35)) :=
  propLogic14 _ _ fact453 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact531 : ¬(BaireSpace (sp35)) :=
  propLogic14 _ _ fact454 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact532 : T0Space (sp35) :=
  propLogic18 _ _ fact455 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact533 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic35 _ _ _ Shared03.fact249 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact534 : ¬(T1Space (sp52)) :=
  propLogic35 _ _ _ Shared03.fact1092 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact535 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic35 _ _ _ Shared03.fact1080 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact536 : ¬(T2Space (sp52)) :=
  propLogic38 _ _ _ Shared01.fact597 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact537 : TopologyByExample.DSpace (sp52) :=
  propLogic83 _ _ _ Shared03.fact219 Shared02.fact745 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact538 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic83 _ _ _ Shared03.fact1059 Shared02.fact768 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact539 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic38 _ _ _ Shared02.fact760 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact540 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic38 _ _ _ Shared01.fact562 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact541 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic38 _ _ _ Shared01.fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact542 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic38 _ _ _ Shared01.fact565 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact543 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic38 _ _ _ Shared01.fact564 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact544 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic38 _ _ _ Shared02.fact747 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact545 : ¬(CompactSpace (sp52)) :=
  propLogic38 _ _ _ Shared02.fact731 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact546 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic38 _ _ _ Shared02.fact746 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact547 : ¬(PrespectralSpace (sp52)) :=
  propLogic38 _ _ _ Shared01.fact579 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact548 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic83 _ _ _ Shared03.fact1423 Shared02.fact744 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact549 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic38 _ _ _ Shared01.fact591 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact550 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic38 _ _ _ Shared01.fact600 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact551 : ¬(Finite (sp52)) :=
  propLogic38 _ _ _ Shared01.fact586 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact552 : Countable (sp52) :=
  propLogic83 _ _ _ Shared03.fact227 Shared02.fact725 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact553 : ¬(FirstCountableTopology (sp52)) :=
  propLogic38 _ _ _ Shared02.fact753 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact554 : ¬(SecondCountableTopology (sp52)) :=
  propLogic38 _ _ _ Shared02.fact758 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact555 : ¬(BaireSpace (sp52)) :=
  propLogic38 _ _ _ Shared02.fact736 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact556 : T0Space (sp52) :=
  propLogic83 _ _ _ Shared03.fact254 Shared02.fact764 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp73)))
private theorem fact557 : TopologyByExample.TDSpace (sp51) :=
  propLogic66 _ _ _ Shared03.fact1130 Shared02.fact763 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp60)))
private theorem fact558 : ¬(T1Space (sp51)) :=
  propLogic12 _ _ _ Shared02.fact766 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp60)))
private theorem fact559 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic12 _ _ _ fact184 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp60)))
private theorem fact560 : ¬(T2Space (sp51)) :=
  propLogic12 _ _ _ fact189 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp60)))
private theorem fact561 : TopologyByExample.DSpace (sp51) :=
  propLogic66 _ _ _ Shared03.fact1124 Shared02.fact750 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp60)))
private theorem fact562 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic66 _ _ _ Shared03.fact1132 Shared02.fact769 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp60)))
private theorem fact563 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic12 _ _ _ Shared02.fact761 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp60)))
private theorem fact564 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic12 _ _ _ fact194 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp60)))
private theorem fact565 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic12 _ _ _ fact196 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp60)))
private theorem fact566 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic12 _ _ _ fact198 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp60)))
private theorem fact567 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic12 _ _ _ fact200 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp60)))
private theorem fact568 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic12 _ _ _ Shared02.fact748 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp60)))
private theorem fact569 : ¬(CompactSpace (sp51)) :=
  propLogic19 _ _ _ Shared03.fact1114 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp60)))
private theorem fact570 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic12 _ _ _ Shared02.fact755 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp60)))
private theorem fact571 : ¬(PrespectralSpace (sp51)) :=
  propLogic12 _ _ _ fact205 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp60)))
private theorem fact572 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic66 _ _ _ Shared03.fact1113 fact207 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp60)))
private theorem fact573 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic12 _ _ _ fact209 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp60)))
private theorem fact574 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic12 _ _ _ fact216 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp60)))
private theorem fact575 : ¬(Finite (sp51)) :=
  propLogic12 _ _ _ fact218 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp60)))
private theorem fact576 : Countable (sp51) :=
  propLogic66 _ _ _ Shared03.fact1109 Shared02.fact749 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp60)))
private theorem fact577 : ¬(FirstCountableTopology (sp51)) :=
  propLogic12 _ _ _ Shared02.fact754 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp60)))
private theorem fact578 : ¬(SecondCountableTopology (sp51)) :=
  propLogic12 _ _ _ Shared02.fact759 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp60)))
private theorem fact579 : ¬(BaireSpace (sp51)) :=
  propLogic12 _ _ _ Shared02.fact737 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp60)))
private theorem fact580 : T0Space (sp51) :=
  propLogic66 _ _ _ Shared03.fact1131 Shared02.fact765 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp60)))
private theorem fact581 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic14 _ _ fact533 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition582 : Nonempty (sp52) := by
  have h1169 : Nonempty TopologyByExample.NatTopScottSpace := condition482
  let : Nonempty TopologyByExample.NatTopScottSpace := h1169
  have h1168 : Nonempty (sp52) := inferInstance
  exact h1168
private theorem fact583 : ¬(T1Space (sp31)) :=
  have _h1170 : Nonempty (sp52) := condition582
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact584 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h1173 : Nonempty (sp52) := condition582
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact585 : ¬(T2Space (sp31)) :=
  have _h1176 : Nonempty (sp52) := condition582
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact586 : TopologyByExample.DSpace (sp31) :=
  propLogic18 _ _ fact537 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact587 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic18 _ _ fact538 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact588 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic14 _ _ fact539 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact589 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic14 _ _ fact540 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact590 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic14 _ _ fact541 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact591 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic14 _ _ fact542 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact592 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic14 _ _ fact543 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact593 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic14 _ _ fact544 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact594 : CompactSpace (sp31) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact595 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic14 _ _ fact546 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact596 : ¬(PrespectralSpace (sp31)) :=
  propLogic14 _ _ fact547 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact597 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic18 _ _ fact548 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact598 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic14 _ _ fact549 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact599 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h1205 : Nonempty (sp52) := condition582
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact600 : ¬(Finite (sp31)) :=
  propLogic14 _ _ fact551 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact601 : Countable (sp31) :=
  propLogic18 _ _ fact552 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact602 : ¬(FirstCountableTopology (sp31)) :=
  propLogic14 _ _ fact553 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact603 : ¬(SecondCountableTopology (sp31)) :=
  propLogic14 _ _ fact554 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact604 : ¬(BaireSpace (sp31)) :=
  propLogic14 _ _ fact555 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact605 : T0Space (sp31) :=
  propLogic18 _ _ fact556 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact606 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic12 _ _ _ Shared03.fact250 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact607 : ¬(T1Space (sp25)) :=
  propLogic12 _ _ _ Shared01.fact938 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact608 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic12 _ _ _ Shared01.fact936 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact609 : ¬(T2Space (sp25)) :=
  propLogic12 _ _ _ Shared01.fact939 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact610 : TopologyByExample.DSpace (sp67) :=
  propLogic17 _ _ _ Shared02.fact867 Shared03.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact611 : TopologyByExample.DSpace (sp25) :=
  propLogic66 _ _ _ fact610 Shared03.fact220 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact612 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic12 _ _ _ Shared03.fact260 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact613 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic12 _ _ _ Shared03.fact246 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact614 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic12 _ _ _ Shared01.fact368 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact615 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic12 _ _ _ Shared01.fact417 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact616 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic12 _ _ _ Shared01.fact375 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact617 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic12 _ _ _ Shared01.fact379 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition618 : Nonempty TopologyByExample.HalfDisc := by
  have h1245 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h1245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition619 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1247 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1247
private theorem fact620 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  have _h1246 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h1248 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic19 _ _ _ Shared02.fact858 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact621 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic19 _ _ _ fact620 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact622 : ¬(CompactSpace (sp67)) :=
  have _h1253 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h1254 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic19 _ _ _ Shared02.fact882 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact623 : ¬(CompactSpace (sp25)) :=
  propLogic19 _ _ _ fact622 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact624 : ¬(LocallyCompactSpace (sp67)) :=
  have _h1259 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h1260 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic125 _ _ _ Shared02.fact857 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact625 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic19 _ _ _ fact624 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact626 : ¬(PrespectralSpace (sp67)) :=
  have _h1265 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h1266 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic19 _ _ _ Shared02.fact852 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact627 : ¬(PrespectralSpace (sp25)) :=
  propLogic19 _ _ _ fact626 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact628 : ¬(TopologyByExample.CoherentSpace (sp67)) :=
  have _h1271 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h1272 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic72 _ _ _ _ _ Shared03.fact11 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact629 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic19 _ _ _ fact628 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact630 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  have _h1277 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h1278 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact20 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact631 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic19 _ _ _ fact630 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact632 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic12 _ _ _ Shared01.fact940 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact633 : ¬(Finite (sp25)) :=
  propLogic12 _ _ _ Shared01.fact404 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact634 : ¬(Countable (sp67)) :=
  have _h1287 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h1288 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact14 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact635 : ¬(Countable (sp25)) :=
  propLogic19 _ _ _ fact634 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact636 : FirstCountableTopology (sp67) :=
  propLogic17 _ _ _ Shared02.fact875 Shared03.fact18 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact637 : FirstCountableTopology (sp25) :=
  propLogic66 _ _ _ fact636 Shared03.fact230 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact638 : ¬(SecondCountableTopology (sp67)) :=
  have _h1297 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic21 _ _ Shared02.fact892 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact639 : ¬(SecondCountableTopology (sp25)) :=
  propLogic19 _ _ _ fact638 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact640 : ¬(BaireSpace (sp25)) :=
  propLogic12 _ _ _ Shared01.fact931 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact641 : T0Space (sp67) :=
  propLogic17 _ _ _ Shared02.fact901 Shared03.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact642 : T0Space (sp25) :=
  propLogic66 _ _ _ fact641 Shared03.fact255 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact643 : TopologyByExample.TDSpace (sp57) :=
  propLogic37 _ _ _ Shared02.fact897 Shared03.fact1307 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact644 : T1Space (sp57) :=
  propLogic37 _ _ _ Shared02.fact866 Shared03.fact1311 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact645 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic36 _ _ _ Shared00.fact1022 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact646 : ¬(T2Space (sp57)) :=
  propLogic36 _ _ _ Shared00.fact1025 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact647 : TopologyByExample.DSpace (sp57) :=
  propLogic37 _ _ _ Shared02.fact867 Shared03.fact1302 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact648 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic36 _ _ _ Shared00.fact738 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact649 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic36 _ _ _ Shared00.fact726 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact650 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic34 _ _ _ Shared00.fact479 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact651 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic34 _ _ _ Shared00.fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact652 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic34 _ _ _ Shared00.fact490 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact653 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic34 _ _ _ Shared00.fact494 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact654 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic34 _ _ _ Shared02.fact858 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact655 : ¬(CompactSpace (sp57)) :=
  propLogic34 _ _ _ Shared02.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact656 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic34 _ _ _ Shared02.fact857 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact657 : ¬(PrespectralSpace (sp57)) :=
  propLogic34 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact658 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic36 _ _ _ Shared00.fact696 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact659 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic34 _ _ _ Shared02.fact883 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact660 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic34 _ _ _ Shared02.fact851 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact661 : ¬(Finite (sp57)) :=
  propLogic34 _ _ _ Shared00.fact507 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact662 : ¬(Countable (sp57)) :=
  propLogic34 _ _ _ Shared02.fact863 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact663 : FirstCountableTopology (sp57) :=
  propLogic37 _ _ _ Shared02.fact875 Shared03.fact1304 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact664 : ¬(SecondCountableTopology (sp57)) :=
  propLogic34 _ _ _ Shared02.fact892 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact665 : ¬(BaireSpace (sp57)) :=
  propLogic36 _ _ _ Shared00.fact691 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact666 : T0Space (sp57) :=
  propLogic37 _ _ _ Shared02.fact901 Shared03.fact1309 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact667 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic14 _ _ fact606 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition668 : Nonempty (sp67) := by
  have h1359 : Nonempty TopologyByExample.HalfDisc := condition618
  let : Nonempty TopologyByExample.HalfDisc := h1359
  have h1360 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1360
  have h1358 : Nonempty (sp67) := inferInstance
  exact h1358
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition669 : Nonempty (sp25) := by
  have h1361 : Nonempty (sp67) := condition668
  let : Nonempty (sp67) := h1361
  have h1357 : Nonempty (sp25) := inferInstance
  exact h1357
private theorem fact670 : ¬(T1Space (sp8)) :=
  have _h1362 : Nonempty (sp25) := condition669
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact671 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h1365 : Nonempty (sp25) := condition669
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact672 : ¬(T2Space (sp8)) :=
  have _h1368 : Nonempty (sp25) := condition669
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact673 : TopologyByExample.DSpace (sp8) :=
  propLogic18 _ _ fact611 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact674 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic14 _ _ fact612 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact675 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic14 _ _ fact613 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact676 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic14 _ _ fact614 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact677 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic14 _ _ fact615 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact678 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic14 _ _ fact616 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact679 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic14 _ _ fact617 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact680 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic14 _ _ fact621 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact681 : CompactSpace (sp8) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact682 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic14 _ _ fact625 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact683 : ¬(PrespectralSpace (sp8)) :=
  propLogic14 _ _ fact627 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact684 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic14 _ _ fact629 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact685 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic14 _ _ fact631 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact686 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1397 : Nonempty (sp25) := condition669
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact687 : ¬(Finite (sp8)) :=
  propLogic14 _ _ fact633 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact688 : ¬(Countable (sp8)) :=
  propLogic14 _ _ fact635 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact689 : FirstCountableTopology (sp8) :=
  propLogic18 _ _ fact637 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact690 : ¬(SecondCountableTopology (sp8)) :=
  propLogic14 _ _ fact639 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact691 : ¬(BaireSpace (sp8)) :=
  propLogic14 _ _ fact640 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact692 : T0Space (sp8) :=
  propLogic18 _ _ fact642 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact693 : TopologyByExample.TDSpace (sp37) :=
  propLogic18 _ _ fact643 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition694 : Nonempty (sp57) := by
  have h1415 : Nonempty TopologyByExample.HalfDisc := condition618
  let : Nonempty TopologyByExample.HalfDisc := h1415
  have h1414 : Nonempty (sp57) := inferInstance
  exact h1414
private theorem fact695 : ¬(T1Space (sp37)) :=
  have _h1416 : Nonempty (sp57) := condition694
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact696 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h1419 : Nonempty (sp57) := condition694
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact697 : ¬(T2Space (sp37)) :=
  have _h1422 : Nonempty (sp57) := condition694
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact698 : TopologyByExample.DSpace (sp37) :=
  propLogic18 _ _ fact647 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact699 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic14 _ _ fact648 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact700 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic14 _ _ fact649 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact701 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic14 _ _ fact650 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact702 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic14 _ _ fact651 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact703 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic14 _ _ fact652 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact704 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic14 _ _ fact653 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact705 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic14 _ _ fact654 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact706 : CompactSpace (sp37) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact707 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic14 _ _ fact656 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact708 : ¬(PrespectralSpace (sp37)) :=
  propLogic14 _ _ fact657 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact709 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic14 _ _ fact658 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact710 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic14 _ _ fact659 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact711 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h1451 : Nonempty (sp57) := condition694
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact712 : ¬(Finite (sp37)) :=
  propLogic14 _ _ fact661 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact713 : ¬(Countable (sp37)) :=
  propLogic14 _ _ fact662 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact714 : FirstCountableTopology (sp37) :=
  propLogic18 _ _ fact663 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact715 : ¬(SecondCountableTopology (sp37)) :=
  propLogic14 _ _ fact664 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact716 : ¬(BaireSpace (sp37)) :=
  propLogic14 _ _ fact665 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact717 : T0Space (sp37) :=
  propLogic18 _ _ fact666 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact718 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic19 _ _ _ Shared03.fact574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact719 : ¬(T2Space (sp30)) :=
  propLogic19 _ _ _ Shared03.fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact720 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact213 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact721 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact203 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact722 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic12 _ _ _ Shared01.fact144 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact723 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact194 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact724 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact146 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact725 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact152 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact726 : LocallyCompactSpace (sp30) :=
  propLogic66 _ _ _ Shared03.fact575 Shared00.fact1232 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact727 : ¬(PrespectralSpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact162 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact728 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic12 _ _ _ Shared01.fact155 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact729 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic19 _ _ _ Shared03.fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact730 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic19 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact731 : ¬(Finite (sp30)) :=
  propLogic19 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact732 : ¬(BaireSpace (sp30)) :=
  propLogic12 _ _ _ Shared00.fact1217 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact733 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic34 _ _ _ Shared03.fact1341 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact734 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic12 _ _ _ fact733 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact735 : ¬(T1Space (sp2)) :=
  propLogic19 _ _ _ Shared03.fact686 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact736 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic19 _ _ _ Shared03.fact684 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact737 : ¬(T2Space (sp2)) :=
  propLogic19 _ _ _ Shared03.fact687 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact738 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic19 _ _ _ Shared03.fact109 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact739 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic19 _ _ _ Shared03.fact134 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact740 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic19 _ _ _ Shared03.fact135 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact741 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic34 _ _ _ Shared03.fact1342 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact742 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic12 _ _ _ fact741 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact743 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic37 _ _ _ Shared03.fact771 Shared03.fact988 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact744 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact685 fact743 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact745 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic34 _ _ _ Shared03.fact1345 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact746 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic12 _ _ _ fact745 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact747 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic34 _ _ _ Shared03.fact1344 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact748 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic12 _ _ _ fact747 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact749 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic37 _ _ _ Shared03.fact1358 Shared03.fact979 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact750 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact100 fact749 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact751 : CompactSpace (sp14) :=
  propLogic37 _ _ _ Shared02.fact1534 Shared03.fact975 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact752 : CompactSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact291 fact751 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact753 : LocallyCompactSpace (sp14) :=
  propLogic37 _ _ _ Shared03.fact1357 Shared03.fact986 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact754 : LocallyCompactSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact99 fact753 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact755 : PrespectralSpace (sp14) :=
  propLogic37 _ _ _ Shared03.fact1355 Shared03.fact977 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact756 : PrespectralSpace (sp2) :=
  propLogic66 _ _ _ Shared03.fact682 fact755 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact757 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic36 _ _ _ Shared03.fact973 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact758 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic12 _ _ _ fact757 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact759 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic36 _ _ _ Shared03.fact987 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact760 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic12 _ _ _ fact759 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact761 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic19 _ _ _ Shared03.fact689 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact762 : ¬(Finite (sp2)) :=
  propLogic19 _ _ _ Shared03.fact683 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact763 : ¬(Countable (sp14)) :=
  propLogic36 _ _ _ Shared03.fact980 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact764 : ¬(Countable (sp2)) :=
  propLogic12 _ _ _ fact763 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact765 : FirstCountableTopology (sp14) :=
  propLogic37 _ _ _ Shared03.fact762 Shared03.fact984 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact766 : FirstCountableTopology (sp2) :=
  propLogic66 _ _ _ Shared03.fact117 fact765 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact767 : ¬(SecondCountableTopology (sp14)) :=
  propLogic36 _ _ _ Shared03.fact989 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact768 : ¬(SecondCountableTopology (sp2)) :=
  propLogic12 _ _ _ fact767 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact769 : ¬(BaireSpace (sp2)) :=
  propLogic19 _ _ _ Shared03.fact679 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact770 : T0Space (sp14) :=
  propLogic37 _ _ _ Shared03.fact784 Shared03.fact994 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact771 : T0Space (sp2) :=
  propLogic66 _ _ _ Shared03.fact133 fact770 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact772 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic36 _ _ _ Shared00.fact1593 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact773 : ¬(T1Space (sp4)) :=
  propLogic34 _ _ _ Shared03.fact594 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact774 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic34 _ _ _ Shared03.fact574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact775 : ¬(T2Space (sp4)) :=
  propLogic34 _ _ _ Shared03.fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact776 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic36 _ _ _ Shared00.fact1578 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact777 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic36 _ _ _ Shared00.fact1598 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact778 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic36 _ _ _ Shared00.fact1591 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact779 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic36 _ _ _ Shared00.fact1560 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact780 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic37 _ _ _ Shared03.fact579 Shared00.fact1587 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact781 : TopologyByExample.BSpace (sp4) :=
  propLogic37 _ _ _ Shared03.fact536 Shared00.fact1562 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact782 : TopologyByExample.CSpace (sp4) :=
  propLogic37 _ _ _ Shared03.fact546 Shared00.fact1565 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact783 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic37 _ _ _ Shared03.fact559 Shared00.fact1574 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact784 : CompactSpace (sp4) :=
  propLogic37 _ _ _ Shared03.fact550 Shared00.fact1570 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact785 : LocallyCompactSpace (sp4) :=
  propLogic37 _ _ _ Shared03.fact575 Shared00.fact1583 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact786 : PrespectralSpace (sp4) :=
  propLogic37 _ _ _ Shared03.fact554 Shared00.fact1572 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact787 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic36 _ _ _ Shared00.fact1567 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact788 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic34 _ _ _ Shared03.fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact789 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic34 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact790 : ¬(Finite (sp4)) :=
  propLogic34 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact791 : ¬(Countable (sp4)) :=
  propLogic34 _ _ _ Shared03.fact561 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact792 : FirstCountableTopology (sp4) :=
  propLogic37 _ _ _ Shared03.fact569 Shared00.fact1580 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact793 : ¬(SecondCountableTopology (sp4)) :=
  propLogic34 _ _ _ Shared03.fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact794 : ¬(BaireSpace (sp4)) :=
  propLogic36 _ _ _ Shared00.fact1563 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact795 : T0Space (sp4) :=
  propLogic37 _ _ _ Shared03.fact593 Shared00.fact1595 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact796 : TopologyByExample.TDSpace (sp19) :=
  propLogic66 _ _ _ Shared03.fact138 Shared03.fact993 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact797 : ¬(T1Space (sp19)) :=
  propLogic19 _ _ _ Shared03.fact686 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact798 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact684 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact799 : ¬(T2Space (sp19)) :=
  propLogic19 _ _ _ Shared03.fact687 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact800 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact109 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact801 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact134 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact802 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact135 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact803 : AlexandrovDiscrete (sp19) :=
  propLogic66 _ _ _ Shared03.fact98 Shared03.fact959 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact804 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic66 _ _ _ Shared03.fact685 Shared03.fact988 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact805 : TopologyByExample.BSpace (sp19) :=
  propLogic66 _ _ _ Shared03.fact678 Shared03.fact961 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact806 : TopologyByExample.CSpace (sp19) :=
  propLogic66 _ _ _ Shared03.fact680 Shared03.fact971 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact807 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic66 _ _ _ Shared03.fact100 Shared03.fact979 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact808 : CompactSpace (sp19) :=
  propLogic66 _ _ _ Shared03.fact291 Shared03.fact975 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact809 : LocallyCompactSpace (sp19) :=
  propLogic66 _ _ _ Shared03.fact99 Shared03.fact986 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact810 : PrespectralSpace (sp19) :=
  propLogic66 _ _ _ Shared03.fact682 Shared03.fact977 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact811 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic12 _ _ _ Shared03.fact973 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact812 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic12 _ _ _ Shared03.fact987 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact813 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact689 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact814 : ¬(Finite (sp19)) :=
  propLogic19 _ _ _ Shared03.fact683 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact815 : ¬(Countable (sp19)) :=
  propLogic12 _ _ _ Shared03.fact980 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact816 : FirstCountableTopology (sp19) :=
  propLogic66 _ _ _ Shared03.fact117 Shared03.fact984 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact817 : ¬(SecondCountableTopology (sp19)) :=
  propLogic12 _ _ _ Shared03.fact989 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact818 : ¬(BaireSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact679 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact819 : T0Space (sp19) :=
  propLogic66 _ _ _ Shared03.fact133 Shared03.fact994 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact820 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic12 _ _ _ Shared03.fact1733 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact821 : ¬(T1Space (sp20)) :=
  propLogic19 _ _ _ Shared03.fact594 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact822 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic19 _ _ _ Shared03.fact574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact823 : ¬(T2Space (sp20)) :=
  propLogic19 _ _ _ Shared03.fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact824 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic12 _ _ _ Shared03.fact1709 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact825 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic12 _ _ _ Shared03.fact1712 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact826 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic12 _ _ _ Shared03.fact1715 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact827 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic66 _ _ _ Shared03.fact559 Shared03.fact1725 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact828 : ¬(CompactSpace (sp20)) :=
  propLogic12 _ _ _ Shared03.fact1720 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact829 : LocallyCompactSpace (sp20) :=
  propLogic66 _ _ _ Shared03.fact575 Shared03.fact1728 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact830 : ¬(PrespectralSpace (sp20)) :=
  propLogic12 _ _ _ Shared03.fact1721 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact831 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic19 _ _ _ Shared03.fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact832 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic19 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact833 : ¬(Finite (sp20)) :=
  propLogic19 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact834 : ¬(Countable (sp20)) :=
  propLogic19 _ _ _ Shared03.fact561 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact835 : ¬(BaireSpace (sp20)) :=
  propLogic12 _ _ _ Shared03.fact1714 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact836 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1732 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact837 : ¬(T1Space (sp50)) :=
  propLogic35 _ _ _ Shared03.fact594 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact838 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic35 _ _ _ Shared03.fact574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact839 : ¬(T2Space (sp50)) :=
  propLogic35 _ _ _ Shared03.fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact840 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact755 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact841 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact780 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact842 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact781 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact843 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1708 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact844 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic83 _ _ _ Shared03.fact579 Shared03.fact766 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact845 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1711 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact846 : TopologyByExample.CSpace (sp50) :=
  propLogic83 _ _ _ Shared03.fact546 Shared03.fact1722 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact847 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic83 _ _ _ Shared03.fact559 Shared03.fact1724 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact848 : ¬(CompactSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1719 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact849 : LocallyCompactSpace (sp50) :=
  propLogic83 _ _ _ Shared03.fact575 Shared03.fact1723 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact850 : ¬(PrespectralSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1710 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact851 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic83 _ _ _ Shared03.fact547 Shared03.fact1716 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact852 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic35 _ _ _ Shared03.fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact853 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic35 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact854 : ¬(Finite (sp50)) :=
  propLogic35 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact855 : ¬(Countable (sp50)) :=
  propLogic35 _ _ _ Shared03.fact561 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact856 : FirstCountableTopology (sp50) :=
  propLogic83 _ _ _ Shared03.fact569 Shared03.fact759 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact857 : ¬(SecondCountableTopology (sp50)) :=
  propLogic35 _ _ _ Shared03.fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact858 : ¬(BaireSpace (sp50)) :=
  propLogic38 _ _ _ Shared03.fact1713 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact859 : T0Space (sp50) :=
  propLogic83 _ _ _ Shared03.fact593 Shared03.fact779 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact860 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic14 _ _ fact820 («conditional_rule.open-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition861 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h1754 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h1754
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition862 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h1755 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition861
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h1755
  have h1753 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h1753
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition863 : Nonempty (sp20) := by
  have h1756 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition862
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1756
  have h1752 : Nonempty (sp20) := inferInstance
  exact h1752
private theorem fact864 : ¬(T1Space (sp3)) :=
  have _h1757 : Nonempty (sp20) := condition863
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp20)))
private theorem fact865 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1760 : Nonempty (sp20) := condition863
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp20)))
private theorem fact866 : ¬(T2Space (sp3)) :=
  have _h1763 : Nonempty (sp20) := condition863
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp20)))
private theorem fact867 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic14 _ _ fact824 («conditional_rule.open-extension-alexandrov» (X := (sp20)))
private theorem fact868 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic14 _ _ fact825 («conditional_rule.open-extension-b-space» (X := (sp20)))
private theorem fact869 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic14 _ _ fact826 («conditional_rule.open-extension-c-space» (X := (sp20)))
private theorem fact870 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic18 _ _ fact827 («conditional_rule.open-extension-core-compact» (X := (sp20)))
private theorem fact871 : LocallyCompactSpace (sp3) :=
  propLogic18 _ _ fact829 («conditional_rule.open-extension-locally-compact» (X := (sp20)))
private theorem fact872 : ¬(PrespectralSpace (sp3)) :=
  propLogic14 _ _ fact830 («conditional_rule.open-extension-compact-open-basis» (X := (sp20)))
private theorem fact873 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic14 _ _ fact831 («conditional_rule.open-extension-noetherian» (X := (sp20)))
private theorem fact874 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1780 : Nonempty (sp20) := condition863
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact875 : ¬(Finite (sp3)) :=
  propLogic14 _ _ fact833 («conditional_rule.open-extension-finite» (X := (sp20)))
private theorem fact876 : ¬(Countable (sp3)) :=
  propLogic14 _ _ fact834 («conditional_rule.open-extension-countable» (X := (sp20)))
private theorem fact877 : ¬(BaireSpace (sp3)) :=
  propLogic14 _ _ fact835 («conditional_rule.open-extension-baire» (X := (sp20)))
private theorem fact878 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic14 _ _ fact836 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition879 : Nonempty (sp50) := by
  have h1792 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition862
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := h1792
  have h1791 : Nonempty (sp50) := inferInstance
  exact h1791
private theorem fact880 : ¬(T1Space (sp28)) :=
  have _h1793 : Nonempty (sp50) := condition879
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact881 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h1796 : Nonempty (sp50) := condition879
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact882 : ¬(T2Space (sp28)) :=
  have _h1799 : Nonempty (sp50) := condition879
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact883 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic14 _ _ fact840 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact884 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic14 _ _ fact841 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact885 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic14 _ _ fact842 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact886 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic14 _ _ fact843 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact887 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic18 _ _ fact844 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact888 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic14 _ _ fact845 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact889 : TopologyByExample.CSpace (sp28) :=
  propLogic18 _ _ fact846 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact890 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic18 _ _ fact847 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact891 : CompactSpace (sp28) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact892 : LocallyCompactSpace (sp28) :=
  propLogic18 _ _ fact849 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact893 : ¬(PrespectralSpace (sp28)) :=
  propLogic14 _ _ fact850 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact894 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic18 _ _ fact851 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact895 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic14 _ _ fact852 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact896 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h1828 : Nonempty (sp50) := condition879
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact897 : ¬(Finite (sp28)) :=
  propLogic14 _ _ fact854 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact898 : ¬(Countable (sp28)) :=
  propLogic14 _ _ fact855 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact899 : FirstCountableTopology (sp28) :=
  propLogic18 _ _ fact856 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact900 : ¬(SecondCountableTopology (sp28)) :=
  propLogic14 _ _ fact857 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact901 : ¬(BaireSpace (sp28)) :=
  propLogic14 _ _ fact858 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact902 : T0Space (sp28) :=
  propLogic18 _ _ fact859 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact903 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic36 _ _ _ Shared02.fact1547 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact904 : ¬(T1Space (sp21)) :=
  propLogic34 _ _ _ Shared03.fact594 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact905 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic34 _ _ _ Shared03.fact574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact906 : ¬(T2Space (sp21)) :=
  propLogic34 _ _ _ Shared03.fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact907 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic36 _ _ _ Shared02.fact1541 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact908 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic36 _ _ _ Shared02.fact1549 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact909 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic36 _ _ _ Shared02.fact1546 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact910 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic36 _ _ _ Shared02.fact1526 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact911 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic37 _ _ _ Shared03.fact579 Shared02.fact1544 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact912 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic36 _ _ _ Shared02.fact1529 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact913 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic36 _ _ _ Shared02.fact1531 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact914 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic37 _ _ _ Shared03.fact559 Shared02.fact1540 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact915 : CompactSpace (sp21) :=
  propLogic37 _ _ _ Shared03.fact550 Shared02.fact1535 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact916 : LocallyCompactSpace (sp21) :=
  propLogic37 _ _ _ Shared03.fact575 Shared02.fact1543 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact917 : PrespectralSpace (sp21) :=
  propLogic37 _ _ _ Shared03.fact554 Shared02.fact1537 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact918 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic37 _ _ _ Shared03.fact547 Shared02.fact1533 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact919 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic34 _ _ _ Shared03.fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact920 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic34 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact921 : ¬(Finite (sp21)) :=
  propLogic34 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact922 : ¬(Countable (sp21)) :=
  propLogic34 _ _ _ Shared03.fact561 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact923 : FirstCountableTopology (sp21) :=
  propLogic37 _ _ _ Shared03.fact569 Shared02.fact1542 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact924 : ¬(SecondCountableTopology (sp21)) :=
  propLogic34 _ _ _ Shared03.fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact925 : ¬(BaireSpace (sp21)) :=
  propLogic36 _ _ _ Shared02.fact1530 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact926 : T0Space (sp21) :=
  propLogic37 _ _ _ Shared03.fact593 Shared02.fact1548 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact927 : TopologyByExample.TDSpace (sp65) :=
  propLogic6 _ _ _ Shared00.fact411 Shared03.fact992 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition928 : Nonempty TopologyByExample.ErdosSpace := by
  have h1893 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1893
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition929 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1895 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1895
private theorem fact930 : ¬(T1Space (sp65)) :=
  have _h1894 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1896 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic38 _ _ _ Shared02.fact656 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact931 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1899 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1900 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic70 _ _ _ Shared02.fact650 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact932 : ¬(T2Space (sp65)) :=
  have _h1903 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1904 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic38 _ _ _ Shared02.fact657 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact933 : TopologyByExample.DSpace (sp65) :=
  propLogic6 _ _ _ Shared00.fact403 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact934 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic6 _ _ _ Shared00.fact414 Shared03.fact966 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact935 : TopologyByExample.SoberSpace (sp65) :=
  propLogic6 _ _ _ Shared03.fact1553 Shared03.fact965 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact936 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h1913 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1914 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ Shared00.fact385 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact937 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h1917 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1918 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic39 _ _ _ _ _ Shared00.fact412 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact938 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h1921 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1922 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ Shared00.fact388 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact939 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h1925 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1926 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ Shared00.fact397 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact940 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h1929 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1930 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ Shared03.fact1554 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact941 : ¬(CompactSpace (sp65)) :=
  have _h1933 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1934 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ Shared03.fact1567 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact942 : ¬(LocallyCompactSpace (sp65)) :=
  have _h1937 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1938 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic67 _ _ _ Shared03.fact1531 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact943 : ¬(PrespectralSpace (sp65)) :=
  have _h1941 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1942 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ Shared00.fact387 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact944 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  have _h1945 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1946 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic63 _ _ _ _ _ Shared03.fact972 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact945 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h1949 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1950 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ Shared03.fact1579 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact946 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1953 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1954 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ Shared03.fact1520 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact947 : ¬(Finite (sp65)) :=
  have _h1957 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1958 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ Shared03.fact1568 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact948 : ¬(Countable (sp65)) :=
  have _h1961 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1962 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ Shared03.fact1557 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact949 : FirstCountableTopology (sp65) :=
  propLogic6 _ _ _ Shared00.fact405 Shared03.fact983 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact950 : SecondCountableTopology (sp65) :=
  propLogic6 _ _ _ Shared03.fact1527 Shared03.fact1490 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact951 : ¬(BaireSpace (sp65)) :=
  have _h1969 : Nonempty TopologyByExample.ErdosSpace := condition928
  have _h1970 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic62 _ _ _ _ _ _ _ Shared03.fact1538 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact952 : T0Space (sp65) :=
  propLogic6 _ _ _ Shared03.fact1592 Shared03.fact991 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact953 : TopologyByExample.TDSpace (sp71) :=
  propLogic18 _ _ Shared00.fact411 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ErdosSpace)))
private theorem fact954 : ¬(T1Space (sp71)) :=
  have _h1977 : Nonempty TopologyByExample.ErdosSpace := condition928
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact955 : ¬(TopologyByExample.KCSpace (sp71)) :=
  have _h1980 : Nonempty TopologyByExample.ErdosSpace := condition928
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact956 : ¬(T2Space (sp71)) :=
  have _h1983 : Nonempty TopologyByExample.ErdosSpace := condition928
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact957 : TopologyByExample.DSpace (sp71) :=
  propLogic18 _ _ Shared00.fact403 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact958 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic18 _ _ Shared00.fact414 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ErdosSpace)))
private theorem fact959 : TopologyByExample.SoberSpace (sp71) :=
  propLogic18 _ _ Shared03.fact1553 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ErdosSpace)))
private theorem fact960 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic14 _ _ Shared00.fact385 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ErdosSpace)))
private theorem fact961 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic14 _ _ Shared00.fact412 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ErdosSpace)))
private theorem fact962 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic14 _ _ Shared00.fact388 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact963 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic14 _ _ Shared00.fact397 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact964 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic14 _ _ Shared03.fact1554 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact965 : CompactSpace (sp71) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact966 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic14 _ _ Shared03.fact1531 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact967 : ¬(PrespectralSpace (sp71)) :=
  propLogic14 _ _ Shared00.fact387 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
private theorem fact968 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic18 _ _ Shared00.fact398 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ErdosSpace)))
private theorem fact969 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic14 _ _ Shared03.fact1579 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ErdosSpace)))
private theorem fact970 : ¬(ZeroDimensionalSpace (sp71)) :=
  have _h2012 : Nonempty TopologyByExample.ErdosSpace := condition928
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact971 : ¬(Finite (sp71)) :=
  propLogic14 _ _ Shared03.fact1568 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact972 : ¬(Countable (sp71)) :=
  propLogic14 _ _ Shared03.fact1557 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact973 : FirstCountableTopology (sp71) :=
  propLogic18 _ _ Shared00.fact405 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact974 : SecondCountableTopology (sp71) :=
  propLogic18 _ _ Shared03.fact1527 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact975 : ¬(BaireSpace (sp71)) :=
  propLogic14 _ _ Shared03.fact1538 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ErdosSpace)))
private theorem fact976 : T0Space (sp71) :=
  propLogic18 _ _ Shared03.fact1592 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact977 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact978 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact977 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact979 : TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact978 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact980 : TopologyByExample.TDSpace (sp61) :=
  propLogic6 _ _ _ fact979 Shared03.fact992 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition981 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h2033 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h2033
private theorem fact982 : ¬(T1Space (sp61)) :=
  have _h2034 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2035 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic38 _ _ _ Shared02.fact656 («conditional_rule.product-t1» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact983 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h2038 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2039 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic70 _ _ _ Shared02.fact650 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact984 : ¬(T2Space (sp61)) :=
  have _h2042 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2043 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic38 _ _ _ Shared02.fact657 («conditional_rule.product-t2» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact985 : TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact978 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact986 : TopologyByExample.DSpace (sp61) :=
  propLogic6 _ _ _ fact985 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact987 : TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact977 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact988 : TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact987 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact989 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic6 _ _ _ fact988 Shared03.fact966 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact990 : TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact977 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact991 : TopologyByExample.SoberSpace (sp61) :=
  propLogic6 _ _ _ fact990 Shared03.fact965 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact992 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
private theorem fact993 : ¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact992 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact994 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h2062 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2063 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ fact993 («conditional_rule.product-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact995 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic7 _ _ _ fact979 fact993 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact996 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h2068 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2069 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic39 _ _ _ _ _ fact995 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact997 : ¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic7 _ _ _ fact979 fact993 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact998 : ¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact997 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact999 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h2076 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2077 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ fact998 («conditional_rule.product-b-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1000 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h2080 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2081 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ fact997 («conditional_rule.product-c-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1001 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact1002 : TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact1001 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1003 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic6 _ _ _ fact1002 Shared03.fact978 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1004 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
private theorem fact1005 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact1004 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1006 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact1005 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1007 : ¬(CompactSpace (sp61)) :=
  have _h2092 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2093 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ fact1006 («conditional_rule.product-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1008 : LocallyCompactSpace (sp61) :=
  propLogic6 _ _ _ fact1001 Shared03.fact962 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1009 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact1010 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
private theorem fact1011 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact1010 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1012 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic43 _ _ _ fact1009 fact1011 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1013 : ¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic5 _ _ _ fact987 fact1012 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1014 : ¬(PrespectralSpace (sp61)) :=
  have _h2104 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2105 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ fact1013 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1015 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h2108 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2109 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic63 _ _ _ _ _ Shared03.fact972 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1016 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic23 _ _ fact1006 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1017 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h2114 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2115 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ fact1016 («conditional_rule.product-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1018 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h2118 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2119 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ fact1012 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1019 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic23 _ _ fact992 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1020 : ¬(Finite TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact1019 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1021 : ¬(Finite (sp61)) :=
  have _h2126 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2127 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ fact1020 («conditional_rule.product-finite» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1022 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
private theorem fact1023 : ¬(Countable TopologyByExample.GillmanJerisonLambda) :=
  propLogic26 _ _ _ fact978 fact1022 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1024 : ¬(Countable (sp61)) :=
  have _h2132 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2133 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic35 _ _ _ fact1023 («conditional_rule.product-countable» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1025 : ¬(FirstCountableTopology (sp61)) :=
  have _h2136 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic21 _ _ fact992 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1026 : ¬(SecondCountableTopology (sp61)) :=
  have _h2139 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic21 _ _ fact1019 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1027 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact1001 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1028 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ _ fact977 fact1027 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1029 : BaireSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ _ fact1028 fact1027 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1030 : BaireSpace (sp61) :=
  have _h2148 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  have _h2149 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition929
  propLogic68 _ _ _ _ _ _ _ fact1029 Shared03.fact962 Shared03.fact966 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1031 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact978 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1032 : T0Space (sp61) :=
  propLogic6 _ _ _ fact1031 Shared03.fact991 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1033 : TopologyByExample.TDSpace (sp29) :=
  propLogic37 _ _ _ fact105 Shared03.fact1807 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1034 : ¬(T1Space (sp29)) :=
  propLogic36 _ _ _ Shared03.fact1815 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1035 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic36 _ _ _ Shared00.fact964 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1036 : ¬(T2Space (sp29)) :=
  propLogic36 _ _ _ Shared00.fact981 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1037 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic36 _ _ _ Shared03.fact1794 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1038 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic36 _ _ _ Shared00.fact982 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1039 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic36 _ _ _ Shared00.fact974 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1040 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic34 _ _ _ fact118 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1041 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic34 _ _ _ fact120 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1042 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic34 _ _ _ fact123 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1043 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic34 _ _ _ fact122 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1044 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic37 _ _ _ fact129 Shared03.fact1790 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1045 : CompactSpace (sp29) :=
  propLogic37 _ _ _ fact113 Shared03.fact1786 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1046 : LocallyCompactSpace (sp29) :=
  propLogic37 _ _ _ fact128 Shared00.fact965 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1047 : PrespectralSpace (sp29) :=
  propLogic37 _ _ _ fact137 Shared00.fact952 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1048 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic36 _ _ _ Shared00.fact947 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1049 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic34 _ _ _ fact141 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1050 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic36 _ _ _ Shared00.fact983 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1051 : ¬(Finite (sp29)) :=
  propLogic34 _ _ _ fact116 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1052 : ¬(Countable (sp29)) :=
  propLogic34 _ _ _ fact149 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1053 : ¬(FirstCountableTopology (sp29)) :=
  propLogic34 _ _ _ fact151 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1054 : ¬(SecondCountableTopology (sp29)) :=
  propLogic34 _ _ _ fact115 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1055 : BaireSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1056 : BaireSpace (sp29) :=
  propLogic37 _ _ _ fact1055 Shared03.fact1783 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1057 : T0Space (sp29) :=
  propLogic37 _ _ _ fact155 Shared03.fact1813 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1058 : TopologyByExample.TDSpace (sp64) :=
  propLogic17 _ _ _ fact105 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1059 : T1Space (sp64) :=
  propLogic17 _ _ _ fact104 Shared03.fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1060 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h2210 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h2210
private theorem fact1061 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2211 : Nonempty TopologyByExample.FortTwoToC.Space := condition1060
  have _h2212 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic76 _ _ _ Shared03.fact19 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1062 : ¬(T2Space (sp64)) :=
  have _h2215 : Nonempty TopologyByExample.FortTwoToC.Space := condition1060
  have _h2216 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact24 («conditional_rule.product-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1063 : TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1064 : TopologyByExample.DSpace (sp64) :=
  propLogic17 _ _ _ fact1063 Shared03.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1065 : TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space :=
  propLogic10 _ _ _ fact135 fact155 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1066 : TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact1065 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1067 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic17 _ _ _ fact1066 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1068 : TopologyByExample.SoberSpace (sp64) :=
  propLogic17 _ _ _ fact1065 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1069 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h2231 : Nonempty TopologyByExample.FortTwoToC.Space := condition1060
  have _h2232 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact3 («conditional_rule.product-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1070 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h2235 : Nonempty TopologyByExample.FortTwoToC.Space := condition1060
  have _h2236 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic24 _ _ _ _ _ Shared03.fact21 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1071 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h2239 : Nonempty TopologyByExample.FortTwoToC.Space := condition1060
  have _h2240 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact5 («conditional_rule.product-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1072 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h2243 : Nonempty TopologyByExample.FortTwoToC.Space := condition1060
  have _h2244 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact4 («conditional_rule.product-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1073 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic17 _ _ _ fact129 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1074 : CompactSpace (sp64) :=
  propLogic17 _ _ _ fact113 Shared03.fact12 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1075 : LocallyCompactSpace (sp64) :=
  propLogic17 _ _ _ fact128 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1076 : PrespectralSpace (sp64) :=
  propLogic17 _ _ _ fact137 Shared03.fact6 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1077 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  have _h2255 : Nonempty TopologyByExample.FortTwoToC.Space := condition1060
  have _h2256 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic72 _ _ _ _ _ Shared03.fact11 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1078 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h2259 : Nonempty TopologyByExample.FortTwoToC.Space := condition1060
  have _h2260 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact20 («conditional_rule.product-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1079 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2263 : Nonempty TopologyByExample.FortTwoToC.Space := condition1060
  have _h2264 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact1 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1080 : ¬(Finite (sp64)) :=
  have _h2267 : Nonempty TopologyByExample.FortTwoToC.Space := condition1060
  have _h2268 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact16 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1081 : ¬(Countable (sp64)) :=
  have _h2271 : Nonempty TopologyByExample.FortTwoToC.Space := condition1060
  have _h2272 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact14 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1082 : ¬(FirstCountableTopology (sp64)) :=
  have _h2275 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic21 _ _ fact151 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1083 : ¬(SecondCountableTopology (sp64)) :=
  have _h2278 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic21 _ _ fact115 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1084 : BaireSpace (sp64) :=
  have _h2281 : Nonempty TopologyByExample.FortTwoToC.Space := condition1060
  have _h2282 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic71 _ _ _ _ _ _ _ fact1055 Shared03.fact7 Shared03.fact9 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1085 : T0Space (sp64) :=
  propLogic17 _ _ _ fact155 Shared03.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1086 : TopologyByExample.TDSpace (sp66) :=
  propLogic29 _ _ fact979 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1087 : ¬(T1Space (sp66)) :=
  have _h2289 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1088 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h2292 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1089 : ¬(T2Space (sp66)) :=
  have _h2295 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1090 : TopologyByExample.DSpace (sp66) :=
  propLogic29 _ _ fact985 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1091 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic29 _ _ fact988 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1092 : TopologyByExample.SoberSpace (sp66) :=
  propLogic29 _ _ fact990 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1093 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic21 _ _ fact993 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1094 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic122 _ _ _ fact995 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1095 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic27 _ _ fact998 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1096 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic27 _ _ fact997 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1097 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic29 _ _ fact1002 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1098 : ¬(CompactSpace (sp66)) :=
  propLogic27 _ _ fact1006 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1099 : LocallyCompactSpace (sp66) :=
  propLogic29 _ _ fact1001 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1100 : ¬(PrespectralSpace (sp66)) :=
  propLogic27 _ _ fact1013 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1101 : TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic1 _ _ fact987 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1102 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic29 _ _ fact1101 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1103 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic27 _ _ fact1016 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1104 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h2326 : Nonempty TopologyByExample.GillmanJerisonLambda := condition981
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1105 : ¬(Finite (sp66)) :=
  propLogic27 _ _ fact1020 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1106 : ¬(Countable (sp66)) :=
  propLogic27 _ _ fact1023 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1107 : ¬(FirstCountableTopology (sp66)) :=
  propLogic27 _ _ fact992 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1108 : ¬(SecondCountableTopology (sp66)) :=
  propLogic27 _ _ fact1019 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1109 : BaireSpace (sp66) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1110 : T0Space (sp66) :=
  propLogic29 _ _ fact1031 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact1111 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic36 _ _ _ Shared03.fact913 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1112 : ¬(T1Space (sp17)) :=
  propLogic34 _ _ _ Shared03.fact594 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1113 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic34 _ _ _ Shared03.fact574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1114 : ¬(T2Space (sp17)) :=
  propLogic34 _ _ _ Shared03.fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1115 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic36 _ _ _ Shared03.fact897 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1116 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic36 _ _ _ Shared03.fact920 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1117 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic36 _ _ _ Shared03.fact911 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1118 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic36 _ _ _ Shared03.fact868 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1119 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic36 _ _ _ Shared03.fact907 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1120 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic36 _ _ _ Shared03.fact871 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1121 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic36 _ _ _ Shared03.fact879 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1122 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic37 _ _ _ Shared03.fact559 Shared03.fact892 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1123 : CompactSpace (sp17) :=
  propLogic37 _ _ _ Shared03.fact550 Shared03.fact885 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1124 : LocallyCompactSpace (sp17) :=
  propLogic37 _ _ _ Shared03.fact575 Shared03.fact906 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1125 : PrespectralSpace (sp17) :=
  propLogic37 _ _ _ Shared03.fact554 Shared03.fact887 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1126 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic37 _ _ _ Shared03.fact547 Shared03.fact882 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1127 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic34 _ _ _ Shared03.fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1128 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic34 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1129 : ¬(Finite (sp17)) :=
  propLogic34 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1130 : ¬(Countable (sp17)) :=
  propLogic34 _ _ _ Shared03.fact561 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1131 : ¬(FirstCountableTopology (sp17)) :=
  propLogic36 _ _ _ Shared03.fact901 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1132 : ¬(SecondCountableTopology (sp17)) :=
  propLogic34 _ _ _ Shared03.fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1133 : BaireSpace (sp17) :=
  propLogic37 _ _ _ Shared03.fact543 Shared03.fact878 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1134 : T0Space (sp17) :=
  propLogic37 _ _ _ Shared03.fact593 Shared03.fact915 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1135 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1136 : ¬(T1Space (sp53)) :=
  propLogic35 _ _ _ Shared03.fact594 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1137 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic35 _ _ _ Shared03.fact574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1138 : ¬(T2Space (sp53)) :=
  propLogic35 _ _ _ Shared03.fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1139 : TopologyByExample.DSpace (sp53) :=
  propLogic83 _ _ _ Shared03.fact562 Shared03.fact937 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1140 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic83 _ _ _ Shared03.fact600 Shared03.fact877 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1141 : TopologyByExample.SoberSpace (sp53) :=
  propLogic83 _ _ _ Shared03.fact587 Shared03.fact876 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1142 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic38 _ _ _ Shared03.fact865 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1143 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic38 _ _ _ Shared02.fact1344 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1144 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact870 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1145 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic38 _ _ _ Shared03.fact869 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1146 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic83 _ _ _ Shared03.fact559 Shared03.fact891 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1147 : CompactSpace (sp53) :=
  propLogic83 _ _ _ Shared03.fact550 Shared03.fact884 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1148 : LocallyCompactSpace (sp53) :=
  propLogic83 _ _ _ Shared03.fact575 Shared03.fact875 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1149 : PrespectralSpace (sp53) :=
  propLogic83 _ _ _ Shared03.fact554 Shared03.fact874 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1150 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic83 _ _ _ Shared03.fact547 Shared02.fact1342 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1151 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic35 _ _ _ Shared03.fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1152 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic35 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1153 : ¬(Finite (sp53)) :=
  propLogic35 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1154 : ¬(Countable (sp53)) :=
  propLogic35 _ _ _ Shared03.fact561 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1155 : ¬(FirstCountableTopology (sp53)) :=
  propLogic38 _ _ _ Shared03.fact864 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1156 : ¬(SecondCountableTopology (sp53)) :=
  propLogic35 _ _ _ Shared03.fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1157 : BaireSpace (sp53) :=
  propLogic83 _ _ _ Shared03.fact543 Shared02.fact1341 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1158 : T0Space (sp53) :=
  propLogic83 _ _ _ Shared03.fact593 Shared03.fact914 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1159 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1160 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic14 _ _ fact408 («conditional_rule.closed-extension-t-d» (X := (sp24)))
private theorem fact1161 : ¬(T1Space (sp5)) :=
  have _h2441 : Nonempty (sp24) := condition484
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp24)))
private theorem fact1162 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h2444 : Nonempty (sp24) := condition484
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp24)))
private theorem fact1163 : ¬(T2Space (sp5)) :=
  have _h2447 : Nonempty (sp24) := condition484
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp24)))
private theorem fact1164 : TopologyByExample.DSpace (sp5) :=
  propLogic18 _ _ fact412 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact1165 : TopologyByExample.WellFilteredSpace (sp5) :=
  propLogic18 _ _ fact413 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact1166 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic14 _ _ fact414 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact1167 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic13 _ _ fact415 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact1168 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic25 _ _ _ fact416 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact1169 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic14 _ _ fact417 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact1170 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic14 _ _ fact418 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact1171 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic14 _ _ fact419 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact1172 : ¬(CompactSpace (sp5)) :=
  propLogic14 _ _ fact420 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact1173 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic14 _ _ fact421 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact1174 : ¬(PrespectralSpace (sp5)) :=
  propLogic14 _ _ fact422 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact1175 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic14 _ _ fact423 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact1176 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic14 _ _ fact424 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact1177 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h2476 : Nonempty (sp24) := condition484
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact1178 : ¬(Finite (sp5)) :=
  propLogic14 _ _ fact426 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact1179 : Countable (sp5) :=
  propLogic18 _ _ fact427 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact1180 : ¬(FirstCountableTopology (sp5)) :=
  propLogic14 _ _ fact428 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact1181 : ¬(SecondCountableTopology (sp5)) :=
  propLogic14 _ _ fact429 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact1182 : BaireSpace (sp5) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact1183 : T0Space (sp5) :=
  propLogic18 _ _ fact431 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact1184 : TopologyByExample.TDSpace (sp32) :=
  propLogic18 _ _ fact432 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1185 : ¬(T1Space (sp32)) :=
  have _h2493 : Nonempty (sp55) := condition509
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact1186 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2496 : Nonempty (sp55) := condition509
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact1187 : ¬(T2Space (sp32)) :=
  have _h2499 : Nonempty (sp55) := condition509
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact1188 : TopologyByExample.DSpace (sp32) :=
  propLogic18 _ _ fact436 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1189 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic18 _ _ fact437 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1190 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic14 _ _ fact438 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1191 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic13 _ _ fact439 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1192 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic25 _ _ _ fact440 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1193 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic14 _ _ fact441 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1194 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic14 _ _ fact442 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1195 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic14 _ _ fact443 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1196 : ¬(CompactSpace (sp32)) :=
  propLogic14 _ _ fact444 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1197 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic14 _ _ fact445 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1198 : ¬(PrespectralSpace (sp32)) :=
  propLogic14 _ _ fact446 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1199 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic14 _ _ fact447 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1200 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic14 _ _ fact448 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1201 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2528 : Nonempty (sp55) := condition509
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1202 : ¬(Finite (sp32)) :=
  propLogic14 _ _ fact450 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1203 : Countable (sp32) :=
  propLogic18 _ _ fact451 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1204 : ¬(FirstCountableTopology (sp32)) :=
  propLogic14 _ _ fact452 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1205 : ¬(SecondCountableTopology (sp32)) :=
  propLogic14 _ _ fact453 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1206 : BaireSpace (sp32) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1207 : T0Space (sp32) :=
  propLogic18 _ _ fact455 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1208 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic27 _ _ fact480 («conditional_rule.closed-extension-t-d» (X := (sp7)))
private theorem fact1209 : ¬(T1Space (sp0)) :=
  propLogic23 _ _ fact1208 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1210 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic27 _ _ fact499 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact1211 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic23 _ _ fact1210 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1212 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp7)))
private theorem fact1213 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h2555 : Nonempty (sp24) := condition484
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp24)))
private theorem fact1214 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic21 _ _ fact1213 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp7)))
private theorem fact1215 : ¬(T2Space (sp0)) :=
  propLogic31 _ _ _ fact1212 fact1214 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1216 : TopologyByExample.DSpace (sp0) :=
  propLogic29 _ _ fact488 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact1217 : TopologyByExample.WellFilteredSpace (sp0) :=
  propLogic29 _ _ fact489 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact1218 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic27 _ _ fact490 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact1219 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic21 _ _ fact491 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact1220 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic122 _ _ _ fact492 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact1221 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic27 _ _ fact493 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact1222 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic27 _ _ fact494 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact1223 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic27 _ _ fact495 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact1224 : CompactSpace (sp0) :=
  propLogic29 _ _ fact496 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact1225 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic27 _ _ fact497 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact1226 : ¬(PrespectralSpace (sp0)) :=
  propLogic27 _ _ fact498 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact1227 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic27 _ _ fact500 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact1228 : LocallyPathConnectedSpace (sp0) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp7)))
private theorem fact1229 : LocallyConnectedSpace (sp0) :=
  propLogic1 _ _ fact1228 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact1230 : CountablyCompactSpace (sp7) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp24)))
private theorem fact1231 : CountablyCompactSpace (sp0) :=
  propLogic29 _ _ fact1230 («conditional_rule.closed-extension-countably-compact» (X := (sp7)))
private theorem fact1232 : ¬(FirstCountableTopology (sp0)) :=
  propLogic27 _ _ fact504 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact1233 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic43 _ _ _ fact1231 fact1232 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp0)))
private theorem fact1234 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic43 _ _ _ fact1229 fact1233 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp0)))
private theorem fact1235 : ¬(Finite (sp0)) :=
  propLogic27 _ _ fact502 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact1236 : Countable (sp0) :=
  propLogic29 _ _ fact503 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact1237 : ¬(SecondCountableTopology (sp0)) :=
  propLogic27 _ _ fact505 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact1238 : BaireSpace (sp0) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact1239 : T0Space (sp0) :=
  propLogic29 _ _ fact507 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact1240 : TopologyByExample.TDSpace (sp10) :=
  propLogic29 _ _ fact508 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1241 : Countable (sp10) :=
  propLogic29 _ _ fact528 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1242 : TopologyByExample.UltraconnectedSpace (sp35) :=
  propLogic15 _ («conditional_rule.open-extension-ultraconnected» (X := (sp55)))
private theorem fact1243 : TopologyByExample.UltraconnectedSpace (sp10) :=
  propLogic29 _ _ fact1242 («conditional_rule.closed-extension-ultraconnected» (X := (sp35)))
private theorem fact1244 : NormalSpace (sp10) :=
  propLogic1 _ _ fact1243 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp10)))
private theorem fact1245 : CountablyCompactSpace (sp35) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp55)))
private theorem fact1246 : CountablyCompactSpace (sp10) :=
  propLogic29 _ _ fact1245 («conditional_rule.closed-extension-countably-compact» (X := (sp35)))
private theorem fact1247 : ¬(FirstCountableTopology (sp10)) :=
  propLogic27 _ _ fact529 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1248 : ¬(PerfectlyNormalSpace (sp10)) :=
  propLogic43 _ _ _ fact1246 fact1247 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp10)))
private theorem fact1249 : ¬(T1Space (sp10)) :=
  propLogic108 _ _ _ _ fact1241 fact1244 fact1248 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp10)))
private theorem fact1250 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic27 _ _ fact524 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1251 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic23 _ _ fact1250 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp10)))
private theorem fact1252 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1253 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have _h2636 : Nonempty (sp55) := condition509
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp55)))
private theorem fact1254 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  propLogic21 _ _ fact1253 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1255 : ¬(T2Space (sp10)) :=
  propLogic31 _ _ _ fact1252 fact1254 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact1256 : TopologyByExample.DSpace (sp10) :=
  propLogic29 _ _ fact513 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1257 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic29 _ _ fact514 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1258 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic27 _ _ fact515 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1259 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic21 _ _ fact516 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1260 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic122 _ _ _ fact517 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1261 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic27 _ _ fact518 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1262 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic27 _ _ fact519 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1263 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic27 _ _ fact520 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1264 : CompactSpace (sp10) :=
  propLogic29 _ _ fact521 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1265 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic27 _ _ fact522 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1266 : ¬(PrespectralSpace (sp10)) :=
  propLogic27 _ _ fact523 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1267 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic27 _ _ fact525 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1268 : LocallyPathConnectedSpace (sp10) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp35)))
private theorem fact1269 : LocallyConnectedSpace (sp10) :=
  propLogic1 _ _ fact1268 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp10)))
private theorem fact1270 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic43 _ _ _ fact1269 fact1248 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp10)))
private theorem fact1271 : ¬(Finite (sp10)) :=
  propLogic27 _ _ fact527 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1272 : ¬(SecondCountableTopology (sp10)) :=
  propLogic27 _ _ fact530 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1273 : BaireSpace (sp10) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1274 : T0Space (sp10) :=
  propLogic29 _ _ fact532 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1275 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic14 _ _ fact533 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1276 : ¬(T1Space (sp27)) :=
  have _h2681 : Nonempty (sp52) := condition582
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1277 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h2684 : Nonempty (sp52) := condition582
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1278 : ¬(T2Space (sp27)) :=
  have _h2687 : Nonempty (sp52) := condition582
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1279 : TopologyByExample.DSpace (sp27) :=
  propLogic18 _ _ fact537 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1280 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic18 _ _ fact538 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1281 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic14 _ _ fact539 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1282 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic13 _ _ fact540 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1283 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic25 _ _ _ fact541 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1284 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic14 _ _ fact542 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1285 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic14 _ _ fact543 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1286 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic14 _ _ fact544 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1287 : ¬(CompactSpace (sp27)) :=
  propLogic14 _ _ fact545 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1288 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic14 _ _ fact546 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1289 : ¬(PrespectralSpace (sp27)) :=
  propLogic14 _ _ fact547 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1290 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic18 _ _ fact548 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1291 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic14 _ _ fact549 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1292 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h2716 : Nonempty (sp52) := condition582
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1293 : ¬(Finite (sp27)) :=
  propLogic14 _ _ fact551 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1294 : Countable (sp27) :=
  propLogic18 _ _ fact552 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1295 : ¬(FirstCountableTopology (sp27)) :=
  propLogic14 _ _ fact553 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1296 : ¬(SecondCountableTopology (sp27)) :=
  propLogic14 _ _ fact554 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1297 : BaireSpace (sp27) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1298 : T0Space (sp27) :=
  propLogic18 _ _ fact556 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1299 : TopologyByExample.TDSpace (sp58) :=
  propLogic29 _ _ Shared02.fact762 («conditional_rule.closed-extension-t-d» (X := (sp73)))
private theorem fact1300 : TopologyByExample.PathPreconnectedSpace (sp58) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp73)))
private theorem fact1301 : PreconnectedSpace (sp58) :=
  propLogic1 _ _ fact1300 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp58)))
private theorem fact1302 : TopologyByExample.HasIsolatedPoint (sp58) :=
  propLogic15 _ («conditional_rule.closed-extension-isolated-point» (X := (sp73)))
private theorem fact1303 : ¬(Finite (sp58)) :=
  propLogic27 _ _ Shared01.fact586 («conditional_rule.closed-extension-finite» (X := (sp73)))
private theorem fact1304 : ¬(Subsingleton (sp58)) :=
  propLogic23 _ _ fact1303 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp58)))
private theorem fact1305 : ¬(T1Space (sp58)) :=
  propLogic108 _ _ _ _ fact1301 fact1302 fact1304 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp58)))
private theorem fact1306 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp58)) :=
  propLogic23 _ _ fact1305 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp58)))
private theorem fact1307 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic2 _ _ fact1306 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp58)))
private theorem fact1308 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic27 _ _ Shared02.fact760 («conditional_rule.closed-extension-sober» (X := (sp73)))
private theorem fact1309 : ¬(T2Space (sp58)) :=
  propLogic23 _ _ fact1308 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp58)))
private theorem fact1310 : TopologyByExample.DSpace (sp58) :=
  propLogic29 _ _ Shared02.fact745 («conditional_rule.closed-extension-d-space» (X := (sp73)))
private theorem fact1311 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic29 _ _ Shared02.fact768 («conditional_rule.closed-extension-well-filtered» (X := (sp73)))
private theorem fact1312 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic21 _ _ Shared01.fact562 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp73)))
private theorem fact1313 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic122 _ _ _ Shared01.fact593 («conditional_rule.closed-extension-scott» (X := (sp73)))
private theorem fact1314 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic27 _ _ Shared01.fact565 («conditional_rule.closed-extension-b-space» (X := (sp73)))
private theorem fact1315 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic27 _ _ Shared01.fact564 («conditional_rule.closed-extension-c-space» (X := (sp73)))
private theorem fact1316 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic27 _ _ Shared02.fact747 («conditional_rule.closed-extension-core-compact» (X := (sp73)))
private theorem fact1317 : ¬(CompactSpace (sp58)) :=
  propLogic27 _ _ Shared02.fact731 («conditional_rule.closed-extension-compact» (X := (sp73)))
private theorem fact1318 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic27 _ _ Shared02.fact746 («conditional_rule.closed-extension-locally-compact» (X := (sp73)))
private theorem fact1319 : ¬(PrespectralSpace (sp58)) :=
  propLogic27 _ _ Shared01.fact579 («conditional_rule.closed-extension-compact-open-basis» (X := (sp73)))
private theorem fact1320 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic29 _ _ Shared02.fact744 («conditional_rule.closed-extension-coherent» (X := (sp73)))
private theorem fact1321 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic27 _ _ Shared01.fact591 («conditional_rule.closed-extension-noetherian» (X := (sp73)))
private theorem fact1322 : ¬(SecondCountableTopology (sp58)) :=
  propLogic27 _ _ Shared02.fact758 («conditional_rule.closed-extension-second-countable» (X := (sp73)))
private theorem fact1323 : ¬(IndiscreteTopology (sp58)) :=
  propLogic2 _ _ fact1322 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp58)))
private theorem fact1324 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic43 _ _ _ fact1301 fact1323 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp58)))
private theorem fact1325 : Countable (sp58) :=
  propLogic29 _ _ Shared02.fact725 («conditional_rule.closed-extension-countable» (X := (sp73)))
private theorem fact1326 : ¬(FirstCountableTopology (sp58)) :=
  propLogic27 _ _ Shared02.fact753 («conditional_rule.closed-extension-first-countable» (X := (sp73)))
private theorem fact1327 : BaireSpace (sp58) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp73)))
private theorem fact1328 : T0Space (sp58) :=
  propLogic29 _ _ Shared02.fact764 («conditional_rule.closed-extension-t0» (X := (sp73)))
private theorem fact1329 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic27 _ _ fact581 («conditional_rule.closed-extension-t-d» (X := (sp31)))
private theorem fact1330 : ¬(T1Space (sp9)) :=
  propLogic23 _ _ fact1329 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp9)))
private theorem fact1331 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp9)) :=
  propLogic23 _ _ fact1330 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp9)))
private theorem fact1332 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic2 _ _ fact1331 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp9)))
private theorem fact1333 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp31)))
private theorem fact1334 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp31)) :=
  have _h2803 : Nonempty (sp52) := condition582
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp52)))
private theorem fact1335 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic21 _ _ fact1334 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp31)))
private theorem fact1336 : ¬(T2Space (sp9)) :=
  propLogic31 _ _ _ fact1333 fact1335 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1337 : TopologyByExample.DSpace (sp9) :=
  propLogic29 _ _ fact586 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1338 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic29 _ _ fact587 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1339 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic27 _ _ fact588 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1340 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic21 _ _ fact589 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1341 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic122 _ _ _ fact590 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1342 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic27 _ _ fact591 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1343 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic27 _ _ fact592 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1344 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic27 _ _ fact593 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1345 : CompactSpace (sp9) :=
  propLogic29 _ _ fact594 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1346 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic27 _ _ fact595 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1347 : ¬(PrespectralSpace (sp9)) :=
  propLogic27 _ _ fact596 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1348 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic29 _ _ fact597 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1349 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic27 _ _ fact598 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1350 : LocallyPathConnectedSpace (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp31)))
private theorem fact1351 : LocallyConnectedSpace (sp9) :=
  propLogic1 _ _ fact1350 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp9)))
private theorem fact1352 : CountablyCompactSpace (sp31) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp52)))
private theorem fact1353 : CountablyCompactSpace (sp9) :=
  propLogic29 _ _ fact1352 («conditional_rule.closed-extension-countably-compact» (X := (sp31)))
private theorem fact1354 : ¬(FirstCountableTopology (sp9)) :=
  propLogic27 _ _ fact602 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1355 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic43 _ _ _ fact1353 fact1354 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp9)))
private theorem fact1356 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic43 _ _ _ fact1351 fact1355 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp9)))
private theorem fact1357 : ¬(Finite (sp9)) :=
  propLogic27 _ _ fact600 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1358 : Countable (sp9) :=
  propLogic29 _ _ fact601 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1359 : ¬(SecondCountableTopology (sp9)) :=
  propLogic27 _ _ fact603 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1360 : BaireSpace (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1361 : T0Space (sp9) :=
  propLogic29 _ _ fact605 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1362 : TopologyByExample.TDSpace (sp38) :=
  propLogic29 _ _ Shared02.fact763 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact1363 : Countable (sp38) :=
  propLogic29 _ _ Shared02.fact749 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1364 : TopologyByExample.UltraconnectedSpace (sp60) :=
  propLogic15 _ («conditional_rule.open-extension-ultraconnected» (X := (sp73)))
private theorem fact1365 : TopologyByExample.UltraconnectedSpace (sp38) :=
  propLogic29 _ _ fact1364 («conditional_rule.closed-extension-ultraconnected» (X := (sp60)))
private theorem fact1366 : NormalSpace (sp38) :=
  propLogic1 _ _ fact1365 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp38)))
private theorem fact1367 : CountablyCompactSpace (sp60) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp73)))
private theorem fact1368 : CountablyCompactSpace (sp38) :=
  propLogic29 _ _ fact1367 («conditional_rule.closed-extension-countably-compact» (X := (sp60)))
private theorem fact1369 : ¬(FirstCountableTopology (sp38)) :=
  propLogic27 _ _ Shared02.fact754 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1370 : ¬(PerfectlyNormalSpace (sp38)) :=
  propLogic43 _ _ _ fact1368 fact1369 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp38)))
private theorem fact1371 : ¬(T1Space (sp38)) :=
  propLogic108 _ _ _ _ fact1363 fact1366 fact1370 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp38)))
private theorem fact1372 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp38)) :=
  propLogic23 _ _ fact1371 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp38)))
private theorem fact1373 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic2 _ _ fact1372 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp38)))
private theorem fact1374 : TopologyByExample.PathPreconnectedSpace (sp38) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp60)))
private theorem fact1375 : TopologyByExample.PathPreconnectedSpace (sp60) :=
  propLogic15 _ («conditional_rule.open-extension-path-connected» (X := (sp73)))
private theorem fact1376 : ¬(Subsingleton (sp60)) :=
  propLogic23 _ _ fact218 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp60)))
private theorem fact1377 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp60)) :=
  propLogic42 _ _ _ fact1375 fact1376 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp60)))
private theorem fact1378 : ¬(TopologyByExample.ArcConnectedSpace (sp38)) :=
  propLogic21 _ _ fact1377 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp60)))
private theorem fact1379 : ¬(T2Space (sp38)) :=
  propLogic31 _ _ _ fact1374 fact1378 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp38)))
private theorem fact1380 : TopologyByExample.DSpace (sp38) :=
  propLogic29 _ _ Shared02.fact750 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1381 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic29 _ _ Shared02.fact769 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1382 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic27 _ _ Shared02.fact761 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1383 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic21 _ _ fact194 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1384 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic122 _ _ _ fact196 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1385 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic27 _ _ fact198 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1386 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic27 _ _ fact200 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1387 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic27 _ _ Shared02.fact748 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1388 : CompactSpace (sp38) :=
  propLogic29 _ _ fact186 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1389 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic27 _ _ Shared02.fact755 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1390 : ¬(PrespectralSpace (sp38)) :=
  propLogic27 _ _ fact205 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1391 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic29 _ _ fact207 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1392 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic27 _ _ fact209 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1393 : LocallyPathConnectedSpace (sp38) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp60)))
private theorem fact1394 : LocallyConnectedSpace (sp38) :=
  propLogic1 _ _ fact1393 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp38)))
private theorem fact1395 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic43 _ _ _ fact1394 fact1370 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp38)))
private theorem fact1396 : ¬(Finite (sp38)) :=
  propLogic27 _ _ fact218 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1397 : ¬(SecondCountableTopology (sp38)) :=
  propLogic27 _ _ Shared02.fact759 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1398 : BaireSpace (sp38) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1399 : T0Space (sp38) :=
  propLogic29 _ _ Shared02.fact765 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1400 : TopologyByExample.TDSpace (sp40) :=
  propLogic37 _ _ _ Shared02.fact897 Shared03.fact1807 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1401 : ¬(T1Space (sp40)) :=
  propLogic36 _ _ _ Shared03.fact1815 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1402 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic36 _ _ _ Shared00.fact964 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1403 : ¬(T2Space (sp40)) :=
  propLogic36 _ _ _ Shared00.fact981 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1404 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic36 _ _ _ Shared03.fact1794 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1405 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic36 _ _ _ Shared00.fact982 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1406 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic36 _ _ _ Shared00.fact974 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1407 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic34 _ _ _ Shared00.fact479 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1408 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic34 _ _ _ Shared00.fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1409 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic34 _ _ _ Shared00.fact490 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1410 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic34 _ _ _ Shared00.fact494 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1411 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic34 _ _ _ Shared02.fact858 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1412 : ¬(CompactSpace (sp40)) :=
  propLogic34 _ _ _ Shared02.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1413 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic34 _ _ _ Shared02.fact857 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1414 : ¬(PrespectralSpace (sp40)) :=
  propLogic34 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1415 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic36 _ _ _ Shared00.fact947 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1416 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic34 _ _ _ Shared02.fact883 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1417 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic34 _ _ _ Shared02.fact851 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1418 : ¬(Finite (sp40)) :=
  propLogic34 _ _ _ Shared00.fact507 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1419 : ¬(Countable (sp40)) :=
  propLogic34 _ _ _ Shared02.fact863 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1420 : FirstCountableTopology (sp40) :=
  propLogic37 _ _ _ Shared02.fact875 Shared03.fact1799 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1421 : ¬(SecondCountableTopology (sp40)) :=
  propLogic34 _ _ _ Shared02.fact892 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1422 : BaireSpace (sp40) :=
  propLogic37 _ _ _ Shared00.fact491 Shared03.fact1783 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1423 : T0Space (sp40) :=
  propLogic37 _ _ _ Shared02.fact901 Shared03.fact1813 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1424 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic14 _ _ fact606 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1425 : ¬(T1Space (sp6)) :=
  have _h2984 : Nonempty (sp25) := condition669
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact1426 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2987 : Nonempty (sp25) := condition669
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact1427 : ¬(T2Space (sp6)) :=
  have _h2990 : Nonempty (sp25) := condition669
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact1428 : TopologyByExample.DSpace (sp6) :=
  propLogic18 _ _ fact611 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1429 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic14 _ _ fact612 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1430 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic14 _ _ fact613 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1431 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic13 _ _ fact614 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1432 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic25 _ _ _ fact615 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1433 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic14 _ _ fact616 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1434 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic14 _ _ fact617 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1435 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic14 _ _ fact621 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1436 : ¬(CompactSpace (sp6)) :=
  propLogic14 _ _ fact623 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1437 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic14 _ _ fact625 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1438 : ¬(PrespectralSpace (sp6)) :=
  propLogic14 _ _ fact627 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1439 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic14 _ _ fact629 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1440 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic14 _ _ fact631 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1441 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h3019 : Nonempty (sp25) := condition669
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1442 : ¬(Finite (sp6)) :=
  propLogic14 _ _ fact633 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1443 : ¬(Countable (sp6)) :=
  propLogic14 _ _ fact635 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1444 : FirstCountableTopology (sp6) :=
  propLogic18 _ _ fact637 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1445 : ¬(SecondCountableTopology (sp6)) :=
  propLogic14 _ _ fact639 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1446 : BaireSpace (sp6) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1447 : T0Space (sp6) :=
  propLogic18 _ _ fact642 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1448 : TopologyByExample.TDSpace (sp33) :=
  propLogic18 _ _ fact643 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1449 : ¬(T1Space (sp33)) :=
  have _h3036 : Nonempty (sp57) := condition694
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact1450 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h3039 : Nonempty (sp57) := condition694
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact1451 : ¬(T2Space (sp33)) :=
  have _h3042 : Nonempty (sp57) := condition694
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact1452 : TopologyByExample.DSpace (sp33) :=
  propLogic18 _ _ fact647 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1453 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic14 _ _ fact648 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1454 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic14 _ _ fact649 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1455 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic13 _ _ fact650 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1456 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic25 _ _ _ fact651 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1457 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic14 _ _ fact652 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1458 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic14 _ _ fact653 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1459 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic14 _ _ fact654 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1460 : ¬(CompactSpace (sp33)) :=
  propLogic14 _ _ fact655 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1461 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic14 _ _ fact656 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1462 : ¬(PrespectralSpace (sp33)) :=
  propLogic14 _ _ fact657 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1463 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic14 _ _ fact658 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1464 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic14 _ _ fact659 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1465 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h3071 : Nonempty (sp57) := condition694
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1466 : ¬(Finite (sp33)) :=
  propLogic14 _ _ fact661 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1467 : ¬(Countable (sp33)) :=
  propLogic14 _ _ fact662 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1468 : FirstCountableTopology (sp33) :=
  propLogic18 _ _ fact663 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1469 : ¬(SecondCountableTopology (sp33)) :=
  propLogic14 _ _ fact664 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1470 : BaireSpace (sp33) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1471 : T0Space (sp33) :=
  propLogic18 _ _ fact666 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1472 : TopologyByExample.TDSpace (sp67) :=
  propLogic17 _ _ _ Shared02.fact897 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1473 : T1Space (sp67) :=
  propLogic17 _ _ _ Shared02.fact866 Shared03.fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1474 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h3090 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h3091 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic76 _ _ _ Shared03.fact19 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1475 : ¬(T2Space (sp67)) :=
  have _h3094 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h3095 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact24 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1476 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic17 _ _ _ Shared00.fact515 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1477 : TopologyByExample.SoberSpace (sp67) :=
  propLogic17 _ _ _ Shared02.fact855 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1478 : ¬(AlexandrovDiscrete (sp67)) :=
  have _h3102 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h3103 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact3 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1479 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  have _h3106 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h3107 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic24 _ _ _ _ _ Shared03.fact21 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1480 : ¬(TopologyByExample.BSpace (sp67)) :=
  have _h3110 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h3111 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact5 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1481 : ¬(TopologyByExample.CSpace (sp67)) :=
  have _h3114 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h3115 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact4 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1482 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h3118 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h3119 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact1 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1483 : ¬(Finite (sp67)) :=
  have _h3122 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h3123 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic12 _ _ _ Shared03.fact16 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1484 : BaireSpace (sp67) :=
  have _h3126 : Nonempty TopologyByExample.HalfDisc := condition618
  have _h3127 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition619
  propLogic71 _ _ _ _ _ _ _ Shared00.fact491 Shared03.fact7 Shared03.fact9 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1485 : TopologyByExample.TDSpace (sp15) :=
  propLogic18 _ _ fact1400 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1486 : Nonempty (sp40) := by
  have h3133 : Nonempty TopologyByExample.HalfDisc := condition618
  let : Nonempty TopologyByExample.HalfDisc := h3133
  have h3132 : Nonempty (sp40) := inferInstance
  exact h3132
private theorem fact1487 : ¬(T1Space (sp15)) :=
  have _h3134 : Nonempty (sp40) := condition1486
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact1488 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h3137 : Nonempty (sp40) := condition1486
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact1489 : ¬(T2Space (sp15)) :=
  have _h3140 : Nonempty (sp40) := condition1486
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact1490 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic14 _ _ fact1404 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact1491 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic14 _ _ fact1405 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact1492 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic14 _ _ fact1406 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact1493 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic14 _ _ fact1407 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact1494 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic14 _ _ fact1408 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact1495 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic14 _ _ fact1409 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact1496 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic14 _ _ fact1410 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact1497 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic14 _ _ fact1411 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact1498 : CompactSpace (sp15) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact1499 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic14 _ _ fact1413 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact1500 : ¬(PrespectralSpace (sp15)) :=
  propLogic14 _ _ fact1414 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact1501 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic14 _ _ fact1415 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact1502 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic14 _ _ fact1416 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact1503 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3169 : Nonempty (sp40) := condition1486
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1504 : ¬(Finite (sp15)) :=
  propLogic14 _ _ fact1418 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact1505 : ¬(Countable (sp15)) :=
  propLogic14 _ _ fact1419 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact1506 : FirstCountableTopology (sp15) :=
  propLogic18 _ _ fact1420 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact1507 : ¬(SecondCountableTopology (sp15)) :=
  propLogic14 _ _ fact1421 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact1508 : BaireSpace (sp15) :=
  propLogic18 _ _ fact1422 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact1509 : T0Space (sp15) :=
  propLogic18 _ _ fact1423 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact1510 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic27 _ _ fact667 («conditional_rule.closed-extension-t-d» (X := (sp8)))
private theorem fact1511 : ¬(T1Space (sp1)) :=
  propLogic23 _ _ fact1510 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1512 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic27 _ _ fact684 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1513 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic23 _ _ fact1512 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1514 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp8)))
private theorem fact1515 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h3196 : Nonempty (sp25) := condition669
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp25)))
private theorem fact1516 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic21 _ _ fact1515 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp8)))
private theorem fact1517 : ¬(T2Space (sp1)) :=
  propLogic31 _ _ _ fact1514 fact1516 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1518 : TopologyByExample.DSpace (sp1) :=
  propLogic29 _ _ fact673 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1519 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic27 _ _ fact674 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1520 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic27 _ _ fact675 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1521 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic21 _ _ fact676 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1522 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic122 _ _ _ fact677 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1523 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic27 _ _ fact678 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1524 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic27 _ _ fact679 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1525 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic27 _ _ fact680 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1526 : CompactSpace (sp1) :=
  propLogic29 _ _ fact681 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1527 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic27 _ _ fact682 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1528 : ¬(PrespectralSpace (sp1)) :=
  propLogic27 _ _ fact683 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1529 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic27 _ _ fact685 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1530 : PreconnectedSpace (sp1) :=
  propLogic1 _ _ fact1514 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact1531 : ¬(SecondCountableTopology (sp1)) :=
  propLogic27 _ _ fact690 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1532 : ¬(IndiscreteTopology (sp1)) :=
  propLogic2 _ _ fact1531 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp1)))
private theorem fact1533 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic43 _ _ _ fact1530 fact1532 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp1)))
private theorem fact1534 : ¬(Finite (sp1)) :=
  propLogic27 _ _ fact687 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1535 : ¬(Countable (sp1)) :=
  propLogic27 _ _ fact688 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1536 : FirstCountableTopology (sp1) :=
  propLogic29 _ _ fact689 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1537 : BaireSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1538 : T0Space (sp1) :=
  propLogic29 _ _ fact692 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1539 : TopologyByExample.TDSpace (sp11) :=
  propLogic29 _ _ fact693 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact1540 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp37)))
private theorem fact1541 : PreconnectedSpace (sp11) :=
  propLogic1 _ _ fact1540 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp11)))
private theorem fact1542 : TopologyByExample.HasIsolatedPoint (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-isolated-point» (X := (sp37)))
private theorem fact1543 : PreconnectedSpace (sp37) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (sp57)))
private theorem fact1544 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ Shared02.fact849 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact1545 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact1544 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1546 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic43 _ _ _ Shared00.fact475 fact1545 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
private theorem fact1547 : ¬(TotallyDisconnectedSpace (sp57)) :=
  propLogic34 _ _ _ fact1546 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1548 : ¬(TopologyByExample.HasDispersionPoint (sp37)) :=
  propLogic141 _ _ fact1547 («conditional_rule.open-extension-dispersion-point» (X := (sp57)))
private theorem fact1549 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
private theorem fact1550 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic142 _ _ _ fact1549 Shared02.fact889 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
private theorem fact1551 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact1550 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
private theorem fact1552 : ¬(CompletelyNormalSpace (sp57)) :=
  propLogic34 _ _ _ fact1551 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1553 : ¬(CompletelyNormalSpace (sp37)) :=
  propLogic14 _ _ fact1552 («conditional_rule.open-extension-completely-normal» (X := (sp57)))
private theorem fact1554 : ¬(TopologyByExample.BiconnectedSpace (sp37)) :=
  propLogic143 _ _ _ _ fact695 fact1548 fact1553 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp37)) (h1 := h1) (h3 := h3))
private theorem fact1555 : ¬(TopologyByExample.BiconnectedSpace (sp11)) :=
  propLogic144 _ _ _ fact1543 fact1554 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp37)))
private theorem fact1556 : ¬(Subsingleton (sp11)) :=
  propLogic23 _ _ fact1555 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp11)))
private theorem fact1557 : ¬(T1Space (sp11)) :=
  propLogic108 _ _ _ _ fact1541 fact1542 fact1556 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp11)))
private theorem fact1558 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic27 _ _ fact709 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1559 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic23 _ _ fact1558 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp11)))
private theorem fact1560 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp37)) :=
  have _h3285 : Nonempty (sp57) := condition694
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp57)))
private theorem fact1561 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic21 _ _ fact1560 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp37)))
private theorem fact1562 : ¬(T2Space (sp11)) :=
  propLogic31 _ _ _ fact1540 fact1561 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1563 : TopologyByExample.DSpace (sp11) :=
  propLogic29 _ _ fact698 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1564 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic27 _ _ fact699 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1565 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic27 _ _ fact700 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1566 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic21 _ _ fact701 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1567 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic122 _ _ _ fact702 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1568 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic27 _ _ fact703 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1569 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic27 _ _ fact704 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1570 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic27 _ _ fact705 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1571 : CompactSpace (sp11) :=
  propLogic29 _ _ fact706 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1572 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic27 _ _ fact707 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1573 : ¬(PrespectralSpace (sp11)) :=
  propLogic27 _ _ fact708 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1574 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic27 _ _ fact710 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1575 : ¬(SecondCountableTopology (sp11)) :=
  propLogic27 _ _ fact715 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1576 : ¬(IndiscreteTopology (sp11)) :=
  propLogic2 _ _ fact1575 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp11)))
private theorem fact1577 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic43 _ _ _ fact1541 fact1576 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp11)))
private theorem fact1578 : ¬(Finite (sp11)) :=
  propLogic27 _ _ fact712 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1579 : ¬(Countable (sp11)) :=
  propLogic27 _ _ fact713 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1580 : FirstCountableTopology (sp11) :=
  propLogic29 _ _ fact714 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1581 : BaireSpace (sp11) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1582 : T0Space (sp11) :=
  propLogic29 _ _ fact717 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1583 : TopologyByExample.TDSpace (sp48) :=
  propLogic18 _ _ fact1472 («conditional_rule.open-extension-t-d» (X := (sp67)))
private theorem fact1584 : ¬(T1Space (sp48)) :=
  have _h3332 : Nonempty (sp67) := condition668
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact1585 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h3335 : Nonempty (sp67) := condition668
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact1586 : ¬(T2Space (sp48)) :=
  have _h3338 : Nonempty (sp67) := condition668
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact1587 : TopologyByExample.DSpace (sp48) :=
  propLogic18 _ _ fact610 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact1588 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic18 _ _ fact1476 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact1589 : TopologyByExample.SoberSpace (sp48) :=
  propLogic18 _ _ fact1477 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact1590 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic14 _ _ fact1478 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact1591 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic14 _ _ fact1479 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact1592 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic14 _ _ fact1480 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact1593 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic14 _ _ fact1481 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact1594 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic14 _ _ fact620 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact1595 : CompactSpace (sp48) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact1596 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic14 _ _ fact624 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact1597 : ¬(PrespectralSpace (sp48)) :=
  propLogic14 _ _ fact626 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact1598 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic14 _ _ fact628 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact1599 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic14 _ _ fact630 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact1600 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h3367 : Nonempty (sp67) := condition668
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1601 : ¬(Finite (sp48)) :=
  propLogic14 _ _ fact1483 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact1602 : ¬(Countable (sp48)) :=
  propLogic14 _ _ fact634 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact1603 : FirstCountableTopology (sp48) :=
  propLogic18 _ _ fact636 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact1604 : ¬(SecondCountableTopology (sp48)) :=
  propLogic14 _ _ fact638 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact1605 : BaireSpace (sp48) :=
  propLogic18 _ _ fact1484 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact1606 : T0Space (sp48) :=
  propLogic18 _ _ fact641 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact1607 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic12 _ _ _ Shared03.fact1090 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1608 : ¬(T1Space (sp26)) :=
  propLogic19 _ _ _ Shared03.fact594 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1609 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic19 _ _ _ Shared03.fact574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1610 : ¬(T2Space (sp26)) :=
  propLogic19 _ _ _ Shared03.fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1611 : TopologyByExample.DSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact562 Shared03.fact1076 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1612 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact600 Shared03.fact1097 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1613 : TopologyByExample.SoberSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact587 Shared03.fact1089 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1614 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic12 _ _ _ Shared03.fact1053 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1615 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic12 _ _ _ Shared03.fact1086 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1616 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic12 _ _ _ Shared03.fact1056 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1617 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic12 _ _ _ Shared03.fact1064 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1618 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact559 Shared03.fact1070 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1619 : CompactSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact550 Shared03.fact1068 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1620 : LocallyCompactSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact575 Shared03.fact1082 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1621 : ¬(PrespectralSpace (sp26)) :=
  propLogic12 _ _ _ Shared03.fact1069 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1622 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic12 _ _ _ Shared03.fact1066 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1623 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic19 _ _ _ Shared03.fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1624 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic19 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1625 : ¬(Finite (sp26)) :=
  propLogic19 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1626 : ¬(Countable (sp26)) :=
  propLogic19 _ _ _ Shared03.fact561 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1627 : FirstCountableTopology (sp26) :=
  propLogic66 _ _ _ Shared03.fact569 Shared03.fact1079 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1628 : ¬(SecondCountableTopology (sp26)) :=
  propLogic19 _ _ _ Shared03.fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1629 : BaireSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact543 Shared03.fact1060 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1630 : T0Space (sp26) :=
  propLogic66 _ _ _ Shared03.fact593 Shared03.fact1091 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1631 : ¬(T1Space (sp14)) :=
  propLogic36 _ _ _ Shared03.fact995 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1632 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic36 _ _ _ Shared03.fact985 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1633 : ¬(T2Space (sp14)) :=
  propLogic36 _ _ _ Shared03.fact996 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1634 : TopologyByExample.DSpace (sp14) :=
  propLogic37 _ _ _ Shared00.fact1784 Shared03.fact981 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1635 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic37 _ _ _ Shared00.fact995 Shared03.fact997 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1636 : TopologyByExample.SoberSpace (sp14) :=
  propLogic37 _ _ _ Shared00.fact994 Shared03.fact990 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1637 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic36 _ _ _ Shared03.fact998 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1638 : ¬(Finite (sp14)) :=
  propLogic36 _ _ _ Shared03.fact982 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1639 : BaireSpace (sp14) :=
  propLogic37 _ _ _ Shared03.fact1348 Shared03.fact970 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1640 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic12 _ _ _ Shared03.fact345 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1641 : ¬(T1Space (sp22)) :=
  propLogic19 _ _ _ Shared03.fact594 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1642 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic19 _ _ _ Shared03.fact574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1643 : ¬(T2Space (sp22)) :=
  propLogic19 _ _ _ Shared03.fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1644 : TopologyByExample.DSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact562 Shared02.fact1161 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1645 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact600 Shared02.fact1184 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1646 : TopologyByExample.SoberSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact587 Shared02.fact1176 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1647 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic12 _ _ _ Shared02.fact1145 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1648 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact579 Shared02.fact1172 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1649 : TopologyByExample.BSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact536 Shared02.fact1146 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1650 : TopologyByExample.CSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact546 Shared02.fact1153 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1651 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact559 Shared03.fact298 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1652 : CompactSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact550 Shared03.fact287 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1653 : LocallyCompactSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact575 Shared03.fact324 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1654 : PrespectralSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact554 Shared02.fact1158 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1655 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic12 _ _ _ Shared03.fact281 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1656 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic19 _ _ _ Shared03.fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1657 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic19 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1658 : ¬(Finite (sp22)) :=
  propLogic19 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1659 : ¬(Countable (sp22)) :=
  propLogic19 _ _ _ Shared03.fact561 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1660 : FirstCountableTopology (sp22) :=
  propLogic66 _ _ _ Shared03.fact569 Shared03.fact1506 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1661 : ¬(SecondCountableTopology (sp22)) :=
  propLogic19 _ _ _ Shared03.fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1662 : BaireSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact543 Shared03.fact1501 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1663 : T0Space (sp22) :=
  propLogic66 _ _ _ Shared03.fact593 Shared03.fact350 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1664 : TopologyByExample.TDSpace (sp63) :=
  propLogic66 _ _ _ Shared02.fact897 Shared03.fact1806 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1665 : ¬(T1Space (sp63)) :=
  propLogic12 _ _ _ Shared03.fact916 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1666 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic12 _ _ _ Shared03.fact904 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1667 : ¬(T2Space (sp63)) :=
  propLogic12 _ _ _ Shared03.fact918 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1668 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic12 _ _ _ Shared03.fact896 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1669 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic12 _ _ _ Shared03.fact903 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1670 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic12 _ _ _ Shared03.fact910 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1671 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic19 _ _ _ Shared00.fact479 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1672 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic12 _ _ _ Shared03.fact898 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1673 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic19 _ _ _ Shared00.fact490 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1674 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic19 _ _ _ Shared00.fact494 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1675 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic19 _ _ _ Shared02.fact858 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1676 : ¬(CompactSpace (sp63)) :=
  propLogic19 _ _ _ Shared02.fact882 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1677 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic19 _ _ _ Shared02.fact857 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1678 : ¬(PrespectralSpace (sp63)) :=
  propLogic19 _ _ _ Shared02.fact852 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1679 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic66 _ _ _ Shared02.fact843 Shared02.fact439 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1680 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic19 _ _ _ Shared02.fact883 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1681 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic12 _ _ _ Shared03.fact923 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1682 : ¬(Finite (sp63)) :=
  propLogic12 _ _ _ Shared03.fact899 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1683 : ¬(Countable (sp63)) :=
  propLogic12 _ _ _ Shared03.fact894 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1684 : FirstCountableTopology (sp63) :=
  propLogic66 _ _ _ Shared02.fact875 Shared03.fact1798 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1685 : ¬(SecondCountableTopology (sp63)) :=
  propLogic12 _ _ _ Shared03.fact908 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1686 : BaireSpace (sp63) :=
  propLogic66 _ _ _ Shared00.fact491 Shared03.fact872 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1687 : T0Space (sp63) :=
  propLogic66 _ _ _ Shared02.fact901 Shared03.fact902 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1688 : TopologyByExample.TDSpace (sp62) :=
  propLogic18 _ _ Shared02.fact899 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1689 : Nonempty ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) := by
  have h3547 : Nonempty TopologyByExample.HalfDisc := condition618
  let : Nonempty TopologyByExample.HalfDisc := h3547
  have h3546 : Nonempty ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) := inferInstance
  exact h3546
private theorem fact1690 : ¬(T1Space (sp62)) :=
  have _h3548 : Nonempty ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) := condition1689
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1691 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3551 : Nonempty ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) := condition1689
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1692 : ¬(T2Space (sp62)) :=
  have _h3554 : Nonempty ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) := condition1689
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1693 : TopologyByExample.DSpace (sp62) :=
  propLogic18 _ _ Shared02.fact868 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1694 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic14 _ _ Shared02.fact904 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1695 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic14 _ _ Shared02.fact895 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1696 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic13 _ _ Shared02.fact828 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1697 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic25 _ _ _ Shared02.fact887 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1698 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic14 _ _ Shared02.fact834 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1699 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic14 _ _ Shared02.fact836 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1700 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic14 _ _ Shared02.fact859 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1701 : ¬(CompactSpace (sp62)) :=
  propLogic14 _ _ Shared01.fact1378 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1702 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic14 _ _ Shared02.fact878 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1703 : ¬(PrespectralSpace (sp62)) :=
  propLogic14 _ _ Shared02.fact853 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1704 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic18 _ _ Shared02.fact845 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1705 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic14 _ _ Shared02.fact884 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1706 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3583 : Nonempty ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) := condition1689
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1707 : ¬(Finite (sp62)) :=
  propLogic14 _ _ Shared02.fact873 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1708 : ¬(Countable (sp62)) :=
  propLogic14 _ _ Shared02.fact864 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1709 : FirstCountableTopology (sp62) :=
  propLogic18 _ _ Shared02.fact876 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1710 : ¬(SecondCountableTopology (sp62)) :=
  propLogic14 _ _ Shared02.fact893 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1711 : BaireSpace (sp62) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1712 : T0Space (sp62) :=
  propLogic18 _ _ Shared02.fact902 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1713 : TopologyByExample.TDSpace (sp70) :=
  propLogic29 _ _ Shared02.fact897 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1714 : ¬(T1Space (sp70)) :=
  have _h3600 : Nonempty TopologyByExample.HalfDisc := condition618
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1715 : ¬(TopologyByExample.KCSpace (sp70)) :=
  have _h3603 : Nonempty TopologyByExample.HalfDisc := condition618
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1716 : ¬(T2Space (sp70)) :=
  have _h3606 : Nonempty TopologyByExample.HalfDisc := condition618
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1717 : TopologyByExample.DSpace (sp70) :=
  propLogic29 _ _ Shared02.fact867 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1718 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic29 _ _ Shared00.fact515 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1719 : TopologyByExample.SoberSpace (sp70) :=
  propLogic29 _ _ Shared02.fact855 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1720 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic21 _ _ Shared00.fact479 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HalfDisc)))
private theorem fact1721 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic122 _ _ _ Shared00.fact512 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1722 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic27 _ _ Shared00.fact490 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1723 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic27 _ _ Shared00.fact494 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1724 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic27 _ _ Shared02.fact858 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1725 : ¬(CompactSpace (sp70)) :=
  propLogic27 _ _ Shared02.fact882 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1726 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic27 _ _ Shared02.fact857 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1727 : ¬(PrespectralSpace (sp70)) :=
  propLogic27 _ _ Shared02.fact852 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1728 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic29 _ _ Shared02.fact843 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1729 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic27 _ _ Shared02.fact883 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1730 : ¬(ZeroDimensionalSpace (sp70)) :=
  have _h3635 : Nonempty TopologyByExample.HalfDisc := condition618
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1731 : ¬(Finite (sp70)) :=
  propLogic27 _ _ Shared00.fact507 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1732 : ¬(Countable (sp70)) :=
  propLogic27 _ _ Shared02.fact863 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1733 : FirstCountableTopology (sp70) :=
  propLogic29 _ _ Shared02.fact875 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1734 : ¬(SecondCountableTopology (sp70)) :=
  propLogic27 _ _ Shared02.fact892 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1735 : BaireSpace (sp70) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1736 : T0Space (sp70) :=
  propLogic29 _ _ Shared02.fact901 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1737 : TopologyByExample.TDSpace (sp44) :=
  propLogic18 _ _ fact1664 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1738 : Nonempty (sp63) := by
  have h3653 : Nonempty TopologyByExample.HalfDisc := condition618
  let : Nonempty TopologyByExample.HalfDisc := h3653
  have h3652 : Nonempty (sp63) := inferInstance
  exact h3652
private theorem fact1739 : ¬(T1Space (sp44)) :=
  have _h3654 : Nonempty (sp63) := condition1738
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact1740 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h3657 : Nonempty (sp63) := condition1738
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact1741 : ¬(T2Space (sp44)) :=
  have _h3660 : Nonempty (sp63) := condition1738
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact1742 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic14 _ _ fact1668 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact1743 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic14 _ _ fact1669 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact1744 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic14 _ _ fact1670 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact1745 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic14 _ _ fact1671 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact1746 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic14 _ _ fact1672 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact1747 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic14 _ _ fact1673 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact1748 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic14 _ _ fact1674 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact1749 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic14 _ _ fact1675 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact1750 : CompactSpace (sp44) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact1751 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic14 _ _ fact1677 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact1752 : ¬(PrespectralSpace (sp44)) :=
  propLogic14 _ _ fact1678 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact1753 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic18 _ _ fact1679 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact1754 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic14 _ _ fact1680 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact1755 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h3689 : Nonempty (sp63) := condition1738
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1756 : ¬(Finite (sp44)) :=
  propLogic14 _ _ fact1682 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact1757 : ¬(Countable (sp44)) :=
  propLogic14 _ _ fact1683 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact1758 : FirstCountableTopology (sp44) :=
  propLogic18 _ _ fact1684 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact1759 : ¬(SecondCountableTopology (sp44)) :=
  propLogic14 _ _ fact1685 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact1760 : BaireSpace (sp44) :=
  propLogic18 _ _ fact1686 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact1761 : T0Space (sp44) :=
  propLogic18 _ _ fact1687 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact1762 : TopologyByExample.TDSpace (sp42) :=
  propLogic29 _ _ Shared02.fact900 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1763 : FirstCountableTopology (sp42) :=
  propLogic29 _ _ Shared02.fact877 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1764 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic29 _ _ Shared02.fact846 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1765 : BaireSpace (sp42) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1766 : TopologyByExample.PathPreconnectedSpace (sp42) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1767 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) :=
  have _h3717 : Nonempty ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) := condition1689
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))
private theorem fact1768 : ¬(TopologyByExample.ArcConnectedSpace (sp42)) :=
  propLogic21 _ _ fact1767 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1769 : ¬(T2Space (sp42)) :=
  propLogic31 _ _ _ fact1766 fact1768 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp42)))
private theorem fact1770 : ¬(T1Space (sp42)) :=
  propLogic145 _ _ _ _ _ fact1763 fact1764 fact1765 fact1769 (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (sp42)))
private theorem fact1771 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic27 _ _ Shared02.fact905 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1772 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic2 _ _ fact1771 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp42)))
private theorem fact1773 : TopologyByExample.DSpace (sp42) :=
  propLogic29 _ _ Shared02.fact869 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1774 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic27 _ _ Shared02.fact896 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1775 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic21 _ _ Shared02.fact829 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1776 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic122 _ _ _ Shared02.fact888 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1777 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic27 _ _ Shared02.fact835 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1778 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic27 _ _ Shared02.fact837 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1779 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic27 _ _ Shared02.fact860 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1780 : CompactSpace (sp42) :=
  propLogic29 _ _ Shared02.fact847 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1781 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic27 _ _ Shared02.fact879 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1782 : ¬(PrespectralSpace (sp42)) :=
  propLogic27 _ _ Shared02.fact854 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1783 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic27 _ _ Shared02.fact885 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1784 : PreconnectedSpace (sp42) :=
  propLogic1 _ _ fact1766 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp42)))
private theorem fact1785 : ¬(SecondCountableTopology (sp42)) :=
  propLogic27 _ _ Shared02.fact894 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1786 : ¬(IndiscreteTopology (sp42)) :=
  propLogic2 _ _ fact1785 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp42)))
private theorem fact1787 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic43 _ _ _ fact1784 fact1786 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp42)))
private theorem fact1788 : ¬(Finite (sp42)) :=
  propLogic27 _ _ Shared02.fact874 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1789 : ¬(Countable (sp42)) :=
  propLogic27 _ _ Shared02.fact865 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1790 : T0Space (sp42) :=
  propLogic29 _ _ Shared02.fact903 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))
private theorem fact1791 : TopologyByExample.TDSpace (sp72) :=
  propLogic18 _ _ Shared02.fact897 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1792 : ¬(T1Space (sp72)) :=
  have _h3765 : Nonempty TopologyByExample.HalfDisc := condition618
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1793 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h3768 : Nonempty TopologyByExample.HalfDisc := condition618
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1794 : ¬(T2Space (sp72)) :=
  have _h3771 : Nonempty TopologyByExample.HalfDisc := condition618
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1795 : TopologyByExample.DSpace (sp72) :=
  propLogic18 _ _ Shared02.fact867 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1796 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic18 _ _ Shared00.fact515 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1797 : TopologyByExample.SoberSpace (sp72) :=
  propLogic18 _ _ Shared02.fact855 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1798 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic14 _ _ Shared00.fact479 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact1799 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic14 _ _ Shared00.fact512 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1800 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic14 _ _ Shared00.fact490 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1801 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic14 _ _ Shared00.fact494 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1802 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  propLogic14 _ _ Shared02.fact858 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1803 : CompactSpace (sp72) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1804 : ¬(LocallyCompactSpace (sp72)) :=
  propLogic14 _ _ Shared02.fact857 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1805 : ¬(PrespectralSpace (sp72)) :=
  propLogic14 _ _ Shared02.fact852 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1806 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic18 _ _ Shared02.fact843 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1807 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic14 _ _ Shared02.fact883 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1808 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h3800 : Nonempty TopologyByExample.HalfDisc := condition618
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1809 : ¬(Finite (sp72)) :=
  propLogic14 _ _ Shared00.fact507 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1810 : ¬(Countable (sp72)) :=
  propLogic14 _ _ Shared02.fact863 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1811 : FirstCountableTopology (sp72) :=
  propLogic18 _ _ Shared02.fact875 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1812 : ¬(SecondCountableTopology (sp72)) :=
  propLogic14 _ _ Shared02.fact892 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1813 : BaireSpace (sp72) :=
  propLogic18 _ _ Shared00.fact491 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1814 : T0Space (sp72) :=
  propLogic18 _ _ Shared02.fact901 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1815 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic36 _ _ _ Shared00.fact1011 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1816 : ¬(T1Space (sp13)) :=
  propLogic34 _ _ _ Shared03.fact594 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1817 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic34 _ _ _ Shared03.fact574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1818 : ¬(T2Space (sp13)) :=
  propLogic34 _ _ _ Shared03.fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1819 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic36 _ _ _ Shared00.fact1005 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1820 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic36 _ _ _ Shared00.fact1013 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1821 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic36 _ _ _ Shared00.fact1010 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1822 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic36 _ _ _ Shared00.fact987 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1823 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic36 _ _ _ Shared00.fact1009 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1824 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic36 _ _ _ Shared00.fact990 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1825 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic36 _ _ _ Shared00.fact997 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1826 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic37 _ _ _ Shared03.fact559 Shared00.fact1004 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1827 : CompactSpace (sp13) :=
  propLogic37 _ _ _ Shared03.fact550 Shared00.fact1001 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1828 : LocallyCompactSpace (sp13) :=
  propLogic37 _ _ _ Shared03.fact575 Shared00.fact1007 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1829 : PrespectralSpace (sp13) :=
  propLogic37 _ _ _ Shared03.fact554 Shared00.fact1002 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1830 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic37 _ _ _ Shared03.fact547 Shared00.fact999 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1831 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic34 _ _ _ Shared03.fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1832 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic34 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1833 : ¬(Finite (sp13)) :=
  propLogic34 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1834 : ¬(Countable (sp13)) :=
  propLogic34 _ _ _ Shared03.fact561 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1835 : FirstCountableTopology (sp13) :=
  propLogic37 _ _ _ Shared03.fact569 Shared00.fact1006 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1836 : ¬(SecondCountableTopology (sp13)) :=
  propLogic34 _ _ _ Shared03.fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1837 : BaireSpace (sp13) :=
  propLogic37 _ _ _ Shared03.fact543 Shared00.fact996 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1838 : T0Space (sp13) :=
  propLogic37 _ _ _ Shared03.fact593 Shared00.fact1012 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1839 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic12 _ _ _ Shared01.fact1653 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1840 : ¬(T1Space (sp18)) :=
  propLogic19 _ _ _ Shared03.fact594 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1841 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic19 _ _ _ Shared03.fact574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1842 : ¬(T2Space (sp18)) :=
  propLogic19 _ _ _ Shared03.fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1843 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic12 _ _ _ Shared02.fact1660 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1844 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic12 _ _ _ Shared02.fact1671 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1845 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic12 _ _ _ Shared02.fact1667 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1846 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic12 _ _ _ Shared01.fact1619 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1847 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic66 _ _ _ Shared03.fact579 Shared02.fact1664 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1848 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic12 _ _ _ Shared01.fact1622 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1849 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic12 _ _ _ Shared01.fact1624 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1850 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic66 _ _ _ Shared03.fact559 Shared01.fact1640 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1851 : CompactSpace (sp18) :=
  propLogic66 _ _ _ Shared03.fact550 Shared01.fact1632 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1852 : LocallyCompactSpace (sp18) :=
  propLogic66 _ _ _ Shared03.fact575 Shared01.fact1647 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1853 : PrespectralSpace (sp18) :=
  propLogic66 _ _ _ Shared03.fact554 Shared01.fact1635 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1854 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic66 _ _ _ Shared03.fact547 Shared02.fact1658 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1855 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic19 _ _ _ Shared03.fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1856 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic19 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1857 : ¬(Finite (sp18)) :=
  propLogic19 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1858 : ¬(Countable (sp18)) :=
  propLogic19 _ _ _ Shared03.fact561 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1859 : FirstCountableTopology (sp18) :=
  propLogic66 _ _ _ Shared03.fact569 Shared02.fact1662 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1860 : ¬(SecondCountableTopology (sp18)) :=
  propLogic19 _ _ _ Shared03.fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1861 : BaireSpace (sp18) :=
  propLogic66 _ _ _ Shared03.fact543 Shared02.fact1656 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1862 : T0Space (sp18) :=
  propLogic66 _ _ _ Shared03.fact593 Shared02.fact1669 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1863 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic38 _ _ _ Shared03.fact1341 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1864 : ¬(T1Space (sp45)) :=
  propLogic35 _ _ _ Shared03.fact594 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1865 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic35 _ _ _ Shared03.fact574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1866 : ¬(T2Space (sp45)) :=
  propLogic35 _ _ _ Shared03.fact596 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1867 : TopologyByExample.DSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact562 Shared00.fact1784 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1868 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact600 Shared00.fact995 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1869 : TopologyByExample.SoberSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact587 Shared00.fact994 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1870 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic38 _ _ _ Shared03.fact1342 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1871 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact579 Shared03.fact771 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1872 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic38 _ _ _ Shared03.fact1345 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1873 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic38 _ _ _ Shared03.fact1344 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1874 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact559 Shared03.fact1358 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1875 : CompactSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact550 Shared02.fact1534 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1876 : LocallyCompactSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact575 Shared03.fact1357 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1877 : PrespectralSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact554 Shared03.fact1355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1878 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact547 Shared03.fact1717 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1879 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic35 _ _ _ Shared03.fact563 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1880 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic35 _ _ _ Shared03.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1881 : ¬(Finite (sp45)) :=
  propLogic35 _ _ _ Shared03.fact564 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1882 : ¬(Countable (sp45)) :=
  propLogic35 _ _ _ Shared03.fact561 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1883 : FirstCountableTopology (sp45) :=
  propLogic83 _ _ _ Shared03.fact569 Shared03.fact762 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1884 : ¬(SecondCountableTopology (sp45)) :=
  propLogic35 _ _ _ Shared03.fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1885 : BaireSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact543 Shared03.fact1348 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1886 : T0Space (sp45) :=
  propLogic83 _ _ _ Shared03.fact593 Shared03.fact784 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1887 : TopologyByExample.DSpace Bool :=
  propLogic1 _ _ Shared02.fact148 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Bool)))
private theorem fact1888 : TopologyByExample.AnticompactSpace Bool :=
  propLogic1 _ _ Shared03.fact531 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (Bool)))
private theorem fact1889 : TopologyByExample.CoherentSpace Bool :=
  propLogic0 _ _ fact1888 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (Bool)))
private theorem fact1890 : Countable Bool :=
  propLogic1 _ _ Shared03.fact531 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1891 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h3969 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h3970 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3969
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h3970
  have h3968 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3969
    let h_nonempty := h3970
    exact (inferInstance))
  exact h3968
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1892 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h3972 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h3972
private theorem fact1893 : ¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3971 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  have _h3973 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  propLogic35 _ _ _ Shared03.fact836 («conditional_rule.product-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1894 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := by
  have h3976 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3976
  have h3977 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  let : Nonempty TopologyByExample.TwoLimitSequence := h3977
  have h3975 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := inferInstance
  exact h3975
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1895 : Nonempty TopologyByExample.Gao.Space := by
  have h3979 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h3979
private theorem fact1896 : ¬(TopologyByExample.TDSpace (sp46)) :=
  have _h3978 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h3980 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic35 _ _ _ fact1893 («conditional_rule.product-t-d» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1897 : Countable TopologyByExample.Gao.Space := inferInstance
private theorem fact1898 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
private theorem fact1899 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic23 _ _ fact1898 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1900 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic43 _ _ _ fact1897 fact1899 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1901 : ¬(T1Space (sp46)) :=
  have _h3987 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h3988 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1900 («conditional_rule.product-t1» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1902 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1903 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
private theorem fact1904 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h3994 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic2 _ _ fact1903 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
private theorem fact1905 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Gao.Space) :=
  propLogic50 _ _ _ fact1902 fact1904 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem fact1906 : ¬(TopologyByExample.KCSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact1905 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1907 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h3998 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h3999 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic70 _ _ _ fact1906 («conditional_rule.product-kc-space-factors» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1908 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact1897 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1909 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic50 _ _ _ fact1908 fact1899 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1910 : ¬(T2Space (sp46)) :=
  have _h4006 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4007 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1909 («conditional_rule.product-t2» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1911 : ¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4011 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  have _h4012 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  propLogic35 _ _ _ Shared03.fact832 («conditional_rule.product-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1912 : ¬(TopologyByExample.DSpace (sp46)) :=
  have _h4014 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4015 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic35 _ _ _ fact1911 («conditional_rule.product-d-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1913 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  have _h4018 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4019 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic64 _ _ _ _ _ fact1905 («conditional_rule.product-well-filtered-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1914 : ¬(TopologyByExample.SoberSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact1905 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1915 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  have _h4024 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4025 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1914 («conditional_rule.product-sober» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1916 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
private theorem fact1917 : ¬(AlexandrovDiscrete TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact1916 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1918 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h4030 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4031 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1917 («conditional_rule.product-alexandrov» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1919 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4035 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  have _h4036 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  propLogic64 _ _ _ _ _ Shared03.fact1837 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1920 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h4038 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4039 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic39 _ _ _ _ _ fact1919 («conditional_rule.product-scott-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1921 : ¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4043 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  have _h4044 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  propLogic35 _ _ _ Shared03.fact831 («conditional_rule.product-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1922 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h4046 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4047 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic35 _ _ _ fact1921 («conditional_rule.product-b-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1923 : ¬(TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4051 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  have _h4052 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  propLogic38 _ _ _ Shared03.fact1822 («conditional_rule.product-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1924 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h4054 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4055 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic35 _ _ _ fact1923 («conditional_rule.product-c-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1925 : TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic6 _ _ _ Shared03.fact826 Shared03.fact1830 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1926 : TopologyByExample.CoreCompactSpace TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact1902 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1927 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic6 _ _ _ fact1925 fact1926 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1928 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic23 _ _ fact1898 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1929 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact1928 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1930 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact1929 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1931 : ¬(CompactSpace (sp46)) :=
  have _h4070 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4071 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1930 («conditional_rule.product-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1932 : LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic6 _ _ _ Shared03.fact825 Shared03.fact1829 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1933 : LocallyCompactSpace (sp46) :=
  propLogic6 _ _ _ fact1932 fact1902 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1934 : ¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4079 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  have _h4080 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  propLogic35 _ _ _ Shared03.fact830 («conditional_rule.product-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1935 : ¬(PrespectralSpace (sp46)) :=
  have _h4082 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4083 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic35 _ _ _ fact1934 («conditional_rule.product-compact-open-basis» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1936 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4087 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1891
  have _h4088 : Nonempty TopologyByExample.TwoLimitSequence := condition1892
  propLogic63 _ _ _ _ _ Shared03.fact1826 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1937 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  have _h4090 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4091 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic65 _ _ _ _ _ fact1936 («conditional_rule.product-coherent-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1938 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Gao.Space) :=
  propLogic23 _ _ fact1930 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1939 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  have _h4096 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4097 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1938 («conditional_rule.product-noetherian» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1940 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1941 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact1940 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1942 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic43 _ _ _ fact1941 fact1916 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1943 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h4104 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4105 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1942 («conditional_rule.product-zero-dimensional» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1944 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_anticompactSpace
private theorem fact1945 : ¬(Finite TopologyByExample.Gao.Space) :=
  propLogic23 _ _ fact1944 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1946 : ¬(Finite (sp46)) :=
  have _h4110 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4111 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic38 _ _ _ fact1945 («conditional_rule.product-finite» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1947 : Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic6 _ _ _ Shared03.fact828 Shared03.fact1832 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1948 : Countable (sp46) :=
  propLogic6 _ _ _ fact1947 fact1897 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1949 : FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic6 _ _ _ Shared03.fact1173 Shared03.fact1834 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1950 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
private theorem fact1951 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic1 _ _ fact1950 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
private theorem fact1952 : FirstCountableTopology (sp46) :=
  propLogic6 _ _ _ fact1949 fact1951 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1953 : SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic6 _ _ _ Shared03.fact1172 Shared03.fact1831 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1954 : SecondCountableTopology (sp46) :=
  propLogic6 _ _ _ fact1953 fact1950 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1955 : ¬(BaireSpace (sp46)) :=
  have _h4128 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1894
  have _h4129 : Nonempty TopologyByExample.Gao.Space := condition1895
  propLogic80 _ _ _ _ _ _ _ fact1904 («conditional_rule.product-baire-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1956 : T0Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic6 _ _ _ Shared03.fact838 Shared03.fact1839 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1957 : T0Space TopologyByExample.Gao.Space := inferInstance
private theorem fact1958 : T0Space (sp46) :=
  propLogic6 _ _ _ fact1956 fact1957 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1959 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic35 _ _ _ fact1896 («conditional_rule.sum-t-d» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1960 : ¬(T1Space (sp16)) :=
  propLogic35 _ _ _ fact1901 («conditional_rule.sum-t1» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1961 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic38 _ _ _ Shared01.fact462 («conditional_rule.sum-kc-space» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1962 : ¬(T2Space (sp16)) :=
  propLogic38 _ _ _ Shared01.fact468 («conditional_rule.sum-t2» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1963 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic35 _ _ _ fact1912 («conditional_rule.sum-d-space» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1964 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic38 _ _ _ Shared03.fact68 («conditional_rule.sum-well-filtered» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1965 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic38 _ _ _ Shared03.fact60 («conditional_rule.sum-sober» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1966 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic38 _ _ _ Shared03.fact27 («conditional_rule.sum-alexandrov» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1967 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic38 _ _ _ Shared03.fact57 («conditional_rule.sum-scott» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1968 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic38 _ _ _ Shared03.fact30 («conditional_rule.sum-b-space» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1969 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic38 _ _ _ Shared03.fact29 («conditional_rule.sum-c-space» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1970 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic83 _ _ _ fact1927 Shared03.fact35 («conditional_rule.sum-core-compact» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1971 : ¬(CompactSpace (sp16)) :=
  propLogic38 _ _ _ Shared03.fact40 («conditional_rule.sum-compact» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1972 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic38 _ _ _ Shared03.fact26 («conditional_rule.sum-locally-compact» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1973 : ¬(PrespectralSpace (sp16)) :=
  propLogic38 _ _ _ Shared03.fact42 («conditional_rule.sum-compact-open-basis» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1974 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic38 _ _ _ Shared03.fact38 («conditional_rule.sum-coherent» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1975 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic38 _ _ _ Shared03.fact55 («conditional_rule.sum-noetherian» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1976 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic38 _ _ _ Shared01.fact470 («conditional_rule.sum-zero-dimensional» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1977 : ¬(Finite (sp16)) :=
  propLogic38 _ _ _ Shared03.fact47 («conditional_rule.sum-finite» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1978 : Countable (sp16) :=
  propLogic83 _ _ _ fact1948 Shared03.fact34 («conditional_rule.sum-countable» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1979 : FirstCountableTopology (sp16) :=
  propLogic83 _ _ _ fact1952 Shared03.fact50 («conditional_rule.sum-first-countable» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1980 : SecondCountableTopology (sp16) :=
  propLogic83 _ _ _ fact1954 Shared03.fact49 («conditional_rule.sum-second-countable» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1981 : ¬(BaireSpace (sp16)) :=
  propLogic38 _ _ _ Shared03.fact397 («conditional_rule.sum-baire» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1982 : T0Space (sp16) :=
  propLogic83 _ _ _ fact1958 Shared03.fact64 («conditional_rule.sum-t0» (X := (sp46)) (Y := (TopologyByExample.CodedCylinderSpace.Point)))
-- 00001100000000000000000: sum(free-ultrafilter-topology, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (48 : Nat).testBit i.val) :=
  Core.mk_realises 48 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_true fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (48 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact23, realises5⟩
-- 11001100000000000000000: sum(telophase, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness7 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises7 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (51 : Nat).testBit i.val) :=
  Core.mk_realises 51 (dec_true fact24) (dec_true fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_true fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow7 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (51 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact47, realises7⟩
-- 00001100000010000000000: open-extension(sum(free-ultrafilter-topology, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness19 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) := ⟨fact48, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4144 : Nat).testBit i.val) :=
  Core.mk_realises 4144 (dec_false fact48) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_true fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact75, realises19⟩
-- 10001100000010000000000: open-extension(sum(telophase, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact76, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4145 : Nat).testBit i.val) :=
  Core.mk_realises 4145 (dec_true fact76) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_true fact81) (dec_true fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact100, realises20⟩
-- 10000000000111100000000: sum(fort-two-to-c, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact119, fact121, fact124, fact125, fact130, fact131, fact132, fact138, fact139, fact142, fact143, fact144, fact150, fact152, fact153, fact154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (30721 : Nat).testBit i.val) :=
  Core.mk_realises 30721 (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact119) (dec_false fact121) (dec_false fact124) (dec_false fact125) (dec_true fact130) (dec_true fact131) (dec_true fact132) (dec_true fact138) (dec_false fact139) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact150) (dec_false fact152) (dec_false fact153) (dec_false fact154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30721 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact156, realises52⟩
-- 00001100000000010000000: sum(spec-reals, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32816 : Nat).testBit i.val) :=
  Core.mk_realises 32816 (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_true fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact180, realises64⟩
-- 10001100000000010000000: sum(plane, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact181, fact182, fact185, fact190, fact191, fact192, fact193, fact195, fact197, fact199, fact201, fact202, fact203, fact204, fact206, fact208, fact210, fact217, fact219, fact220, fact221, fact222, fact223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32817 : Nat).testBit i.val) :=
  Core.mk_realises 32817 (dec_true fact181) (dec_false fact182) (dec_false fact185) (dec_false fact190) (dec_true fact191) (dec_true fact192) (dec_false fact193) (dec_false fact195) (dec_false fact197) (dec_false fact199) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact206) (dec_true fact208) (dec_false fact210) (dec_false fact217) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32817 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact224, realises65⟩
-- 11101100000000010000000: sum(plane, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32823 : Nat).testBit i.val) :=
  Core.mk_realises 32823 (dec_true fact225) (dec_true fact226) (dec_true fact227) (dec_false fact228) (dec_true fact229) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32823 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact248, realises67⟩
-- 11001110000000010000000: sum(erdos-space, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness70 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises70 : Core.studyRow ((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (32883 : Nat).testBit i.val) :=
  Core.mk_realises 32883 (dec_true fact249) (dec_true fact250) (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_true fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow70 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32883 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact272, realises70⟩
-- 00001100000010010000000: open-extension(sum(spec-reals, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact273, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36912 : Nat).testBit i.val) :=
  Core.mk_realises 36912 (dec_false fact273) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact297, realises81⟩
-- 10001100000010010000000: open-extension(sum(plane, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact298, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36913 : Nat).testBit i.val) :=
  Core.mk_realises 36913 (dec_true fact298) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact324, realises82⟩
-- 11001110000010010000000: sum(opc-arens-fort, one-point-compactification(erdos-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))))) := ⟨Shared03.fact1588, Shared03.fact1595, Shared03.fact1577, Shared03.fact1596, Shared03.fact1566, Shared03.fact1599, fact326, Shared03.fact1526, Shared03.fact1584, Shared03.fact1535, Shared03.fact1541, Shared03.fact1556, Shared03.fact1550, Shared03.fact1578, Shared03.fact1552, Shared03.fact1547, Shared03.fact1581, Shared03.fact1601, Shared03.fact1570, Shared03.fact1559, Shared03.fact1575, Shared03.fact1586, Shared03.fact1540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))) = (fun i ↦ (36979 : Nat).testBit i.val) :=
  Core.mk_realises 36979 (dec_true Shared03.fact1588) (dec_true Shared03.fact1595) (dec_false Shared03.fact1577) (dec_false Shared03.fact1596) (dec_true Shared03.fact1566) (dec_true Shared03.fact1599) (dec_true fact326) (dec_false Shared03.fact1526) (dec_false Shared03.fact1584) (dec_false Shared03.fact1535) (dec_false Shared03.fact1541) (dec_false Shared03.fact1556) (dec_true Shared03.fact1550) (dec_false Shared03.fact1578) (dec_false Shared03.fact1552) (dec_true Shared03.fact1547) (dec_false Shared03.fact1581) (dec_false Shared03.fact1601) (dec_false Shared03.fact1570) (dec_false Shared03.fact1559) (dec_false Shared03.fact1575) (dec_false Shared03.fact1586) (dec_false Shared03.fact1540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36979 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))), inferInstance, Shared03.fact1594, realises85⟩
-- 11101110000010010000000: one-point-compactification(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness86 : (TopologyByExample.TDSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (T1Space (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.KCSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(T2Space (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (OnePoint (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(FirstCountableTopology (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(SecondCountableTopology (OnePoint (TopologyByExample.ErdosSpace)))) ∧ (¬(BaireSpace (OnePoint (TopologyByExample.ErdosSpace)))) := ⟨Shared03.fact1582, Shared03.fact1564, fact327, Shared03.fact1573, Shared03.fact1565, Shared03.fact1598, fact325, Shared03.fact1525, Shared03.fact1583, Shared03.fact1534, Shared03.fact1533, Shared03.fact1555, Shared03.fact1549, Shared03.fact1532, Shared03.fact1551, Shared03.fact1546, Shared03.fact1580, Shared03.fact1600, Shared03.fact1569, Shared03.fact1558, Shared03.fact1574, Shared03.fact1585, Shared03.fact1539⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises86 : Core.studyRow (OnePoint (TopologyByExample.ErdosSpace)) = (fun i ↦ (36983 : Nat).testBit i.val) :=
  Core.mk_realises 36983 (dec_true Shared03.fact1582) (dec_true Shared03.fact1564) (dec_true fact327) (dec_false Shared03.fact1573) (dec_true Shared03.fact1565) (dec_true Shared03.fact1598) (dec_true fact325) (dec_false Shared03.fact1525) (dec_false Shared03.fact1583) (dec_false Shared03.fact1534) (dec_false Shared03.fact1533) (dec_false Shared03.fact1555) (dec_true Shared03.fact1549) (dec_false Shared03.fact1532) (dec_false Shared03.fact1551) (dec_true Shared03.fact1546) (dec_false Shared03.fact1580) (dec_false Shared03.fact1600) (dec_false Shared03.fact1569) (dec_false Shared03.fact1558) (dec_false Shared03.fact1574) (dec_false Shared03.fact1585) (dec_false Shared03.fact1539)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow86 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36983 : Nat).testBit i.val) :=
  ⟨(OnePoint (TopologyByExample.ErdosSpace)), inferInstance, Shared03.fact1593, realises86⟩
-- 00000000000111110000000: sum(either-or, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (63488 : Nat).testBit i.val) :=
  Core.mk_realises 63488 (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true fact339) (dec_true fact340) (dec_true fact341) (dec_true fact342) (dec_true fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63488 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact351, realises114⟩
-- 00001000000111110000000: sum(either-or, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness116 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises116 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (63504 : Nat).testBit i.val) :=
  Core.mk_realises 63504 (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_true fact364) (dec_true fact365) (dec_true fact366) (dec_true fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact375, realises116⟩
-- 11111110000000010100000: finite-support-ordinal-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness130 : (TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T1Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (T2Space TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space) ∧ (¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space)) ∧ (¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space)) := ⟨fact378, fact377, fact379, fact376, fact380, fact381, fact382, fact385, fact386, fact388, fact387, fact393, fact394, fact392, fact395, fact396, fact397, fact398, fact399, fact402, fact405, fact406, fact391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises130 : Core.studyRow (TopologyByExample.FiniteSupportOrdinalPower.Space) = (fun i ↦ (163967 : Nat).testBit i.val) :=
  Core.mk_realises 163967 (dec_true fact378) (dec_true fact377) (dec_true fact379) (dec_true fact376) (dec_true fact380) (dec_true fact381) (dec_true fact382) (dec_false fact385) (dec_false fact386) (dec_false fact388) (dec_false fact387) (dec_false fact393) (dec_false fact394) (dec_false fact392) (dec_false fact395) (dec_true fact396) (dec_false fact397) (dec_true fact398) (dec_false fact399) (dec_false fact402) (dec_false fact405) (dec_false fact406) (dec_false fact391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (163967 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FiniteSupportOrdinalPower.Space), inferInstance, fact407, realises130⟩
-- 00001100000000000001000: sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524336 : Nat).testBit i.val) :=
  Core.mk_realises 524336 (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_true fact412) (dec_true fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_true fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact431, realises136⟩
-- 10001100000000000001000: sum(poset-two-zeros, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524337 : Nat).testBit i.val) :=
  Core.mk_realises 524337 (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_true fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_true fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact455, realises137⟩
-- 11001100000000000001000: sum(two-limit-sequence, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524339 : Nat).testBit i.val) :=
  Core.mk_realises 524339 (dec_true fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_true fact460) (dec_true fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524339 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact479, realises138⟩
-- 00001100000010000001000: open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact480, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (528432 : Nat).testBit i.val) :=
  Core.mk_realises 528432 (dec_false fact480) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_true fact488) (dec_true fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_true fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_true fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact507, realises149⟩
-- 10001100000010000001000: open-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact508, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (528433 : Nat).testBit i.val) :=
  Core.mk_realises 528433 (dec_true fact508) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_true fact513) (dec_true fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_true fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact532, realises150⟩
-- 00001100000000010001000: sum(nat-top-scott, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557104 : Nat).testBit i.val) :=
  Core.mk_realises 557104 (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_true fact537) (dec_true fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_true fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_true fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557104 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact556, realises171⟩
-- 10001100000000010001000: sum(rationals, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (557105 : Nat).testBit i.val) :=
  Core.mk_realises 557105 (dec_true fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_true fact561) (dec_true fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_true fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_true fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557105 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact580, realises172⟩
-- 11101100000000010001000: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨Shared02.fact762, Shared02.fact726, Shared02.fact767, Shared01.fact597, Shared02.fact745, Shared02.fact768, Shared02.fact760, Shared01.fact562, Shared01.fact593, Shared01.fact565, Shared01.fact564, Shared02.fact747, Shared02.fact731, Shared02.fact746, Shared01.fact579, Shared02.fact744, Shared01.fact591, Shared01.fact600, Shared01.fact586, Shared02.fact725, Shared02.fact753, Shared02.fact758, Shared02.fact736⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (557111 : Nat).testBit i.val) :=
  Core.mk_realises 557111 (dec_true Shared02.fact762) (dec_true Shared02.fact726) (dec_true Shared02.fact767) (dec_false Shared01.fact597) (dec_true Shared02.fact745) (dec_true Shared02.fact768) (dec_false Shared02.fact760) (dec_false Shared01.fact562) (dec_false Shared01.fact593) (dec_false Shared01.fact565) (dec_false Shared01.fact564) (dec_false Shared02.fact747) (dec_false Shared02.fact731) (dec_false Shared02.fact746) (dec_false Shared01.fact579) (dec_true Shared02.fact744) (dec_false Shared01.fact591) (dec_false Shared01.fact600) (dec_false Shared01.fact586) (dec_true Shared02.fact725) (dec_false Shared02.fact753) (dec_false Shared02.fact758) (dec_false Shared02.fact736)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, Shared02.fact764, realises174⟩
-- 00001100000010010001000: open-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact581, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (561200 : Nat).testBit i.val) :=
  Core.mk_realises 561200 (dec_false fact581) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_true fact586) (dec_true fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_true fact594) (dec_false fact595) (dec_false fact596) (dec_true fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_true fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact605, realises187⟩
-- 10001100000010010001000: open-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared02.fact763, Shared02.fact766, fact184, fact189, Shared02.fact750, Shared02.fact769, Shared02.fact761, fact194, fact196, fact198, fact200, Shared02.fact748, fact186, Shared02.fact755, fact205, fact207, fact209, fact216, fact218, Shared02.fact749, Shared02.fact754, Shared02.fact759, Shared02.fact737⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (561201 : Nat).testBit i.val) :=
  Core.mk_realises 561201 (dec_true Shared02.fact763) (dec_false Shared02.fact766) (dec_false fact184) (dec_false fact189) (dec_true Shared02.fact750) (dec_true Shared02.fact769) (dec_false Shared02.fact761) (dec_false fact194) (dec_false fact196) (dec_false fact198) (dec_false fact200) (dec_false Shared02.fact748) (dec_true fact186) (dec_false Shared02.fact755) (dec_false fact205) (dec_true fact207) (dec_false fact209) (dec_false fact216) (dec_false fact218) (dec_true Shared02.fact749) (dec_false Shared02.fact754) (dec_false Shared02.fact759) (dec_false Shared02.fact737)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared02.fact765, realises188⟩
-- 00001000000000000000100: sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact606, fact607, fact608, fact609, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact621, fact623, fact625, fact627, fact629, fact631, fact632, fact633, fact635, fact637, fact639, fact640⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  Core.mk_realises 1048592 (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact621) (dec_false fact623) (dec_false fact625) (dec_false fact627) (dec_false fact629) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact635) (dec_true fact637) (dec_false fact639) (dec_false fact640)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact642, realises213⟩
-- 11001000000000000000100: sum(half-disc, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  Core.mk_realises 1048595 (dec_true fact643) (dec_true fact644) (dec_false fact645) (dec_false fact646) (dec_true fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_true fact663) (dec_false fact664) (dec_false fact665)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact666, realises215⟩
-- 00001000000010000000100: open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact667, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  Core.mk_realises 1052688 (dec_false fact667) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_true fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_true fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_true fact689) (dec_false fact690) (dec_false fact691)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact692, realises222⟩
-- 10001000000010000000100: open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact693, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  Core.mk_realises 1052689 (dec_true fact693) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_true fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_true fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_true fact714) (dec_false fact715) (dec_false fact716)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact717, realises223⟩
-- 10000000000111000000100: sum(either-or, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared02.fact1412, Shared02.fact1418, fact718, fact719, Shared02.fact1402, fact720, fact721, fact722, fact723, fact724, fact725, Shared02.fact1398, Shared02.fact1393, fact726, fact727, fact728, fact729, fact730, fact731, Shared02.fact1400, Shared02.fact1406, Shared02.fact1407, fact732⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  Core.mk_realises 1062913 (dec_true Shared02.fact1412) (dec_false Shared02.fact1418) (dec_false fact718) (dec_false fact719) (dec_false Shared02.fact1402) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_true Shared02.fact1398) (dec_true Shared02.fact1393) (dec_true fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false Shared02.fact1400) (dec_true Shared02.fact1406) (dec_false Shared02.fact1407) (dec_false fact732)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared02.fact1414, realises236⟩
-- 00000000100111100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness258 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact742, fact744, fact746, fact748, fact750, fact752, fact754, fact756, fact758, fact760, fact761, fact762, fact764, fact766, fact768, fact769⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises258 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  Core.mk_realises 1079552 (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact742) (dec_true fact744) (dec_false fact746) (dec_false fact748) (dec_true fact750) (dec_true fact752) (dec_true fact754) (dec_true fact756) (dec_false fact758) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact764) (dec_true fact766) (dec_false fact768) (dec_false fact769)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact771, realises258⟩
-- 00000000111111100000100: sum(either-or, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  Core.mk_realises 1081088 (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_true fact780) (dec_true fact781) (dec_true fact782) (dec_true fact783) (dec_true fact784) (dec_true fact785) (dec_true fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792) (dec_false fact793) (dec_false fact794)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact795, realises261⟩
-- 10000001111111100000100: sum(nat-upper-alexandrov, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness262 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises262 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  Core.mk_realises 1081217 (dec_true fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_true fact803) (dec_true fact804) (dec_true fact805) (dec_true fact806) (dec_true fact807) (dec_true fact808) (dec_true fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_true fact816) (dec_false fact817) (dec_false fact818)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact819, realises262⟩
-- 00000000100101010000100: sum(either-or, sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness284 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact820, fact821, fact822, fact823, Shared02.fact780, Shared02.fact823, Shared02.fact814, fact824, Shared02.fact801, fact825, fact826, fact827, fact828, fact829, fact830, Shared02.fact775, fact831, fact832, fact833, fact834, Shared02.fact790, Shared02.fact808, fact835⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises284 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  Core.mk_realises 1091840 (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false Shared02.fact780) (dec_false Shared02.fact823) (dec_false Shared02.fact814) (dec_false fact824) (dec_true Shared02.fact801) (dec_false fact825) (dec_false fact826) (dec_true fact827) (dec_false fact828) (dec_true fact829) (dec_false fact830) (dec_true Shared02.fact775) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true Shared02.fact790) (dec_false Shared02.fact808) (dec_false fact835)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow284 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, Shared02.fact820, realises284⟩
-- 00000000101101010000100: sum(either-or, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness286 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises286 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  Core.mk_realises 1092864 (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_true fact844) (dec_false fact845) (dec_true fact846) (dec_true fact847) (dec_false fact848) (dec_true fact849) (dec_false fact850) (dec_true fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856) (dec_false fact857) (dec_false fact858)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow286 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact859, realises286⟩
-- 00000000100111010000100: open-extension(sum(either-or, sum(real-scott, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness292 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact860, fact864, fact865, fact866, Shared02.fact781, Shared02.fact824, Shared02.fact815, fact867, Shared02.fact802, fact868, fact869, fact870, Shared02.fact777, fact871, fact872, Shared02.fact776, fact873, fact874, fact875, fact876, Shared02.fact791, Shared02.fact809, fact877⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises292 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  Core.mk_realises 1095936 (dec_false fact860) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false Shared02.fact781) (dec_false Shared02.fact824) (dec_false Shared02.fact815) (dec_false fact867) (dec_true Shared02.fact802) (dec_false fact868) (dec_false fact869) (dec_true fact870) (dec_true Shared02.fact777) (dec_true fact871) (dec_false fact872) (dec_true Shared02.fact776) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true Shared02.fact791) (dec_false Shared02.fact809) (dec_false fact877)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow292 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, Shared02.fact821, realises292⟩
-- 00000000101111010000100: open-extension(sum(either-or, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness294 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact878, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises294 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  Core.mk_realises 1096960 (dec_false fact878) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_true fact887) (dec_false fact888) (dec_true fact889) (dec_true fact890) (dec_true fact891) (dec_true fact892) (dec_false fact893) (dec_true fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_true fact899) (dec_false fact900) (dec_false fact901)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow294 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact902, realises294⟩
-- 00000000100111110000100: sum(either-or, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness310 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises310 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  Core.mk_realises 1112320 (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_true fact911) (dec_false fact912) (dec_false fact913) (dec_true fact914) (dec_true fact915) (dec_true fact916) (dec_true fact917) (dec_true fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_true fact923) (dec_false fact924) (dec_false fact925)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow310 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact926, realises310⟩
-- 10001110000000000000110: product(erdos-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness329 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact927, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises329 : Core.studyRow ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  Core.mk_realises 3145841 (dec_true fact927) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_true fact933) (dec_true fact934) (dec_true fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_true fact950) (dec_false fact951)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow329 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact952, realises329⟩
-- 11111110000000010000110: erdos-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness378 : (TopologyByExample.TDSpace TopologyByExample.ErdosSpace) ∧ (T1Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ErdosSpace) ∧ (T2Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ErdosSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(CompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ErdosSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace)) ∧ (¬(Finite TopologyByExample.ErdosSpace)) ∧ (¬(Countable TopologyByExample.ErdosSpace)) ∧ (FirstCountableTopology TopologyByExample.ErdosSpace) ∧ (SecondCountableTopology TopologyByExample.ErdosSpace) ∧ (¬(BaireSpace TopologyByExample.ErdosSpace)) := ⟨Shared00.fact411, Shared03.fact1563, Shared03.fact1571, Shared03.fact1545, Shared00.fact403, Shared00.fact414, Shared03.fact1553, Shared00.fact385, Shared00.fact412, Shared00.fact388, Shared00.fact397, Shared03.fact1554, Shared03.fact1567, Shared03.fact1531, Shared00.fact387, Shared00.fact398, Shared03.fact1579, Shared03.fact1520, Shared03.fact1568, Shared03.fact1557, Shared00.fact405, Shared03.fact1527, Shared03.fact1538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises378 : Core.studyRow (TopologyByExample.ErdosSpace) = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  Core.mk_realises 3178623 (dec_true Shared00.fact411) (dec_true Shared03.fact1563) (dec_true Shared03.fact1571) (dec_true Shared03.fact1545) (dec_true Shared00.fact403) (dec_true Shared00.fact414) (dec_true Shared03.fact1553) (dec_false Shared00.fact385) (dec_false Shared00.fact412) (dec_false Shared00.fact388) (dec_false Shared00.fact397) (dec_false Shared03.fact1554) (dec_false Shared03.fact1567) (dec_false Shared03.fact1531) (dec_false Shared00.fact387) (dec_true Shared00.fact398) (dec_false Shared03.fact1579) (dec_false Shared03.fact1520) (dec_false Shared03.fact1568) (dec_false Shared03.fact1557) (dec_true Shared00.fact405) (dec_true Shared03.fact1527) (dec_false Shared03.fact1538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow378 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosSpace), inferInstance, Shared03.fact1592, realises378⟩
-- 10001110000010010000110: open-extension(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness385 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) := ⟨fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises385 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)) = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  Core.mk_realises 3182705 (dec_true fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957) (dec_true fact958) (dec_true fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_true fact965) (dec_false fact966) (dec_false fact967) (dec_true fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_true fact973) (dec_true fact974) (dec_false fact975)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow385 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)), inferInstance, fact976, realises385⟩
-- 10001110000101000000001: product(gillman-jerison-lambda, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness532 : (TopologyByExample.TDSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact980, fact982, fact983, fact984, fact986, fact989, fact991, fact994, fact996, fact999, fact1000, fact1003, fact1007, fact1008, fact1014, fact1015, fact1017, fact1018, fact1021, fact1024, fact1025, fact1026, fact1030⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises532 : Core.studyRow ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  Core.mk_realises 4204657 (dec_true fact980) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_true fact986) (dec_true fact989) (dec_true fact991) (dec_false fact994) (dec_false fact996) (dec_false fact999) (dec_false fact1000) (dec_true fact1003) (dec_false fact1007) (dec_true fact1008) (dec_false fact1014) (dec_false fact1015) (dec_false fact1017) (dec_false fact1018) (dec_false fact1021) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1030)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow532 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1032, realises532⟩
-- 10000000000111100000001: sum(fort-two-to-c, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness566 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1056⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises566 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  Core.mk_realises 4225025 (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044) (dec_true fact1045) (dec_true fact1046) (dec_true fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1056)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow566 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1057, realises566⟩
-- 11001110000111100000001: product(fort-two-to-c, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness572 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1058, fact1059, fact1061, fact1062, fact1064, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises572 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  Core.mk_realises 4225139 (dec_true fact1058) (dec_true fact1059) (dec_false fact1061) (dec_false fact1062) (dec_true fact1064) (dec_true fact1067) (dec_true fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_true fact1073) (dec_true fact1074) (dec_true fact1075) (dec_true fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_true fact1084)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow572 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1085, realises572⟩
-- 10001110000101010000001: closed-extension(gillman-jerison-lambda)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness615 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) := ⟨fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises615 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)) = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  Core.mk_realises 4237425 (dec_true fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1090) (dec_true fact1091) (dec_true fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_true fact1097) (dec_false fact1098) (dec_true fact1099) (dec_false fact1100) (dec_true fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_true fact1109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow615 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)), inferInstance, fact1110, realises615⟩
-- 11111110000101010000001: gillman-jerison-lambda
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness616 : (TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda) ∧ (T1Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda) ∧ (T2Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(CompactSpace TopologyByExample.GillmanJerisonLambda)) ∧ (LocallyCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Finite TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Countable TopologyByExample.GillmanJerisonLambda)) ∧ (¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (BaireSpace TopologyByExample.GillmanJerisonLambda) := ⟨fact979, fact978, fact987, fact977, fact985, fact988, fact990, fact993, fact995, fact998, fact997, fact1002, fact1006, fact1001, fact1013, fact1101, fact1016, fact1012, fact1020, fact1023, fact992, fact1019, fact1029⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises616 : Core.studyRow (TopologyByExample.GillmanJerisonLambda) = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  Core.mk_realises 4237439 (dec_true fact979) (dec_true fact978) (dec_true fact987) (dec_true fact977) (dec_true fact985) (dec_true fact988) (dec_true fact990) (dec_false fact993) (dec_false fact995) (dec_false fact998) (dec_false fact997) (dec_true fact1002) (dec_false fact1006) (dec_true fact1001) (dec_false fact1013) (dec_true fact1101) (dec_false fact1016) (dec_false fact1012) (dec_false fact1020) (dec_false fact1023) (dec_false fact992) (dec_false fact1019) (dec_true fact1029)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow616 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.GillmanJerisonLambda), inferInstance, fact1031, realises616⟩
-- 00000000000111110000001: sum(either-or, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness647 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises647 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  Core.mk_realises 4257792 (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_true fact1123) (dec_true fact1124) (dec_true fact1125) (dec_true fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_true fact1133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow647 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1134, realises647⟩
-- 00001110000111110000001: sum(either-or, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness652 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises652 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  Core.mk_realises 4257904 (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_true fact1139) (dec_true fact1140) (dec_true fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true fact1146) (dec_true fact1147) (dec_true fact1148) (dec_true fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow652 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1158, realises652⟩
-- 11111110000111110100001: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness672 : (TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (LocallyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (PrespectralSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (BaireSpace TopologyByExample.FortTwoToC.Space) := ⟨fact105, fact104, fact140, fact103, fact1063, fact1066, fact1065, fact118, fact120, fact123, fact122, fact129, fact113, fact128, fact137, fact1159, fact141, fact136, fact116, fact149, fact151, fact115, fact1055⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises672 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  Core.mk_realises 4388991 (dec_true fact105) (dec_true fact104) (dec_true fact140) (dec_true fact103) (dec_true fact1063) (dec_true fact1066) (dec_true fact1065) (dec_false fact118) (dec_false fact120) (dec_false fact123) (dec_false fact122) (dec_true fact129) (dec_true fact113) (dec_true fact128) (dec_true fact137) (dec_true fact1159) (dec_false fact141) (dec_true fact136) (dec_false fact116) (dec_false fact149) (dec_false fact151) (dec_false fact115) (dec_true fact1055)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow672 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact155, realises672⟩
-- 00001100000000000001001: closed-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness677 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises677 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  Core.mk_realises 4718640 (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_true fact1164) (dec_true fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_true fact1179) (dec_false fact1180) (dec_false fact1181) (dec_true fact1182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow677 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1183, realises677⟩
-- 10001100000000000001001: closed-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness678 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises678 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  Core.mk_realises 4718641 (dec_true fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_true fact1188) (dec_true fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_true fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow678 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1207, realises678⟩
-- 00001100000010000001001: closed-extension(open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness688 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1208, fact1209, fact1211, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1210, fact1227, fact1234, fact1235, fact1236, fact1232, fact1237, fact1238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises688 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  Core.mk_realises 4722736 (dec_false fact1208) (dec_false fact1209) (dec_false fact1211) (dec_false fact1215) (dec_true fact1216) (dec_true fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1210) (dec_false fact1227) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236) (dec_false fact1232) (dec_false fact1237) (dec_true fact1238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow688 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1239, realises688⟩
-- 10001100000010000001001: closed-extension(open-extension(sum(poset-two-zeros, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness689 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1240, fact1249, fact1251, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1250, fact1267, fact1270, fact1271, fact1241, fact1247, fact1272, fact1273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises689 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  Core.mk_realises 4722737 (dec_true fact1240) (dec_false fact1249) (dec_false fact1251) (dec_false fact1255) (dec_true fact1256) (dec_true fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_true fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1250) (dec_false fact1267) (dec_false fact1270) (dec_false fact1271) (dec_true fact1241) (dec_false fact1247) (dec_false fact1272) (dec_true fact1273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow689 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1274, realises689⟩
-- 00001100000000010001001: closed-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness707 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises707 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  Core.mk_realises 4751408 (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_true fact1279) (dec_true fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_true fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_true fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow707 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1298, realises707⟩
-- 10001100000000010001001: closed-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness708 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact1299, fact1305, fact1307, fact1309, fact1310, fact1311, fact1308, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1324, fact1303, fact1325, fact1326, fact1322, fact1327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises708 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  Core.mk_realises 4751409 (dec_true fact1299) (dec_false fact1305) (dec_false fact1307) (dec_false fact1309) (dec_true fact1310) (dec_true fact1311) (dec_false fact1308) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_true fact1320) (dec_false fact1321) (dec_false fact1324) (dec_false fact1303) (dec_true fact1325) (dec_false fact1326) (dec_false fact1322) (dec_true fact1327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow708 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact1328, realises708⟩
-- 00001100000010010001001: closed-extension(open-extension(sum(nat-top-scott, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness720 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1329, fact1330, fact1332, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1356, fact1357, fact1358, fact1354, fact1359, fact1360⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises720 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  Core.mk_realises 4755504 (dec_false fact1329) (dec_false fact1330) (dec_false fact1332) (dec_false fact1336) (dec_true fact1337) (dec_true fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_false fact1349) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_false fact1354) (dec_false fact1359) (dec_true fact1360)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow720 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1361, realises720⟩
-- 10001100000010010001001: closed-extension(open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness721 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1362, fact1371, fact1373, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1395, fact1396, fact1363, fact1369, fact1397, fact1398⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises721 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  Core.mk_realises 4755505 (dec_true fact1362) (dec_false fact1371) (dec_false fact1373) (dec_false fact1379) (dec_true fact1380) (dec_true fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_true fact1388) (dec_false fact1389) (dec_false fact1390) (dec_true fact1391) (dec_false fact1392) (dec_false fact1395) (dec_false fact1396) (dec_true fact1363) (dec_false fact1369) (dec_false fact1397) (dec_true fact1398)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow721 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1399, realises721⟩
-- 10000000000000000000101: sum(half-disc, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness742 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises742 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  Core.mk_realises 5242881 (dec_true fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_true fact1420) (dec_false fact1421) (dec_true fact1422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow742 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1423, realises742⟩
-- 00001000000000000000101: closed-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness743 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises743 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  Core.mk_realises 5242896 (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_true fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_true fact1444) (dec_false fact1445) (dec_true fact1446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow743 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1447, realises743⟩
-- 10001000000000000000101: closed-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness744 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises744 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  Core.mk_realises 5242897 (dec_true fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_true fact1468) (dec_false fact1469) (dec_true fact1470)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow744 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1471, realises744⟩
-- 11001110000000000000101: product(half-disc, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness747 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1472, fact1473, fact1474, fact1475, fact610, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact620, fact622, fact624, fact626, fact628, fact630, fact1482, fact1483, fact634, fact636, fact638, fact1484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises747 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  Core.mk_realises 5242995 (dec_true fact1472) (dec_true fact1473) (dec_false fact1474) (dec_false fact1475) (dec_true fact610) (dec_true fact1476) (dec_true fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact620) (dec_false fact622) (dec_false fact624) (dec_false fact626) (dec_false fact628) (dec_false fact630) (dec_false fact1482) (dec_false fact1483) (dec_false fact634) (dec_true fact636) (dec_false fact638) (dec_true fact1484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow747 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact641, realises747⟩
-- 10000000000010000000101: open-extension(sum(half-disc, product(closed-ray-omega-one, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness750 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1485, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises750 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  Core.mk_realises 5246977 (dec_true fact1485) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_true fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_false fact1507) (dec_true fact1508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow750 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1509, realises750⟩
-- 00001000000010000000101: closed-extension(open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness751 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1510, fact1511, fact1513, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1512, fact1529, fact1533, fact1534, fact1535, fact1536, fact1531, fact1537⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises751 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  Core.mk_realises 5246992 (dec_false fact1510) (dec_false fact1511) (dec_false fact1513) (dec_false fact1517) (dec_true fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_true fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1512) (dec_false fact1529) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_false fact1531) (dec_true fact1537)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow751 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1538, realises751⟩
-- 10001000000010000000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness752 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1539, fact1557, fact1559, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1558, fact1574, fact1577, fact1578, fact1579, fact1580, fact1575, fact1581⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises752 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  Core.mk_realises 5246993 (dec_true fact1539) (dec_false fact1557) (dec_false fact1559) (dec_false fact1562) (dec_true fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1558) (dec_false fact1574) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_true fact1580) (dec_false fact1575) (dec_true fact1581)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow752 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1582, realises752⟩
-- 10001110000010000000101: open-extension(product(half-disc, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness754 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises754 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  Core.mk_realises 5247089 (dec_true fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_true fact1603) (dec_false fact1604) (dec_true fact1605)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow754 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1606, realises754⟩
-- 00001110000111000000101: sum(either-or, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness772 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises772 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  Core.mk_realises 5257328 (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_true fact1611) (dec_true fact1612) (dec_true fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_true fact1618) (dec_true fact1619) (dec_true fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_true fact1627) (dec_false fact1628) (dec_true fact1629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow772 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1630, realises772⟩
-- 00001110100111100000101: sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness803 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact733, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact741, fact743, fact745, fact747, fact749, fact751, fact753, fact755, fact757, fact759, fact1637, fact1638, fact763, fact765, fact767, fact1639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises803 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  Core.mk_realises 5273968 (dec_false fact733) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636) (dec_false fact741) (dec_true fact743) (dec_false fact745) (dec_false fact747) (dec_true fact749) (dec_true fact751) (dec_true fact753) (dec_true fact755) (dec_false fact757) (dec_false fact759) (dec_false fact1637) (dec_false fact1638) (dec_false fact763) (dec_true fact765) (dec_false fact767) (dec_true fact1639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow803 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact770, realises803⟩
-- 00001110111111100000101: sum(either-or, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness807 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises807 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  Core.mk_realises 5275504 (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_true fact1644) (dec_true fact1645) (dec_true fact1646) (dec_false fact1647) (dec_true fact1648) (dec_true fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652) (dec_true fact1653) (dec_true fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_true fact1660) (dec_false fact1661) (dec_true fact1662)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow807 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1663, realises807⟩
-- 10000000000000010000101: sum(half-disc, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness811 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises811 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  Core.mk_realises 5275649 (dec_true fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_true fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_true fact1684) (dec_false fact1685) (dec_true fact1686)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow811 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1687, realises811⟩
-- 10001000000000010000101: closed-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness813 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1688, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises813 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  Core.mk_realises 5275665 (dec_true fact1688) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_true fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_true fact1709) (dec_false fact1710) (dec_true fact1711)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow813 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1712, realises813⟩
-- 10001110000000010000101: closed-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness815 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) := ⟨fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises815 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  Core.mk_realises 5275761 (dec_true fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_true fact1717) (dec_true fact1718) (dec_true fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_true fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_true fact1733) (dec_false fact1734) (dec_true fact1735)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow815 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)), inferInstance, fact1736, realises815⟩
-- 11111110000000010000101: half-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness816 : (TopologyByExample.TDSpace TopologyByExample.HalfDisc) ∧ (T1Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSpace TopologyByExample.HalfDisc) ∧ (T2Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.DSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.SoberSpace TopologyByExample.HalfDisc) ∧ (¬(AlexandrovDiscrete TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(CompactSpace TopologyByExample.HalfDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(PrespectralSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HalfDisc) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HalfDisc)) ∧ (¬(Finite TopologyByExample.HalfDisc)) ∧ (¬(Countable TopologyByExample.HalfDisc)) ∧ (FirstCountableTopology TopologyByExample.HalfDisc) ∧ (¬(SecondCountableTopology TopologyByExample.HalfDisc)) ∧ (BaireSpace TopologyByExample.HalfDisc) := ⟨Shared02.fact897, Shared02.fact866, Shared02.fact842, Shared02.fact841, Shared02.fact867, Shared00.fact515, Shared02.fact855, Shared00.fact479, Shared00.fact512, Shared00.fact490, Shared00.fact494, Shared02.fact858, Shared02.fact882, Shared02.fact857, Shared02.fact852, Shared02.fact843, Shared02.fact883, Shared02.fact851, Shared00.fact507, Shared02.fact863, Shared02.fact875, Shared02.fact892, Shared00.fact491⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises816 : Core.studyRow (TopologyByExample.HalfDisc) = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  Core.mk_realises 5275775 (dec_true Shared02.fact897) (dec_true Shared02.fact866) (dec_true Shared02.fact842) (dec_true Shared02.fact841) (dec_true Shared02.fact867) (dec_true Shared00.fact515) (dec_true Shared02.fact855) (dec_false Shared00.fact479) (dec_false Shared00.fact512) (dec_false Shared00.fact490) (dec_false Shared00.fact494) (dec_false Shared02.fact858) (dec_false Shared02.fact882) (dec_false Shared02.fact857) (dec_false Shared02.fact852) (dec_true Shared02.fact843) (dec_false Shared02.fact883) (dec_false Shared02.fact851) (dec_false Shared00.fact507) (dec_false Shared02.fact863) (dec_true Shared02.fact875) (dec_false Shared02.fact892) (dec_true Shared00.fact491)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow816 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HalfDisc), inferInstance, Shared02.fact901, realises816⟩
-- 10000000000010010000101: open-extension(sum(half-disc, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness819 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1737, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises819 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  Core.mk_realises 5279745 (dec_true fact1737) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_true fact1750) (dec_false fact1751) (dec_false fact1752) (dec_true fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_true fact1758) (dec_false fact1759) (dec_true fact1760)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow819 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1761, realises819⟩
-- 10001000000010010000101: closed-extension(open-extension(sum(half-disc, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness821 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1762, fact1770, fact1772, fact1769, fact1773, fact1771, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1764, fact1783, fact1787, fact1788, fact1789, fact1763, fact1785, fact1765⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises821 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  Core.mk_realises 5279761 (dec_true fact1762) (dec_false fact1770) (dec_false fact1772) (dec_false fact1769) (dec_true fact1773) (dec_false fact1771) (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_true fact1780) (dec_false fact1781) (dec_false fact1782) (dec_true fact1764) (dec_false fact1783) (dec_false fact1787) (dec_false fact1788) (dec_false fact1789) (dec_true fact1763) (dec_false fact1785) (dec_true fact1765)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow821 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1790, realises821⟩
-- 10001110000010010000101: open-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness823 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) := ⟨fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises823 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  Core.mk_realises 5279857 (dec_true fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_true fact1795) (dec_true fact1796) (dec_true fact1797) (dec_false fact1798) (dec_false fact1799) (dec_false fact1800) (dec_false fact1801) (dec_false fact1802) (dec_true fact1803) (dec_false fact1804) (dec_false fact1805) (dec_true fact1806) (dec_false fact1807) (dec_false fact1808) (dec_false fact1809) (dec_false fact1810) (dec_true fact1811) (dec_false fact1812) (dec_true fact1813)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow823 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)), inferInstance, fact1814, realises823⟩
-- 00000000000111110000101: sum(either-or, product(closed-ray-omega-one, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness863 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises863 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  Core.mk_realises 5306368 (dec_false fact1815) (dec_false fact1816) (dec_false fact1817) (dec_false fact1818) (dec_false fact1819) (dec_false fact1820) (dec_false fact1821) (dec_false fact1822) (dec_false fact1823) (dec_false fact1824) (dec_false fact1825) (dec_true fact1826) (dec_true fact1827) (dec_true fact1828) (dec_true fact1829) (dec_true fact1830) (dec_false fact1831) (dec_false fact1832) (dec_false fact1833) (dec_false fact1834) (dec_true fact1835) (dec_false fact1836) (dec_true fact1837)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow863 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1838, realises863⟩
-- 00000000100111110000101: sum(either-or, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness869 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1839, fact1840, fact1841, fact1842, fact1843, fact1844, fact1845, fact1846, fact1847, fact1848, fact1849, fact1850, fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises869 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  Core.mk_realises 5306624 (dec_false fact1839) (dec_false fact1840) (dec_false fact1841) (dec_false fact1842) (dec_false fact1843) (dec_false fact1844) (dec_false fact1845) (dec_false fact1846) (dec_true fact1847) (dec_false fact1848) (dec_false fact1849) (dec_true fact1850) (dec_true fact1851) (dec_true fact1852) (dec_true fact1853) (dec_true fact1854) (dec_false fact1855) (dec_false fact1856) (dec_false fact1857) (dec_false fact1858) (dec_true fact1859) (dec_false fact1860) (dec_true fact1861)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow869 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1862, realises869⟩
-- 00001110100111110000101: sum(either-or, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness870 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1863, fact1864, fact1865, fact1866, fact1867, fact1868, fact1869, fact1870, fact1871, fact1872, fact1873, fact1874, fact1875, fact1876, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883, fact1884, fact1885⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises870 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  Core.mk_realises 5306736 (dec_false fact1863) (dec_false fact1864) (dec_false fact1865) (dec_false fact1866) (dec_true fact1867) (dec_true fact1868) (dec_true fact1869) (dec_false fact1870) (dec_true fact1871) (dec_false fact1872) (dec_false fact1873) (dec_true fact1874) (dec_true fact1875) (dec_true fact1876) (dec_true fact1877) (dec_true fact1878) (dec_false fact1879) (dec_false fact1880) (dec_false fact1881) (dec_false fact1882) (dec_true fact1883) (dec_false fact1884) (dec_true fact1885)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow870 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1886, realises870⟩
-- 11111111111111111111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1116 : (TopologyByExample.TDSpace Bool) ∧ (T1Space Bool) ∧ (TopologyByExample.KCSpace Bool) ∧ (T2Space Bool) ∧ (TopologyByExample.DSpace Bool) ∧ (TopologyByExample.WellFilteredSpace Bool) ∧ (TopologyByExample.SoberSpace Bool) ∧ (AlexandrovDiscrete Bool) ∧ (TopologyByExample.ScottTopologySpace Bool) ∧ (TopologyByExample.BSpace Bool) ∧ (TopologyByExample.CSpace Bool) ∧ (TopologyByExample.CoreCompactSpace Bool) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (PrespectralSpace Bool) ∧ (TopologyByExample.CoherentSpace Bool) ∧ (TopologicalSpace.NoetherianSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (Finite Bool) ∧ (Countable Bool) ∧ (FirstCountableTopology Bool) ∧ (SecondCountableTopology Bool) ∧ (BaireSpace Bool) := ⟨Shared03.fact591, Shared02.fact148, Shared03.fact598, Shared03.fact585, fact1887, Shared03.fact599, Shared03.fact586, Shared03.fact532, Shared03.fact578, Shared03.fact535, Shared03.fact545, Shared03.fact558, Shared03.fact549, Shared03.fact557, Shared03.fact553, fact1889, Shared03.fact552, Shared00.fact473, Shared03.fact531, fact1890, Shared03.fact568, Shared03.fact567, Shared03.fact542⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1116 : Core.studyRow (Bool) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared03.fact591) (dec_true Shared02.fact148) (dec_true Shared03.fact598) (dec_true Shared03.fact585) (dec_true fact1887) (dec_true Shared03.fact599) (dec_true Shared03.fact586) (dec_true Shared03.fact532) (dec_true Shared03.fact578) (dec_true Shared03.fact535) (dec_true Shared03.fact545) (dec_true Shared03.fact558) (dec_true Shared03.fact549) (dec_true Shared03.fact557) (dec_true Shared03.fact553) (dec_true fact1889) (dec_true Shared03.fact552) (dec_true Shared00.fact473) (dec_true Shared03.fact531) (dec_true fact1890) (dec_true Shared03.fact568) (dec_true Shared03.fact567) (dec_true Shared03.fact542)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared03.fact590, realises1116⟩
-- 00000000000101000001110: product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1123 : (¬(TopologyByExample.TDSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T1Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T2Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(CompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (LocallyCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(PrespectralSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(Finite (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (Countable (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (FirstCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (SecondCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(BaireSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) := ⟨fact1896, fact1901, fact1907, fact1910, fact1912, fact1913, fact1915, fact1918, fact1920, fact1922, fact1924, fact1927, fact1931, fact1933, fact1935, fact1937, fact1939, fact1943, fact1946, fact1948, fact1952, fact1954, fact1955⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1123 : Core.studyRow (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  Core.mk_realises 3680256 (dec_false fact1896) (dec_false fact1901) (dec_false fact1907) (dec_false fact1910) (dec_false fact1912) (dec_false fact1913) (dec_false fact1915) (dec_false fact1918) (dec_false fact1920) (dec_false fact1922) (dec_false fact1924) (dec_true fact1927) (dec_false fact1931) (dec_true fact1933) (dec_false fact1935) (dec_false fact1937) (dec_false fact1939) (dec_false fact1943) (dec_false fact1946) (dec_true fact1948) (dec_true fact1952) (dec_true fact1954) (dec_false fact1955)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)), inferInstance, fact1958, realises1123⟩
-- 00000000000100000001110: sum(product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space), coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1273 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T1Space ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨fact1959, fact1960, fact1961, fact1962, fact1963, fact1964, fact1965, fact1966, fact1967, fact1968, fact1969, fact1970, fact1971, fact1972, fact1973, fact1974, fact1975, fact1976, fact1977, fact1978, fact1979, fact1980, fact1981⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1273 : Core.studyRow ((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3672064 : Nat).testBit i.val) :=
  Core.mk_realises 3672064 (dec_false fact1959) (dec_false fact1960) (dec_false fact1961) (dec_false fact1962) (dec_false fact1963) (dec_false fact1964) (dec_false fact1965) (dec_false fact1966) (dec_false fact1967) (dec_false fact1968) (dec_false fact1969) (dec_true fact1970) (dec_false fact1971) (dec_false fact1972) (dec_false fact1973) (dec_false fact1974) (dec_false fact1975) (dec_false fact1976) (dec_false fact1977) (dec_true fact1978) (dec_true fact1979) (dec_true fact1980) (dec_false fact1981)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3672064 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) ⊕ (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, fact1982, realises1273⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
