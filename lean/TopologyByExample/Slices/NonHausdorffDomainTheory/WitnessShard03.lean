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
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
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
public import TopologyByExample.Theorems.LinesWithOrigins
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
private noncomputable abbrev sp0 := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp1 := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp2 := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private noncomputable abbrev sp8 := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp13 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp14 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp15 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp16 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp17 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp18 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp19 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp20 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp21 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp22 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp23 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp25 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp26 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp28 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp29 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp33 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp35 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp37 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp39 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp40 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp41 := (TopologyByExample.FortTwoToC.Space) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp42 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp43 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp44 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp45 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp46 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp47 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp48 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp49 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp50 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp51 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp52 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp53 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp54 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp55 := (TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp56 := TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp57 := TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp58 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp59 := TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point
private noncomputable abbrev sp60 := (OnePoint TopologyByExample.ArensFort) ⊕ (OnePoint (TopologyByExample.ErdosSpace))
private noncomputable abbrev sp61 := (TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp62 := (TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp63 := (TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp64 := (TopologyByExample.ErdosSpace) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)
private noncomputable abbrev sp67 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev sp68 := (TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp69 := OnePoint (TopologyByExample.ErdosSpace)
private theorem fact0 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
private theorem fact1 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact2 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact3 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact4 : TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact5 : TopologyByExample.TDSpace (sp41) :=
  propLogic84 _ _ _ fact4 Shared01.fact628 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(T1Space (sp41)) :=
  propLogic86 _ _ _ Shared01.fact630 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic86 _ _ _ Shared01.fact621 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(T2Space (sp41)) :=
  propLogic86 _ _ _ Shared01.fact632 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic86 _ _ _ Shared01.fact616 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic86 _ _ _ Shared01.fact633 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic86 _ _ _ Shared01.fact627 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact13 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
private theorem fact14 : ¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact15 : ¬(Finite TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact16 : ¬(DiscreteTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic55 _ _ _ fact12 fact15 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact17 : ¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space) :=
  propLogic3 _ _ _ fact3 fact16 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact18 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic83 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact20 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic83 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ _ fact4 fact17 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact22 : ¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact23 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic83 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic83 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : WeaklyLocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact26 : RegularSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ _ fact2 fact25 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact27 : LocallyCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic6 _ _ _ fact26 fact25 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact28 : TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact29 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic84 _ _ _ fact28 Shared01.fact614 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : CompactSpace (sp41) :=
  propLogic84 _ _ _ fact12 Shared01.fact611 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : LocallyCompactSpace (sp41) :=
  propLogic84 _ _ _ fact27 Shared01.fact622 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.hereditarilyParacompactSpace
private theorem fact33 : ParacompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact34 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
private theorem fact35 : ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space :=
  propLogic113 _ _ _ _ fact33 fact2 fact34 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact36 : PrespectralSpace TopologyByExample.FortTwoToC.Space :=
  propLogic31 _ _ _ fact35 fact27 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact37 : PrespectralSpace (sp41) :=
  propLogic84 _ _ _ fact36 Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic86 _ _ _ Shared01.fact610 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic35 _ _ _ fact39 fact15 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic83 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic86 _ _ _ Shared01.fact634 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : ¬(Finite (sp41)) :=
  propLogic83 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : FrechetUrysohnSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.corson-compact-implies-frechet-urysohn» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact45 : TopologyByExample.RadialSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact46 : ¬(Cardinal.mk TopologyByExample.FortTwoToC.Space ≤ Cardinal.continuum) :=
  propLogic114 _ _ _ _ fact12 fact2 fact13 (fun _ _ h3 ↦ «conditional_rule.compact-t2-cardinality-at-most-c-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)) (h3 := h3))
private theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic95 _ _ _ _ fact2 fact45 fact46 (fun _ _ _ ↦ «conditional_rule.t2-radial-separable-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact48 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact49 : ¬(Countable (sp41)) :=
  propLogic83 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact50 : ¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space) :=
  propLogic115 _ _ _ _ fact12 fact3 fact46 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact51 : ¬(FirstCountableTopology (sp41)) :=
  propLogic83 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact52 : ¬(SecondCountableTopology (sp41)) :=
  propLogic83 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact53 : ¬(BaireSpace (sp41)) :=
  propLogic86 _ _ _ Shared01.fact608 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact54 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact55 : T0Space (sp41) :=
  propLogic84 _ _ _ fact54 Shared01.fact629 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact56 : TopologyByExample.TDSpace (sp64) :=
  propLogic23 _ _ _ Shared03.fact241 Shared00.fact463 («conditional_rule.sum-t-d» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact57 : T1Space (sp64) :=
  propLogic23 _ _ _ Shared03.fact216 Shared00.fact453 («conditional_rule.sum-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact58 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic20 _ _ _ Shared00.fact459 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact59 : ¬(T2Space (sp64)) :=
  propLogic20 _ _ _ Shared00.fact466 («conditional_rule.sum-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact60 : TopologyByExample.DSpace (sp64) :=
  propLogic23 _ _ _ Shared03.fact237 Shared00.fact454 («conditional_rule.sum-d-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact61 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic23 _ _ _ Shared03.fact244 Shared00.fact467 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact62 : TopologyByExample.SoberSpace (sp64) :=
  propLogic23 _ _ _ Shared03.fact234 Shared00.fact462 («conditional_rule.sum-sober» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact63 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic26 _ _ _ Shared03.fact219 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic26 _ _ _ Shared03.fact242 («conditional_rule.sum-scott» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact65 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic26 _ _ _ Shared03.fact222 («conditional_rule.sum-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact66 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic26 _ _ _ Shared03.fact231 («conditional_rule.sum-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact67 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic26 _ _ _ Shared03.fact235 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact68 : ¬(CompactSpace (sp64)) :=
  propLogic26 _ _ _ Shared03.fact233 («conditional_rule.sum-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact69 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic26 _ _ _ Shared03.fact230 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact70 : ¬(PrespectralSpace (sp64)) :=
  propLogic26 _ _ _ Shared03.fact221 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic23 _ _ _ Shared03.fact232 Shared00.fact443 («conditional_rule.sum-coherent» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact72 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic26 _ _ _ Shared03.fact240 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic26 _ _ _ Shared03.fact217 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact74 : ¬(Finite (sp64)) :=
  propLogic26 _ _ _ Shared03.fact238 («conditional_rule.sum-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact75 : ¬(Countable (sp64)) :=
  propLogic26 _ _ _ Shared03.fact236 («conditional_rule.sum-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact76 : ¬(FirstCountableTopology (sp64)) :=
  propLogic20 _ _ _ Shared00.fact458 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact77 : ¬(SecondCountableTopology (sp64)) :=
  propLogic20 _ _ _ Shared00.fact461 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact78 : ¬(BaireSpace (sp64)) :=
  propLogic26 _ _ _ Shared03.fact225 («conditional_rule.sum-baire» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact79 : T0Space (sp64) :=
  propLogic23 _ _ _ Shared03.fact243 Shared00.fact465 («conditional_rule.sum-t0» (X := (TopologyByExample.ErdosSpace)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact80 : T1Space (sp69) :=
  propLogic16 _ _ Shared03.fact216 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact81 : TopologyByExample.TDSpace (sp69) :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp69)))
private theorem fact82 : TopologyByExample.TDSpace (sp60) :=
  propLogic23 _ _ _ Shared00.fact463 fact81 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact83 : T1Space (sp60) :=
  propLogic23 _ _ _ Shared00.fact453 fact80 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact84 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic26 _ _ _ Shared00.fact459 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact85 : ¬(T2Space (sp69)) :=
  propLogic49 _ _ _ Shared03.fact229 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact86 : ¬(T2Space (sp60)) :=
  propLogic20 _ _ _ fact85 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact87 : TopologyByExample.DSpace (sp69) :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp69)))
private theorem fact88 : TopologyByExample.DSpace (sp60) :=
  propLogic23 _ _ _ Shared00.fact454 fact87 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact89 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic50 _ _ _ _ _ _ _ _ _ _ Shared03.fact215 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact90 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic23 _ _ _ Shared00.fact467 fact89 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact91 : TopologyByExample.SoberSpace (sp69) :=
  propLogic48 _ _ _ _ _ _ _ _ _ _ Shared03.fact215 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact92 : TopologyByExample.SoberSpace (sp60) :=
  propLogic23 _ _ _ Shared00.fact462 fact91 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact93 : TotallySeparatedSpace TopologyByExample.ErdosSpace := inferInstance
private theorem fact94 : TotallyDisconnectedSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact95 : ¬(LocallyConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic100 _ _ _ fact94 Shared03.fact218 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
private theorem fact96 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosSpace) :=
  propLogic13 _ _ fact95 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact97 : ¬(LocallyPathConnectedSpace (sp69)) :=
  propLogic12 _ _ fact96 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.ErdosSpace)))
private theorem fact98 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic2 _ _ fact97 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp69)))
private theorem fact99 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic20 _ _ _ fact98 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact100 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic7 _ _ _ fact81 fact98 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp69)))
private theorem fact101 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic20 _ _ _ fact100 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact102 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic116 _ _ _ _ _ _ _ _ _ _ Shared03.fact230 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact103 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp69)))
private theorem fact104 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp69)))
private theorem fact105 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic20 _ _ _ fact104 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact106 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic20 _ _ _ fact103 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact107 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic117 _ _ _ _ Shared03.fact235 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact108 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic20 _ _ _ fact107 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact109 : CompactSpace (sp69) :=
  propLogic15 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact110 : CompactSpace (sp60) :=
  propLogic23 _ _ _ Shared00.fact444 fact109 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact111 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic20 _ _ _ fact102 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact112 : ¬(PrespectralSpace (sp69)) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp69)))
private theorem fact113 : ¬(PrespectralSpace (sp60)) :=
  propLogic20 _ _ _ fact112 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact114 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic45 _ _ _ _ _ _ _ _ _ _ Shared03.fact215 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact115 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic23 _ _ _ Shared00.fact443 fact114 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact116 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic12 _ _ Shared03.fact240 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ErdosSpace)))
private theorem fact117 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic20 _ _ _ fact116 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic12 _ _ Shared03.fact217 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact119 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic20 _ _ _ fact118 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact120 : ¬(Finite (sp69)) :=
  propLogic14 _ _ Shared03.fact238 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact121 : ¬(Finite (sp60)) :=
  propLogic20 _ _ _ fact120 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact122 : ¬(Countable (sp69)) :=
  propLogic14 _ _ Shared03.fact236 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact123 : ¬(Countable (sp60)) :=
  propLogic20 _ _ _ fact122 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact124 : TopologyByExample.KCSpace (sp69) :=
  propLogic87 _ _ _ _ _ _ _ _ _ _ Shared03.fact215 Shared03.fact239 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact125 : TopologyByExample.UniqueSequentialLimitsSpace (sp69) :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp69)))
private theorem fact126 : ¬(FirstCountableTopology (sp69)) :=
  propLogic3 _ _ _ fact125 fact85 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp69)))
private theorem fact127 : ¬(FirstCountableTopology (sp60)) :=
  propLogic20 _ _ _ fact126 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact128 : ¬(SecondCountableTopology (sp69)) :=
  propLogic13 _ _ fact126 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp69)))
private theorem fact129 : ¬(SecondCountableTopology (sp60)) :=
  propLogic20 _ _ _ fact128 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact130 : ¬(BaireSpace (sp69)) :=
  propLogic118 _ _ _ _ _ _ _ _ _ _ Shared03.fact225 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ErdosSpace)))
private theorem fact131 : ¬(BaireSpace (sp60)) :=
  propLogic20 _ _ _ fact130 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact132 : T0Space (sp69) :=
  propLogic16 _ _ Shared03.fact243 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact133 : T0Space (sp60) :=
  propLogic23 _ _ _ Shared00.fact465 fact132 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp69)))
private theorem fact134 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic86 _ _ _ Shared02.fact801 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact135 : ¬(T1Space (sp28)) :=
  propLogic83 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact136 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic83 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact137 : ¬(T2Space (sp28)) :=
  propLogic83 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact138 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic86 _ _ _ Shared02.fact787 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact139 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic86 _ _ _ Shared02.fact807 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact140 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic86 _ _ _ Shared02.fact800 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact141 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic86 _ _ _ Shared02.fact773 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact142 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic86 _ _ _ Shared02.fact795 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact143 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic86 _ _ _ Shared02.fact774 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact144 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic86 _ _ _ Shared02.fact777 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact145 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic84 _ _ _ Shared02.fact359 Shared02.fact784 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact146 : CompactSpace (sp28) :=
  propLogic84 _ _ _ Shared02.fact350 Shared02.fact781 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact147 : LocallyCompactSpace (sp28) :=
  propLogic84 _ _ _ Shared02.fact375 Shared02.fact793 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact148 : PrespectralSpace (sp28) :=
  propLogic84 _ _ _ Shared02.fact354 Shared02.fact783 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact149 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic84 _ _ _ Shared02.fact347 Shared02.fact779 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact150 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic83 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact151 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic83 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact152 : ¬(Finite (sp28)) :=
  propLogic83 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact153 : ¬(Countable (sp28)) :=
  propLogic83 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact154 : ¬(FirstCountableTopology (sp28)) :=
  propLogic86 _ _ _ Shared02.fact790 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact155 : ¬(SecondCountableTopology (sp28)) :=
  propLogic83 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact156 : ¬(BaireSpace (sp28)) :=
  propLogic86 _ _ _ Shared02.fact776 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact157 : T0Space (sp28) :=
  propLogic84 _ _ _ Shared02.fact393 Shared02.fact802 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact158 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic86 _ _ _ Shared01.fact729 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact159 : ¬(T1Space (sp38)) :=
  propLogic83 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact160 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic83 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact161 : ¬(T2Space (sp38)) :=
  propLogic83 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact162 : TopologyByExample.DSpace (sp38) :=
  propLogic84 _ _ _ Shared02.fact362 Shared01.fact718 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact163 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic86 _ _ _ Shared01.fact735 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact164 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic86 _ _ _ Shared01.fact728 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact165 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic86 _ _ _ Shared01.fact705 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact166 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic86 _ _ _ Shared01.fact725 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact167 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic86 _ _ _ Shared01.fact706 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact168 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic86 _ _ _ Shared01.fact708 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact169 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic84 _ _ _ Shared02.fact359 Shared01.fact715 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact170 : CompactSpace (sp38) :=
  propLogic84 _ _ _ Shared02.fact350 Shared01.fact713 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact171 : LocallyCompactSpace (sp38) :=
  propLogic84 _ _ _ Shared02.fact375 Shared01.fact724 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact172 : PrespectralSpace (sp38) :=
  propLogic84 _ _ _ Shared02.fact354 Shared01.fact714 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact173 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic84 _ _ _ Shared02.fact347 Shared01.fact710 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact174 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic83 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact175 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic83 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact176 : ¬(Finite (sp38)) :=
  propLogic83 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact177 : ¬(Countable (sp38)) :=
  propLogic83 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact178 : ¬(FirstCountableTopology (sp38)) :=
  propLogic86 _ _ _ Shared01.fact721 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact179 : ¬(SecondCountableTopology (sp38)) :=
  propLogic83 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact180 : ¬(BaireSpace (sp38)) :=
  propLogic86 _ _ _ Shared01.fact707 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact181 : T0Space (sp38) :=
  propLogic84 _ _ _ Shared02.fact393 Shared01.fact730 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact182 : TopologyByExample.TDSpace (sp43) :=
  propLogic23 _ _ _ Shared02.fact392 Shared03.fact974 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact183 : ¬(T1Space (sp43)) :=
  propLogic26 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact184 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact965 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact185 : ¬(T2Space (sp43)) :=
  propLogic20 _ _ _ Shared03.fact985 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact186 : TopologyByExample.DSpace (sp43) :=
  propLogic23 _ _ _ Shared02.fact362 Shared03.fact960 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact187 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact188 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact188 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact189 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact189 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic20 _ _ _ Shared03.fact946 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact190 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact178 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact191 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact95 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact192 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact94 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact193 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic23 _ _ _ Shared02.fact359 Shared03.fact134 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact194 : CompactSpace (sp43) :=
  propLogic23 _ _ _ Shared02.fact350 Shared03.fact983 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact195 : LocallyCompactSpace (sp43) :=
  propLogic23 _ _ _ Shared02.fact375 Shared03.fact133 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact196 : PrespectralSpace (sp43) :=
  propLogic23 _ _ _ Shared02.fact354 Shared03.fact132 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact197 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic23 _ _ _ Shared02.fact347 Shared02.fact6 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact198 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic26 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact199 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact989 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact200 : ¬(Finite (sp43)) :=
  propLogic20 _ _ _ Shared03.fact962 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact201 : ¬(Countable (sp43)) :=
  propLogic26 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact202 : ¬(FirstCountableTopology (sp43)) :=
  propLogic20 _ _ _ Shared03.fact160 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact203 : ¬(SecondCountableTopology (sp43)) :=
  propLogic20 _ _ _ Shared03.fact183 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact204 : ¬(BaireSpace (sp43)) :=
  propLogic20 _ _ _ Shared03.fact950 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact205 : T0Space (sp43) :=
  propLogic23 _ _ _ Shared02.fact393 Shared03.fact201 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact206 : T2Space TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact207 : T1Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact206 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact208 : TopologyByExample.TDSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact207 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact209 : TopologyByExample.KCSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact206 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact210 : TopologyByExample.DSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact207 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact211 : TopologyByExample.WellFilteredSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact212 : TopologyByExample.SoberSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact206 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact213 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_compactOpenHomeoGroup
private theorem fact214 : ¬(DiscreteTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic13 _ _ fact213 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact215 : ¬(AlexandrovDiscrete TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ _ fact207 fact214 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact216 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic7 _ _ _ fact208 fact215 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact217 : ¬(TopologyByExample.CSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic7 _ _ _ fact208 fact215 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact218 : ¬(TopologyByExample.BSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact217 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact219 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.FiniteSupportOrdinalPower.Space)) := fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition220 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := by
  have h428 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
  exact h428
private theorem fact221 : ¬(BaireSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  have _h429 : Nonempty TopologyByExample.FiniteSupportOrdinalPower.Space := condition220
  propLogic2 _ _ fact219 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact222 : ¬(LocallyCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic100 _ _ _ fact211 fact221 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact223 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic36 _ _ _ fact212 fact222 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact224 : ¬(CompactSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic3 _ _ _ fact206 fact213 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact225 : ¬(PrespectralSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact226 : TopologyByExample.CoherentSpace TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact209 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact227 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic13 _ _ fact224 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact228 : ZeroDimensionalSpace TopologyByExample.FiniteSupportOrdinalPower.Space := inferInstance
private theorem fact229 : ¬(Finite TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic13 _ _ fact213 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact230 : ¬(∀ S : Set (Set TopologyByExample.FiniteSupportOrdinalPower.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.FiniteSupportOrdinalPower.not_countableChainCondition
private theorem fact231 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic13 _ _ fact230 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact232 : ¬(Countable TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact233 : ¬(SequentialSpace TopologyByExample.FiniteSupportOrdinalPower.Space) := TopologyByExample.FiniteSupportOrdinalPower.not_sequentialSpace
private theorem fact234 : ¬(FrechetUrysohnSpace TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact235 : ¬(FirstCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact234 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact236 : ¬(SecondCountableTopology TopologyByExample.FiniteSupportOrdinalPower.Space) :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact237 : T0Space TopologyByExample.FiniteSupportOrdinalPower.Space :=
  propLogic1 _ _ fact207 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.FiniteSupportOrdinalPower.Space)))
private theorem fact238 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic19 _ _ _ Shared03.fact90 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact239 : ¬(T1Space (sp52)) :=
  propLogic19 _ _ _ Shared03.fact1015 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact240 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic19 _ _ _ Shared03.fact1005 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact241 : ¬(T2Space (sp52)) :=
  propLogic29 _ _ _ Shared00.fact388 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact242 : TopologyByExample.DSpace (sp52) :=
  propLogic89 _ _ _ Shared03.fact604 Shared03.fact547 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact243 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic89 _ _ _ Shared03.fact762 Shared03.fact543 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact244 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic29 _ _ _ Shared03.fact569 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact245 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic29 _ _ _ Shared03.fact513 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact246 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic29 _ _ _ Shared03.fact573 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact247 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic29 _ _ _ Shared03.fact517 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact248 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic29 _ _ _ Shared03.fact516 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact249 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic29 _ _ _ Shared03.fact544 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact250 : ¬(CompactSpace (sp52)) :=
  propLogic29 _ _ _ Shared03.fact524 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact251 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic29 _ _ _ Shared03.fact515 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact252 : ¬(PrespectralSpace (sp52)) :=
  propLogic29 _ _ _ Shared03.fact536 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact253 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic89 _ _ _ Shared02.fact148 Shared03.fact533 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact254 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic29 _ _ _ Shared03.fact566 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact255 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic29 _ _ _ Shared00.fact390 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact256 : ¬(Finite (sp52)) :=
  propLogic29 _ _ _ Shared03.fact549 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact257 : Countable (sp52) :=
  propLogic89 _ _ _ Shared03.fact142 Shared03.fact520 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact258 : ¬(FirstCountableTopology (sp52)) :=
  propLogic29 _ _ _ Shared03.fact553 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact259 : ¬(SecondCountableTopology (sp52)) :=
  propLogic29 _ _ _ Shared03.fact575 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact260 : ¬(BaireSpace (sp52)) :=
  propLogic29 _ _ _ Shared03.fact528 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact261 : T0Space (sp52) :=
  propLogic89 _ _ _ Shared03.fact89 Shared03.fact568 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp67)))
private theorem fact262 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic22 _ _ fact238 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition263 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h507 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition264 : Nonempty (sp52) := by
  have h508 : Nonempty TopologyByExample.NatTopScottSpace := condition263
  let : Nonempty TopologyByExample.NatTopScottSpace := h508
  have h506 : Nonempty (sp52) := inferInstance
  exact h506
private theorem fact265 : ¬(T1Space (sp34)) :=
  have _h509 : Nonempty (sp52) := condition264
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact266 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h512 : Nonempty (sp52) := condition264
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact267 : ¬(T2Space (sp34)) :=
  have _h515 : Nonempty (sp52) := condition264
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact268 : TopologyByExample.DSpace (sp34) :=
  propLogic24 _ _ fact242 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact269 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic24 _ _ fact243 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact270 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic22 _ _ fact244 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact271 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic22 _ _ fact245 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact272 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic22 _ _ fact246 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact273 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic22 _ _ fact247 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact274 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic22 _ _ fact248 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact275 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic22 _ _ fact249 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact276 : CompactSpace (sp34) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact277 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic22 _ _ fact251 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact278 : ¬(PrespectralSpace (sp34)) :=
  propLogic22 _ _ fact252 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact279 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic24 _ _ fact253 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact280 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic22 _ _ fact254 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact281 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h544 : Nonempty (sp52) := condition264
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact282 : ¬(Finite (sp34)) :=
  propLogic22 _ _ fact256 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact283 : Countable (sp34) :=
  propLogic24 _ _ fact257 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact284 : ¬(FirstCountableTopology (sp34)) :=
  propLogic22 _ _ fact258 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact285 : ¬(SecondCountableTopology (sp34)) :=
  propLogic22 _ _ fact259 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact286 : ¬(BaireSpace (sp34)) :=
  propLogic22 _ _ fact260 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact287 : T0Space (sp34) :=
  propLogic24 _ _ fact261 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact288 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1132 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact289 : ¬(T1Space (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1133 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact290 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1130 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact291 : ¬(T2Space (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1134 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact292 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1121 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact293 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1123 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact294 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic83 _ _ _ Shared03.fact816 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact295 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic20 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact296 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic84 _ _ _ Shared03.fact830 Shared02.fact824 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact297 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic23 _ _ _ Shared03.fact1128 fact296 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact298 : ¬(CompactSpace (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1126 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact299 : LocallyCompactSpace (sp48) :=
  propLogic84 _ _ _ Shared03.fact820 Shared02.fact828 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact300 : LocallyCompactSpace (sp24) :=
  propLogic23 _ _ _ Shared03.fact1127 fact299 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact301 : ¬(PrespectralSpace (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1122 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact302 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1131 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact303 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1135 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact304 : ¬(Finite (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1129 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact305 : ¬(Countable (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1120 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact306 : ¬(BaireSpace (sp24)) :=
  propLogic26 _ _ _ Shared03.fact1124 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp48)))
private theorem fact307 : TopologyByExample.TDSpace (sp33) :=
  propLogic23 _ _ _ Shared02.fact392 Shared01.fact830 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact308 : ¬(T1Space (sp33)) :=
  propLogic26 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact309 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic26 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact310 : ¬(T2Space (sp33)) :=
  propLogic26 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact311 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic20 _ _ _ Shared01.fact815 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact312 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic20 _ _ _ Shared01.fact836 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact313 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic20 _ _ _ Shared01.fact829 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact314 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic20 _ _ _ Shared01.fact795 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact315 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic20 _ _ _ Shared01.fact827 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact316 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic20 _ _ _ Shared01.fact796 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact317 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic20 _ _ _ Shared01.fact801 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact318 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic23 _ _ _ Shared02.fact359 Shared01.fact809 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact319 : CompactSpace (sp33) :=
  propLogic23 _ _ _ Shared02.fact350 Shared01.fact805 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact320 : LocallyCompactSpace (sp33) :=
  propLogic23 _ _ _ Shared02.fact375 Shared01.fact823 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact321 : ¬(PrespectralSpace (sp33)) :=
  propLogic20 _ _ _ Shared01.fact806 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact322 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic20 _ _ _ Shared01.fact803 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact323 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic26 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact324 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic26 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact325 : ¬(Finite (sp33)) :=
  propLogic26 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact326 : ¬(Countable (sp33)) :=
  propLogic26 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact327 : FirstCountableTopology (sp33) :=
  propLogic23 _ _ _ Shared02.fact369 Shared01.fact820 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact328 : ¬(SecondCountableTopology (sp33)) :=
  propLogic26 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact329 : ¬(BaireSpace (sp33)) :=
  propLogic20 _ _ _ Shared01.fact797 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact330 : T0Space (sp33) :=
  propLogic23 _ _ _ Shared02.fact393 Shared01.fact832 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact331 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic22 _ _ fact288 («conditional_rule.open-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition332 : Nonempty TopologyByExample.RealScottSpace := by
  have h648 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition333 : Nonempty (sp24) := by
  have h649 : Nonempty TopologyByExample.RealScottSpace := condition332
  let : Nonempty TopologyByExample.RealScottSpace := h649
  have h647 : Nonempty (sp24) := inferInstance
  exact h647
private theorem fact334 : ¬(T1Space (sp7)) :=
  have _h650 : Nonempty (sp24) := condition333
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp24)))
private theorem fact335 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h653 : Nonempty (sp24) := condition333
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp24)))
private theorem fact336 : ¬(T2Space (sp7)) :=
  have _h656 : Nonempty (sp24) := condition333
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp24)))
private theorem fact337 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic22 _ _ fact292 («conditional_rule.open-extension-alexandrov» (X := (sp24)))
private theorem fact338 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic22 _ _ fact293 («conditional_rule.open-extension-b-space» (X := (sp24)))
private theorem fact339 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic22 _ _ fact295 («conditional_rule.open-extension-c-space» (X := (sp24)))
private theorem fact340 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic24 _ _ fact297 («conditional_rule.open-extension-core-compact» (X := (sp24)))
private theorem fact341 : LocallyCompactSpace (sp7) :=
  propLogic24 _ _ fact300 («conditional_rule.open-extension-locally-compact» (X := (sp24)))
private theorem fact342 : ¬(PrespectralSpace (sp7)) :=
  propLogic22 _ _ fact301 («conditional_rule.open-extension-compact-open-basis» (X := (sp24)))
private theorem fact343 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic22 _ _ fact302 («conditional_rule.open-extension-noetherian» (X := (sp24)))
private theorem fact344 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h673 : Nonempty (sp24) := condition333
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact345 : ¬(Finite (sp7)) :=
  propLogic22 _ _ fact304 («conditional_rule.open-extension-finite» (X := (sp24)))
private theorem fact346 : ¬(Countable (sp7)) :=
  propLogic22 _ _ fact305 («conditional_rule.open-extension-countable» (X := (sp24)))
private theorem fact347 : ¬(BaireSpace (sp7)) :=
  propLogic22 _ _ fact306 («conditional_rule.open-extension-baire» (X := (sp24)))
private theorem fact348 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic83 _ _ _ Shared03.fact812 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact349 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic20 _ _ _ fact348 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact350 : ¬(T1Space (sp25)) :=
  propLogic26 _ _ _ Shared03.fact465 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact351 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic26 _ _ _ Shared03.fact459 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact352 : ¬(T2Space (sp25)) :=
  propLogic26 _ _ _ Shared03.fact466 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact353 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic26 _ _ _ Shared03.fact152 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact354 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic26 _ _ _ Shared03.fact462 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact355 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic26 _ _ _ Shared03.fact463 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact356 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic83 _ _ _ Shared03.fact813 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact357 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic20 _ _ _ fact356 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact358 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic23 _ _ _ Shared03.fact460 Shared02.fact574 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact359 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic83 _ _ _ Shared03.fact817 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact360 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic20 _ _ _ fact359 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact361 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic20 _ _ _ fact294 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact362 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic23 _ _ _ Shared03.fact137 fact296 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact363 : ¬(CompactSpace (sp48)) :=
  propLogic86 _ _ _ Shared02.fact820 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact364 : ¬(CompactSpace (sp25)) :=
  propLogic20 _ _ _ fact363 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact365 : LocallyCompactSpace (sp25) :=
  propLogic23 _ _ _ Shared03.fact136 fact299 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact366 : PrespectralSpace (sp48) :=
  propLogic84 _ _ _ Shared03.fact819 Shared02.fact822 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact367 : PrespectralSpace (sp25) :=
  propLogic23 _ _ _ Shared03.fact456 fact366 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact368 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic20 _ _ _ Shared02.fact545 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact369 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic86 _ _ _ Shared02.fact830 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact370 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic20 _ _ _ fact369 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact371 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic26 _ _ _ Shared03.fact468 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact372 : ¬(Finite (sp25)) :=
  propLogic26 _ _ _ Shared03.fact457 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact373 : ¬(Countable (sp48)) :=
  propLogic86 _ _ _ Shared02.fact825 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact374 : ¬(Countable (sp25)) :=
  propLogic20 _ _ _ fact373 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact375 : FirstCountableTopology (sp25) :=
  propLogic23 _ _ _ Shared03.fact458 Shared02.fact557 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact376 : ¬(SecondCountableTopology (sp25)) :=
  propLogic20 _ _ _ Shared02.fact581 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact377 : ¬(BaireSpace (sp25)) :=
  propLogic26 _ _ _ Shared03.fact451 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact378 : T0Space (sp25) :=
  propLogic23 _ _ _ Shared03.fact202 Shared02.fact590 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact379 : TopologyByExample.TDSpace (sp23) :=
  propLogic84 _ _ _ Shared02.fact392 Shared01.fact628 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact380 : ¬(T1Space (sp23)) :=
  propLogic83 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact381 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic83 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact382 : ¬(T2Space (sp23)) :=
  propLogic83 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact383 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic86 _ _ _ Shared01.fact616 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact384 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic86 _ _ _ Shared01.fact633 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact385 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic86 _ _ _ Shared01.fact627 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic86 _ _ _ Shared01.fact605 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact387 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic86 _ _ _ Shared01.fact624 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact388 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic86 _ _ _ Shared01.fact606 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact389 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic86 _ _ _ Shared01.fact609 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact390 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic84 _ _ _ Shared02.fact359 Shared01.fact614 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact391 : CompactSpace (sp23) :=
  propLogic84 _ _ _ Shared02.fact350 Shared01.fact611 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact392 : LocallyCompactSpace (sp23) :=
  propLogic84 _ _ _ Shared02.fact375 Shared01.fact622 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact393 : PrespectralSpace (sp23) :=
  propLogic84 _ _ _ Shared02.fact354 Shared01.fact613 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact394 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic86 _ _ _ Shared01.fact610 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact395 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic83 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact396 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic83 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact397 : ¬(Finite (sp23)) :=
  propLogic83 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact398 : ¬(Countable (sp23)) :=
  propLogic83 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact399 : FirstCountableTopology (sp23) :=
  propLogic84 _ _ _ Shared02.fact369 Shared01.fact619 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact400 : ¬(SecondCountableTopology (sp23)) :=
  propLogic83 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact401 : ¬(BaireSpace (sp23)) :=
  propLogic86 _ _ _ Shared01.fact608 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact402 : T0Space (sp23) :=
  propLogic84 _ _ _ Shared02.fact393 Shared01.fact629 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact403 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic20 _ _ _ Shared03.fact632 («conditional_rule.sum-t-d» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact404 : ¬(T1Space (sp8)) :=
  propLogic20 _ _ _ Shared00.fact776 («conditional_rule.sum-t1» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact405 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic20 _ _ _ Shared00.fact765 («conditional_rule.sum-kc-space» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact406 : ¬(T2Space (sp8)) :=
  propLogic20 _ _ _ Shared00.fact778 («conditional_rule.sum-t2» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact407 : TopologyByExample.DSpace (sp46) :=
  propLogic31 _ _ _ Shared02.fact362 Shared03.fact870 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact408 : TopologyByExample.DSpace (sp8) :=
  propLogic23 _ _ _ fact407 Shared03.fact605 («conditional_rule.sum-d-space» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact409 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic20 _ _ _ Shared03.fact639 («conditional_rule.sum-well-filtered» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact410 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic20 _ _ _ Shared03.fact629 («conditional_rule.sum-sober» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact411 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic20 _ _ _ Shared00.fact727 («conditional_rule.sum-alexandrov» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact412 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic20 _ _ _ Shared00.fact769 («conditional_rule.sum-scott» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact413 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic20 _ _ _ Shared00.fact734 («conditional_rule.sum-b-space» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact414 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic20 _ _ _ Shared00.fact740 («conditional_rule.sum-c-space» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact415 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic31 _ _ _ Shared02.fact359 Shared03.fact866 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact416 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic23 _ _ _ fact415 Shared00.fact751 («conditional_rule.sum-core-compact» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact417 : CompactSpace (sp46) :=
  propLogic31 _ _ _ Shared02.fact350 Shared03.fact858 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact418 : CompactSpace (sp8) :=
  propLogic23 _ _ _ fact417 Shared00.fact745 («conditional_rule.sum-compact» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact419 : LocallyCompactSpace (sp46) :=
  propLogic31 _ _ _ Shared02.fact375 Shared03.fact865 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact420 : LocallyCompactSpace (sp8) :=
  propLogic23 _ _ _ fact419 Shared00.fact766 («conditional_rule.sum-locally-compact» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact421 : PrespectralSpace (sp46) :=
  propLogic31 _ _ _ Shared02.fact354 Shared03.fact861 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact422 : PrespectralSpace (sp8) :=
  propLogic23 _ _ _ fact421 Shared00.fact748 («conditional_rule.sum-compact-open-basis» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition423 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h834 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h834
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition424 : Nonempty (sp65) := by
  have h835 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition423
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h835
  have h833 : Nonempty (sp65) := inferInstance
  exact h833
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition425 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h837 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h837
private theorem fact426 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  have _h836 : Nonempty (sp65) := condition424
  have _h838 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic74 _ _ _ _ _ Shared03.fact855 («conditional_rule.product-coherent-transfers» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact427 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic26 _ _ _ fact426 («conditional_rule.sum-coherent» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact428 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  have _h843 : Nonempty (sp65) := condition424
  have _h844 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact880 («conditional_rule.product-noetherian» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic26 _ _ _ fact428 («conditional_rule.sum-noetherian» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic20 _ _ _ Shared00.fact782 («conditional_rule.sum-zero-dimensional» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact431 : ¬(Finite (sp8)) :=
  propLogic20 _ _ _ Shared00.fact758 («conditional_rule.sum-finite» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact432 : ¬(Countable (sp46)) :=
  have _h853 : Nonempty (sp65) := condition424
  have _h854 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact868 («conditional_rule.product-countable» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact433 : ¬(Countable (sp8)) :=
  propLogic26 _ _ _ fact432 («conditional_rule.sum-countable» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact434 : FirstCountableTopology (sp46) :=
  propLogic31 _ _ _ Shared02.fact369 Shared03.fact875 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact435 : FirstCountableTopology (sp8) :=
  propLogic23 _ _ _ fact434 Shared03.fact614 («conditional_rule.sum-first-countable» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact436 : ¬(SecondCountableTopology (sp46)) :=
  have _h863 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic12 _ _ Shared02.fact381 («conditional_rule.product-second-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact437 : ¬(SecondCountableTopology (sp8)) :=
  propLogic26 _ _ _ fact436 («conditional_rule.sum-second-countable» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact438 : ¬(BaireSpace (sp8)) :=
  propLogic20 _ _ _ Shared00.fact739 («conditional_rule.sum-baire» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact439 : T0Space (sp46) :=
  propLogic31 _ _ _ Shared02.fact393 Shared03.fact889 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact440 : T0Space (sp8) :=
  propLogic23 _ _ _ fact439 Shared03.fact636 («conditional_rule.sum-t0» (X := (sp46)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact441 : TopologyByExample.TDSpace (sp35) :=
  propLogic84 _ _ _ Shared02.fact392 Shared03.fact888 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact442 : ¬(T1Space (sp35)) :=
  propLogic83 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact443 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic83 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact444 : ¬(T2Space (sp35)) :=
  propLogic83 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact445 : TopologyByExample.DSpace (sp35) :=
  propLogic84 _ _ _ Shared02.fact362 Shared03.fact871 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact446 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic86 _ _ _ Shared03.fact894 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact447 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic86 _ _ _ Shared03.fact885 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact448 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic86 _ _ _ Shared03.fact845 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact449 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic86 _ _ _ Shared03.fact883 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact450 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic86 _ _ _ Shared03.fact848 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact451 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic86 _ _ _ Shared03.fact854 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact452 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic84 _ _ _ Shared02.fact359 Shared03.fact867 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact453 : CompactSpace (sp35) :=
  propLogic84 _ _ _ Shared02.fact350 Shared03.fact859 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact454 : LocallyCompactSpace (sp35) :=
  propLogic84 _ _ _ Shared02.fact375 Shared03.fact879 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact455 : PrespectralSpace (sp35) :=
  propLogic84 _ _ _ Shared02.fact354 Shared03.fact862 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact456 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic86 _ _ _ Shared03.fact856 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact457 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic83 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact458 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic83 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact459 : ¬(Finite (sp35)) :=
  propLogic83 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact460 : ¬(Countable (sp35)) :=
  propLogic83 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact461 : FirstCountableTopology (sp35) :=
  propLogic84 _ _ _ Shared02.fact369 Shared03.fact876 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact462 : ¬(SecondCountableTopology (sp35)) :=
  propLogic83 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact463 : ¬(BaireSpace (sp35)) :=
  propLogic86 _ _ _ Shared03.fact853 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact464 : T0Space (sp35) :=
  propLogic84 _ _ _ Shared02.fact393 Shared03.fact890 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact465 : TotallySeparatedSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instTotallySeparatedSpace
private theorem fact466 : T2Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact465 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DoubleArrow)))
private theorem fact467 : T1Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact466 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DoubleArrow)))
private theorem fact468 : TopologyByExample.TDSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.DoubleArrow)))
private theorem fact469 : TopologyByExample.TDSpace (sp55) :=
  propLogic84 _ _ _ fact468 Shared03.fact888 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact470 : T1Space (sp55) :=
  propLogic84 _ _ _ fact467 Shared03.fact891 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact471 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic86 _ _ _ Shared03.fact878 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact472 : ¬(T2Space (sp55)) :=
  propLogic86 _ _ _ Shared03.fact893 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact473 : TopologyByExample.DSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact474 : TopologyByExample.DSpace (sp55) :=
  propLogic84 _ _ _ fact473 Shared03.fact871 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact475 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic86 _ _ _ Shared03.fact894 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact476 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic86 _ _ _ Shared03.fact885 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact477 : TopologicalSpace.SeparableSpace TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instSeparableSpace
private theorem fact478 : ¬(SecondCountableTopology TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_secondCountableTopology
private theorem fact479 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ _ fact477 fact478 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact480 : ¬(DiscreteTopology TopologyByExample.DoubleArrow) :=
  propLogic2 _ _ fact479 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact481 : ¬(AlexandrovDiscrete TopologyByExample.DoubleArrow) :=
  propLogic3 _ _ _ fact467 fact480 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.DoubleArrow)))
private theorem fact482 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic83 _ _ _ fact481 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact483 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow) :=
  propLogic7 _ _ _ fact468 fact481 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact484 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic83 _ _ _ fact483 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact485 : ¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow) :=
  propLogic7 _ _ _ fact468 fact481 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.DoubleArrow)))
private theorem fact486 : ¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow) :=
  propLogic2 _ _ fact485 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.DoubleArrow)))
private theorem fact487 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic83 _ _ _ fact486 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact488 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic83 _ _ _ fact485 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact489 : ∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.exists_completeLinearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact490 : CompactSpace TopologyByExample.DoubleArrow := by
  first
  | infer_instance
  |
    have h968 : (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) → (CompactSpace TopologyByExample.DoubleArrow) := by
      clear * -
      let X : Type _ := TopologyByExample.DoubleArrow
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.DoubleArrow)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.DoubleArrow)
    have h967 : CompactSpace TopologyByExample.DoubleArrow := propLogic1 (CompactSpace TopologyByExample.DoubleArrow) (∃ o : CompleteLinearOrder TopologyByExample.DoubleArrow, letI := o; OrderTopology TopologyByExample.DoubleArrow) fact489 h968
    exact h967
private theorem fact491 : WeaklyLocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact490 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact492 : RegularSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ _ fact466 fact491 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.DoubleArrow)))
private theorem fact493 : LocallyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ _ fact492 fact491 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact494 : TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact493 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact495 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic84 _ _ _ fact494 Shared03.fact867 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact496 : CompactSpace (sp55) :=
  propLogic84 _ _ _ fact490 Shared03.fact859 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact497 : LocallyCompactSpace (sp55) :=
  propLogic84 _ _ _ fact493 Shared03.fact879 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact498 : TotallyDisconnectedSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact465 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DoubleArrow)))
private theorem fact499 : ZeroDimensionalSpace TopologyByExample.DoubleArrow :=
  propLogic93 _ _ _ _ fact466 fact498 fact491 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.DoubleArrow)))
private theorem fact500 : PrespectralSpace TopologyByExample.DoubleArrow :=
  propLogic31 _ _ _ fact499 fact493 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.DoubleArrow)))
private theorem fact501 : PrespectralSpace (sp55) :=
  propLogic84 _ _ _ fact500 Shared03.fact862 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact502 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic86 _ _ _ Shared03.fact856 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact503 : TopologyByExample.SoberSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact466 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.DoubleArrow)))
private theorem fact504 : FirstCountableTopology TopologyByExample.DoubleArrow := TopologyByExample.DoubleArrow.instFirstCountableTopology
private theorem fact505 : ¬(Countable TopologyByExample.DoubleArrow) := TopologyByExample.DoubleArrow.not_countable
private theorem fact506 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow) :=
  propLogic85 _ _ _ _ fact503 fact504 fact505 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact507 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic83 _ _ _ fact506 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact508 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic86 _ _ _ Shared03.fact895 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact509 : ¬(Finite TopologyByExample.DoubleArrow) :=
  propLogic2 _ _ fact478 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.DoubleArrow)))
private theorem fact510 : ¬(Finite (sp55)) :=
  propLogic83 _ _ _ fact509 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact511 : ¬(Countable (sp55)) :=
  propLogic83 _ _ _ fact505 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact512 : FirstCountableTopology (sp55) :=
  propLogic84 _ _ _ fact504 Shared03.fact876 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact513 : ¬(SecondCountableTopology (sp55)) :=
  propLogic83 _ _ _ fact478 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact514 : ¬(BaireSpace (sp55)) :=
  propLogic86 _ _ _ Shared03.fact853 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact515 : T0Space TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DoubleArrow)))
private theorem fact516 : T0Space (sp55) :=
  propLogic84 _ _ _ fact515 Shared03.fact890 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact517 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic83 _ _ _ Shared03.fact812 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact518 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic20 _ _ _ fact517 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact519 : ¬(T1Space (sp4)) :=
  propLogic26 _ _ _ Shared03.fact465 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact520 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic26 _ _ _ Shared03.fact459 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact521 : ¬(T2Space (sp4)) :=
  propLogic26 _ _ _ Shared03.fact466 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact522 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic26 _ _ _ Shared03.fact152 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact523 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic26 _ _ _ Shared03.fact462 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact524 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic26 _ _ _ Shared03.fact463 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact525 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic83 _ _ _ Shared03.fact813 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact526 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic20 _ _ _ fact525 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact527 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic84 _ _ _ Shared03.fact664 Shared00.fact962 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact528 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic23 _ _ _ Shared03.fact460 fact527 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact529 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic83 _ _ _ Shared03.fact817 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact530 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic20 _ _ _ fact529 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact531 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic83 _ _ _ Shared03.fact816 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact532 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic20 _ _ _ fact531 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact533 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic31 _ _ _ Shared02.fact359 Shared03.fact130 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact534 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic84 _ _ _ Shared03.fact830 fact533 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact535 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic23 _ _ _ Shared03.fact137 fact534 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact536 : CompactSpace (sp13) :=
  propLogic84 _ _ _ Shared03.fact827 Shared00.fact956 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact537 : CompactSpace (sp4) :=
  propLogic23 _ _ _ Shared03.fact455 fact536 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact538 : LocallyCompactSpace (sp44) :=
  propLogic31 _ _ _ Shared02.fact375 Shared03.fact129 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact539 : LocallyCompactSpace (sp13) :=
  propLogic84 _ _ _ Shared03.fact820 fact538 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact540 : LocallyCompactSpace (sp4) :=
  propLogic23 _ _ _ Shared03.fact136 fact539 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact541 : PrespectralSpace (sp44) :=
  propLogic31 _ _ _ Shared02.fact354 Shared03.fact472 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact542 : PrespectralSpace (sp13) :=
  propLogic84 _ _ _ Shared03.fact819 fact541 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact543 : PrespectralSpace (sp4) :=
  propLogic23 _ _ _ Shared03.fact456 fact542 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact544 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic86 _ _ _ Shared00.fact954 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact545 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic20 _ _ _ fact544 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition546 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1074 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1074
private theorem fact547 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have _h1073 : Nonempty (sp65) := condition424
  have _h1075 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic26 _ _ _ Shared02.fact363 («conditional_rule.product-noetherian» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact548 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic86 _ _ _ fact547 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact549 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic20 _ _ _ fact548 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact550 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic26 _ _ _ Shared03.fact468 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact551 : ¬(Finite (sp4)) :=
  propLogic26 _ _ _ Shared03.fact457 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact552 : ¬(Countable (sp44)) :=
  have _h1086 : Nonempty (sp65) := condition424
  have _h1087 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic26 _ _ _ Shared02.fact361 («conditional_rule.product-countable» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact553 : ¬(Countable (sp13)) :=
  propLogic86 _ _ _ fact552 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact554 : ¬(Countable (sp4)) :=
  propLogic20 _ _ _ fact553 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact555 : FirstCountableTopology (sp13) :=
  propLogic84 _ _ _ Shared03.fact655 Shared00.fact961 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact556 : FirstCountableTopology (sp4) :=
  propLogic23 _ _ _ Shared03.fact458 fact555 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact557 : ¬(SecondCountableTopology (sp13)) :=
  propLogic86 _ _ _ Shared00.fact964 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact558 : ¬(SecondCountableTopology (sp4)) :=
  propLogic20 _ _ _ fact557 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact559 : ¬(BaireSpace (sp4)) :=
  propLogic26 _ _ _ Shared03.fact451 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact560 : T0Space (sp13) :=
  propLogic84 _ _ _ Shared03.fact680 Shared00.fact969 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact561 : T0Space (sp4) :=
  propLogic23 _ _ _ Shared03.fact202 fact560 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact562 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic86 _ _ _ Shared01.fact1253 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact563 : ¬(T1Space (sp6)) :=
  propLogic83 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact564 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic83 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact565 : ¬(T2Space (sp6)) :=
  propLogic83 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact566 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic86 _ _ _ Shared01.fact1236 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact567 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic86 _ _ _ Shared01.fact1260 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact568 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic86 _ _ _ Shared01.fact1251 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact569 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic86 _ _ _ Shared01.fact1211 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact570 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact379 Shared01.fact1247 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact571 : TopologyByExample.BSpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact336 Shared01.fact1215 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact572 : TopologyByExample.CSpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact346 Shared01.fact1219 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact573 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact359 Shared01.fact1232 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact574 : CompactSpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact350 Shared01.fact1225 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact575 : LocallyCompactSpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact375 Shared01.fact1242 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact576 : PrespectralSpace (sp6) :=
  propLogic84 _ _ _ Shared02.fact354 Shared01.fact1228 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact577 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic86 _ _ _ Shared01.fact1222 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact578 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic83 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact579 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic83 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact580 : ¬(Finite (sp6)) :=
  propLogic83 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact581 : ¬(Countable (sp6)) :=
  propLogic83 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact582 : FirstCountableTopology (sp6) :=
  propLogic84 _ _ _ Shared02.fact369 Shared01.fact1239 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact583 : ¬(SecondCountableTopology (sp6)) :=
  propLogic83 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact584 : ¬(BaireSpace (sp6)) :=
  propLogic86 _ _ _ Shared01.fact1216 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact585 : T0Space (sp6) :=
  propLogic84 _ _ _ Shared02.fact393 Shared01.fact1257 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact586 : TopologyByExample.TDSpace (sp44) :=
  propLogic31 _ _ _ Shared02.fact392 Shared03.fact480 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact587 : TopologyByExample.TDSpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact464 fact586 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact588 : ¬(T1Space (sp18)) :=
  propLogic26 _ _ _ Shared03.fact465 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact589 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic26 _ _ _ Shared03.fact459 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact590 : ¬(T2Space (sp18)) :=
  propLogic26 _ _ _ Shared03.fact466 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact591 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic26 _ _ _ Shared03.fact152 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact592 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic26 _ _ _ Shared03.fact462 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact593 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic26 _ _ _ Shared03.fact463 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact594 : AlexandrovDiscrete (sp65) :=
  propLogic72 _ _ _ Shared02.fact331 Shared02.fact334 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
private theorem fact595 : AlexandrovDiscrete (sp44) :=
  propLogic31 _ _ _ fact594 Shared03.fact128 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact596 : AlexandrovDiscrete (sp18) :=
  propLogic23 _ _ _ Shared03.fact135 fact595 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact597 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact460 Shared00.fact962 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact598 : TopologyByExample.BSpace (sp44) :=
  propLogic31 _ _ _ Shared02.fact336 Shared03.fact469 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact599 : TopologyByExample.BSpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact450 fact598 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact600 : TopologyByExample.CSpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact452 Shared00.fact953 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact601 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact137 fact533 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact602 : CompactSpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact455 Shared00.fact956 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact603 : LocallyCompactSpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact136 fact538 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact604 : PrespectralSpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact456 fact541 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact605 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic20 _ _ _ Shared00.fact954 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact606 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic20 _ _ _ fact547 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact607 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic26 _ _ _ Shared03.fact468 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact608 : ¬(Finite (sp18)) :=
  propLogic26 _ _ _ Shared03.fact457 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact609 : ¬(Countable (sp18)) :=
  propLogic20 _ _ _ fact552 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact610 : FirstCountableTopology (sp18) :=
  propLogic23 _ _ _ Shared03.fact458 Shared00.fact961 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact611 : ¬(SecondCountableTopology (sp18)) :=
  propLogic20 _ _ _ Shared00.fact964 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact612 : ¬(BaireSpace (sp18)) :=
  propLogic26 _ _ _ Shared03.fact451 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact613 : T0Space (sp18) :=
  propLogic23 _ _ _ Shared03.fact202 Shared00.fact969 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp44)))
private theorem fact614 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic20 _ _ _ Shared03.fact1357 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact615 : ¬(T1Space (sp21)) :=
  propLogic26 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact616 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic26 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact617 : ¬(T2Space (sp21)) :=
  propLogic26 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact618 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic20 _ _ _ Shared03.fact1349 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact619 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic20 _ _ _ Shared03.fact1350 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact620 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic20 _ _ _ Shared03.fact1352 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact621 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic23 _ _ _ Shared02.fact359 Shared03.fact1355 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact622 : ¬(CompactSpace (sp21)) :=
  propLogic20 _ _ _ Shared03.fact1353 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact623 : LocallyCompactSpace (sp21) :=
  propLogic23 _ _ _ Shared02.fact375 Shared03.fact1356 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact624 : ¬(PrespectralSpace (sp21)) :=
  propLogic20 _ _ _ Shared03.fact1354 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact625 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic26 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact626 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic26 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact627 : ¬(Finite (sp21)) :=
  propLogic26 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact628 : ¬(Countable (sp21)) :=
  propLogic26 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact629 : ¬(BaireSpace (sp21)) :=
  propLogic20 _ _ _ Shared03.fact1351 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact630 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact1132 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact631 : ¬(T1Space (sp51)) :=
  propLogic19 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact632 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact633 : ¬(T2Space (sp51)) :=
  propLogic19 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact634 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact647 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact635 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact674 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact636 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact675 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact637 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic29 _ _ _ Shared03.fact1121 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact638 : TopologyByExample.ScottTopologySpace (sp51) :=
  propLogic89 _ _ _ Shared02.fact379 Shared03.fact659 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact639 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact1123 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact640 : TopologyByExample.CSpace (sp51) :=
  propLogic89 _ _ _ Shared02.fact346 Shared03.fact1125 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact641 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic89 _ _ _ Shared02.fact359 Shared03.fact1128 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact642 : ¬(CompactSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact1126 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact643 : LocallyCompactSpace (sp51) :=
  propLogic89 _ _ _ Shared02.fact375 Shared03.fact1127 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact644 : ¬(PrespectralSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact1122 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact645 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic89 _ _ _ Shared02.fact347 Shared03.fact686 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact646 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact647 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic19 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact648 : ¬(Finite (sp51)) :=
  propLogic19 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact649 : ¬(Countable (sp51)) :=
  propLogic19 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact650 : FirstCountableTopology (sp51) :=
  propLogic89 _ _ _ Shared02.fact369 Shared03.fact651 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact651 : ¬(SecondCountableTopology (sp51)) :=
  propLogic19 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact652 : ¬(BaireSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact1124 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact653 : T0Space (sp51) :=
  propLogic89 _ _ _ Shared02.fact393 Shared03.fact673 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact654 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic22 _ _ fact614 («conditional_rule.open-extension-t-d» (X := (sp21)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition655 : Nonempty (sp21) := by
  have h1293 : Nonempty (sp65) := condition424
  let : Nonempty (sp65) := h1293
  have h1292 : Nonempty (sp21) := inferInstance
  exact h1292
private theorem fact656 : ¬(T1Space (sp5)) :=
  have _h1294 : Nonempty (sp21) := condition655
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp21)))
private theorem fact657 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1297 : Nonempty (sp21) := condition655
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp21)))
private theorem fact658 : ¬(T2Space (sp5)) :=
  have _h1300 : Nonempty (sp21) := condition655
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp21)))
private theorem fact659 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic22 _ _ fact618 («conditional_rule.open-extension-alexandrov» (X := (sp21)))
private theorem fact660 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic22 _ _ fact619 («conditional_rule.open-extension-b-space» (X := (sp21)))
private theorem fact661 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic22 _ _ fact620 («conditional_rule.open-extension-c-space» (X := (sp21)))
private theorem fact662 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic24 _ _ fact621 («conditional_rule.open-extension-core-compact» (X := (sp21)))
private theorem fact663 : LocallyCompactSpace (sp5) :=
  propLogic24 _ _ fact623 («conditional_rule.open-extension-locally-compact» (X := (sp21)))
private theorem fact664 : ¬(PrespectralSpace (sp5)) :=
  propLogic22 _ _ fact624 («conditional_rule.open-extension-compact-open-basis» (X := (sp21)))
private theorem fact665 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic22 _ _ fact625 («conditional_rule.open-extension-noetherian» (X := (sp21)))
private theorem fact666 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1317 : Nonempty (sp21) := condition655
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact667 : ¬(Finite (sp5)) :=
  propLogic22 _ _ fact627 («conditional_rule.open-extension-finite» (X := (sp21)))
private theorem fact668 : ¬(Countable (sp5)) :=
  propLogic22 _ _ fact628 («conditional_rule.open-extension-countable» (X := (sp21)))
private theorem fact669 : ¬(BaireSpace (sp5)) :=
  propLogic22 _ _ fact629 («conditional_rule.open-extension-baire» (X := (sp21)))
private theorem fact670 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic22 _ _ fact630 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition671 : Nonempty (sp51) := by
  have h1329 : Nonempty (sp65) := condition424
  let : Nonempty (sp65) := h1329
  have h1328 : Nonempty (sp51) := inferInstance
  exact h1328
private theorem fact672 : ¬(T1Space (sp31)) :=
  have _h1330 : Nonempty (sp51) := condition671
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact673 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h1333 : Nonempty (sp51) := condition671
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact674 : ¬(T2Space (sp31)) :=
  have _h1336 : Nonempty (sp51) := condition671
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact675 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic22 _ _ fact634 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact676 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic22 _ _ fact635 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact677 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic22 _ _ fact636 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact678 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic22 _ _ fact637 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact679 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic24 _ _ fact638 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact680 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic22 _ _ fact639 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact681 : TopologyByExample.CSpace (sp31) :=
  propLogic24 _ _ fact640 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact682 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic24 _ _ fact641 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact683 : CompactSpace (sp31) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact684 : LocallyCompactSpace (sp31) :=
  propLogic24 _ _ fact643 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact685 : ¬(PrespectralSpace (sp31)) :=
  propLogic22 _ _ fact644 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact686 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic24 _ _ fact645 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact687 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic22 _ _ fact646 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact688 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h1365 : Nonempty (sp51) := condition671
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact689 : ¬(Finite (sp31)) :=
  propLogic22 _ _ fact648 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact690 : ¬(Countable (sp31)) :=
  propLogic22 _ _ fact649 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact691 : FirstCountableTopology (sp31) :=
  propLogic24 _ _ fact650 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact692 : ¬(SecondCountableTopology (sp31)) :=
  propLogic22 _ _ fact651 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact693 : ¬(BaireSpace (sp31)) :=
  propLogic22 _ _ fact652 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact694 : T0Space (sp31) :=
  propLogic24 _ _ fact653 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact695 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic86 _ _ _ Shared00.fact1405 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact696 : ¬(T1Space (sp49)) :=
  propLogic86 _ _ _ Shared00.fact1407 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact697 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic86 _ _ _ Shared00.fact1399 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact698 : ¬(T2Space (sp49)) :=
  propLogic86 _ _ _ Shared00.fact1409 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact699 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic86 _ _ _ Shared00.fact1393 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact700 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic86 _ _ _ Shared00.fact1410 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact701 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic86 _ _ _ Shared00.fact1404 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact702 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic86 _ _ _ Shared00.fact1377 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact703 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic84 _ _ _ Shared03.fact1186 Shared00.fact1402 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact704 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic86 _ _ _ Shared00.fact1380 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact705 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic86 _ _ _ Shared00.fact1382 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact706 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic84 _ _ _ Shared03.fact1165 Shared00.fact1392 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact707 : ¬(CompactSpace (sp49)) :=
  propLogic83 _ _ _ Shared03.fact1159 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact708 : LocallyCompactSpace (sp49) :=
  propLogic84 _ _ _ Shared03.fact1164 Shared00.fact1400 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact709 : PrespectralSpace (sp49) :=
  propLogic84 _ _ _ Shared02.fact821 Shared00.fact1389 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact710 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic84 _ _ _ Shared03.fact1218 Shared00.fact1385 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact711 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic83 _ _ _ Shared03.fact1176 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact712 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic86 _ _ _ Shared00.fact1413 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact713 : ¬(Finite (sp49)) :=
  propLogic83 _ _ _ Shared03.fact1158 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact714 : ¬(Countable (sp49)) :=
  propLogic83 _ _ _ Shared03.fact1167 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact715 : FirstCountableTopology (sp49) :=
  propLogic84 _ _ _ Shared03.fact1170 Shared00.fact1396 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact716 : ¬(SecondCountableTopology (sp49)) :=
  propLogic83 _ _ _ Shared03.fact1189 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact717 : ¬(BaireSpace (sp49)) :=
  propLogic86 _ _ _ Shared00.fact1381 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact718 : T0Space (sp49) :=
  propLogic84 _ _ _ Shared03.fact1192 Shared00.fact1406 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact719 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic86 _ _ _ Shared03.fact632 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact720 : ¬(T1Space (sp37)) :=
  propLogic83 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact721 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic83 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact722 : ¬(T2Space (sp37)) :=
  propLogic83 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact723 : TopologyByExample.DSpace (sp37) :=
  propLogic84 _ _ _ Shared02.fact362 Shared03.fact605 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact724 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic86 _ _ _ Shared03.fact639 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact725 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic86 _ _ _ Shared03.fact629 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact726 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic86 _ _ _ Shared00.fact727 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact727 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic86 _ _ _ Shared00.fact769 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact728 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic86 _ _ _ Shared00.fact734 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact729 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic86 _ _ _ Shared00.fact740 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact730 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic84 _ _ _ Shared02.fact359 Shared00.fact751 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact731 : CompactSpace (sp37) :=
  propLogic84 _ _ _ Shared02.fact350 Shared00.fact745 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact732 : LocallyCompactSpace (sp37) :=
  propLogic84 _ _ _ Shared02.fact375 Shared00.fact766 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact733 : PrespectralSpace (sp37) :=
  propLogic84 _ _ _ Shared02.fact354 Shared00.fact748 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact734 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic84 _ _ _ Shared02.fact347 Shared03.fact592 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact735 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic83 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact736 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic83 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact737 : ¬(Finite (sp37)) :=
  propLogic83 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact738 : ¬(Countable (sp37)) :=
  propLogic83 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact739 : FirstCountableTopology (sp37) :=
  propLogic84 _ _ _ Shared02.fact369 Shared03.fact614 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact740 : ¬(SecondCountableTopology (sp37)) :=
  propLogic83 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact741 : ¬(BaireSpace (sp37)) :=
  propLogic86 _ _ _ Shared00.fact739 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact742 : T0Space (sp37) :=
  propLogic84 _ _ _ Shared02.fact393 Shared03.fact636 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact743 : TopologyByExample.TDSpace (sp58) :=
  propLogic23 _ _ _ Shared02.fact392 Shared03.fact886 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact744 : ¬(T1Space (sp58)) :=
  propLogic26 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact745 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic20 _ _ _ Shared02.fact297 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact746 : ¬(T2Space (sp58)) :=
  propLogic20 _ _ _ Shared02.fact301 («conditional_rule.sum-t2» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact747 : TopologyByExample.DSpace (sp58) :=
  propLogic23 _ _ _ Shared02.fact362 Shared03.fact603 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact748 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact626 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact749 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact627 («conditional_rule.sum-sober» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact750 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic20 _ _ _ Shared02.fact267 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact751 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic20 _ _ _ Shared02.fact299 («conditional_rule.sum-scott» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact752 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic20 _ _ _ Shared02.fact273 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact753 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic20 _ _ _ Shared02.fact272 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact754 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic23 _ _ _ Shared02.fact359 Shared03.fact864 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact755 : CompactSpace (sp58) :=
  propLogic23 _ _ _ Shared02.fact350 Shared03.fact857 («conditional_rule.sum-compact» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact756 : LocallyCompactSpace (sp58) :=
  propLogic23 _ _ _ Shared02.fact375 Shared03.fact863 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact757 : PrespectralSpace (sp58) :=
  propLogic23 _ _ _ Shared02.fact354 Shared03.fact860 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact758 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic23 _ _ _ Shared02.fact347 Shared02.fact280 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact759 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic26 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact760 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic20 _ _ _ Shared02.fact303 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact761 : ¬(Finite (sp58)) :=
  propLogic20 _ _ _ Shared02.fact294 («conditional_rule.sum-finite» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact762 : ¬(Countable (sp58)) :=
  propLogic26 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact763 : FirstCountableTopology (sp58) :=
  propLogic23 _ _ _ Shared02.fact369 Shared03.fact611 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact764 : ¬(SecondCountableTopology (sp58)) :=
  propLogic26 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact765 : ¬(BaireSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact852 («conditional_rule.sum-baire» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact766 : T0Space (sp58) :=
  propLogic23 _ _ _ Shared02.fact393 Shared03.fact635 («conditional_rule.sum-t0» (X := (sp65)) (Y := (CofiniteTopology ℕ)))
private theorem fact767 : TopologyByExample.TDSpace (sp68) :=
  propLogic23 _ _ _ fact468 Shared03.fact886 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact768 : T1Space (sp68) :=
  propLogic23 _ _ _ fact467 Shared03.fact602 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact769 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic20 _ _ _ Shared02.fact297 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact770 : ¬(T2Space (sp68)) :=
  propLogic20 _ _ _ Shared02.fact301 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact771 : TopologyByExample.DSpace (sp68) :=
  propLogic23 _ _ _ fact473 Shared03.fact603 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact772 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic20 _ _ _ Shared03.fact626 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact773 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic20 _ _ _ Shared03.fact627 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact774 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic20 _ _ _ Shared02.fact267 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact775 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic20 _ _ _ Shared02.fact299 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact776 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic20 _ _ _ Shared02.fact273 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact777 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic20 _ _ _ Shared02.fact272 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact778 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic23 _ _ _ fact494 Shared03.fact864 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact779 : CompactSpace (sp68) :=
  propLogic23 _ _ _ fact490 Shared03.fact857 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact780 : LocallyCompactSpace (sp68) :=
  propLogic23 _ _ _ fact493 Shared03.fact863 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact781 : PrespectralSpace (sp68) :=
  propLogic23 _ _ _ fact500 Shared03.fact860 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact782 : TopologyByExample.KCSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact466 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleArrow)))
private theorem fact783 : TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow :=
  propLogic1 _ _ fact782 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleArrow)))
private theorem fact784 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic23 _ _ _ fact783 Shared02.fact280 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact785 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic26 _ _ _ fact506 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact786 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic20 _ _ _ Shared02.fact303 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact787 : ¬(Finite (sp68)) :=
  propLogic20 _ _ _ Shared02.fact294 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact788 : ¬(Countable (sp68)) :=
  propLogic26 _ _ _ fact505 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact789 : FirstCountableTopology (sp68) :=
  propLogic23 _ _ _ fact504 Shared03.fact611 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact790 : ¬(SecondCountableTopology (sp68)) :=
  propLogic26 _ _ _ fact478 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact791 : ¬(BaireSpace (sp68)) :=
  propLogic20 _ _ _ Shared03.fact852 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact792 : T0Space (sp68) :=
  propLogic23 _ _ _ fact515 Shared03.fact635 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (CofiniteTopology ℕ)))
private theorem fact793 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic86 _ _ _ Shared00.fact1405 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact794 : ¬(T1Space (sp22)) :=
  propLogic83 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact795 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic83 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact796 : ¬(T2Space (sp22)) :=
  propLogic83 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact797 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic86 _ _ _ Shared00.fact1393 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact798 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic86 _ _ _ Shared00.fact1410 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact799 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic86 _ _ _ Shared00.fact1404 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact800 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic86 _ _ _ Shared00.fact1377 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact801 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic84 _ _ _ Shared02.fact379 Shared00.fact1402 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact802 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic86 _ _ _ Shared00.fact1380 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact803 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic86 _ _ _ Shared00.fact1382 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact804 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic84 _ _ _ Shared02.fact359 Shared00.fact1392 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact805 : CompactSpace (sp22) :=
  propLogic84 _ _ _ Shared02.fact350 Shared00.fact1387 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact806 : LocallyCompactSpace (sp22) :=
  propLogic84 _ _ _ Shared02.fact375 Shared00.fact1400 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact807 : PrespectralSpace (sp22) :=
  propLogic84 _ _ _ Shared02.fact354 Shared00.fact1389 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact808 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic84 _ _ _ Shared02.fact347 Shared00.fact1385 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact809 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic83 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact810 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic83 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact811 : ¬(Finite (sp22)) :=
  propLogic83 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact812 : ¬(Countable (sp22)) :=
  propLogic83 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact813 : FirstCountableTopology (sp22) :=
  propLogic84 _ _ _ Shared02.fact369 Shared00.fact1396 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact814 : ¬(SecondCountableTopology (sp22)) :=
  propLogic83 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact815 : ¬(BaireSpace (sp22)) :=
  propLogic86 _ _ _ Shared00.fact1381 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact816 : T0Space (sp22) :=
  propLogic84 _ _ _ Shared02.fact393 Shared00.fact1406 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact817 : TopologyByExample.TDSpace (sp15) :=
  propLogic84 _ _ _ Shared02.fact392 Shared00.fact708 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact818 : ¬(T1Space (sp15)) :=
  propLogic83 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact819 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic83 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact820 : ¬(T2Space (sp15)) :=
  propLogic83 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact821 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic86 _ _ _ Shared00.fact689 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact822 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic86 _ _ _ Shared00.fact714 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact823 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic86 _ _ _ Shared00.fact705 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact824 : AlexandrovDiscrete (sp15) :=
  propLogic84 _ _ _ fact594 Shared00.fact664 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact825 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic86 _ _ _ Shared00.fact701 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact826 : TopologyByExample.BSpace (sp15) :=
  propLogic84 _ _ _ Shared02.fact336 Shared00.fact667 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact827 : TopologyByExample.CSpace (sp15) :=
  propLogic84 _ _ _ Shared02.fact346 Shared00.fact673 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact828 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic84 _ _ _ Shared02.fact359 Shared00.fact684 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact829 : CompactSpace (sp15) :=
  propLogic84 _ _ _ Shared02.fact350 Shared00.fact678 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact830 : LocallyCompactSpace (sp15) :=
  propLogic84 _ _ _ Shared02.fact375 Shared00.fact700 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact831 : PrespectralSpace (sp15) :=
  propLogic84 _ _ _ Shared02.fact354 Shared00.fact681 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact832 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic84 _ _ _ Shared02.fact347 Shared00.fact676 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact833 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic83 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact834 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic83 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact835 : ¬(Finite (sp15)) :=
  propLogic83 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact836 : ¬(Countable (sp15)) :=
  propLogic83 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact837 : FirstCountableTopology (sp15) :=
  propLogic84 _ _ _ Shared02.fact369 Shared00.fact695 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact838 : ¬(SecondCountableTopology (sp15)) :=
  propLogic83 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact839 : ¬(BaireSpace (sp15)) :=
  propLogic86 _ _ _ Shared00.fact670 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact840 : T0Space (sp15) :=
  propLogic84 _ _ _ Shared02.fact393 Shared00.fact709 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact841 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic86 _ _ _ Shared00.fact1303 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact842 : ¬(T1Space (sp26)) :=
  propLogic83 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact843 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic83 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact844 : ¬(T2Space (sp26)) :=
  propLogic83 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact845 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic86 _ _ _ Shared00.fact1294 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact846 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic86 _ _ _ Shared00.fact1307 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact847 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic86 _ _ _ Shared00.fact1302 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact848 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic86 _ _ _ Shared00.fact1283 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact849 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic84 _ _ _ Shared02.fact379 Shared00.fact1300 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact850 : TopologyByExample.BSpace (sp26) :=
  propLogic84 _ _ _ Shared02.fact336 Shared00.fact1284 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact851 : TopologyByExample.CSpace (sp26) :=
  propLogic84 _ _ _ Shared02.fact346 Shared00.fact1286 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact852 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic84 _ _ _ Shared02.fact359 Shared00.fact1292 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact853 : CompactSpace (sp26) :=
  propLogic84 _ _ _ Shared02.fact350 Shared00.fact1290 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact854 : LocallyCompactSpace (sp26) :=
  propLogic84 _ _ _ Shared02.fact375 Shared00.fact1297 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact855 : PrespectralSpace (sp26) :=
  propLogic84 _ _ _ Shared02.fact354 Shared00.fact1291 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact856 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic84 _ _ _ Shared02.fact347 Shared00.fact1289 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact857 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic83 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact858 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic83 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact859 : ¬(Finite (sp26)) :=
  propLogic83 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact860 : ¬(Countable (sp26)) :=
  propLogic83 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact861 : FirstCountableTopology (sp26) :=
  propLogic84 _ _ _ Shared02.fact369 Shared00.fact1295 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact862 : ¬(SecondCountableTopology (sp26)) :=
  propLogic83 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact863 : ¬(BaireSpace (sp26)) :=
  propLogic86 _ _ _ Shared00.fact1285 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact864 : T0Space (sp26) :=
  propLogic84 _ _ _ Shared02.fact393 Shared00.fact1304 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact865 : TopologyByExample.TDSpace (sp53) :=
  propLogic23 _ _ _ Shared02.fact392 Shared03.fact464 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact866 : ¬(T1Space (sp53)) :=
  propLogic26 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact867 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic26 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact868 : ¬(T2Space (sp53)) :=
  propLogic26 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact869 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact152 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact870 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact462 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact871 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact463 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact872 : AlexandrovDiscrete (sp53) :=
  propLogic23 _ _ _ fact594 Shared03.fact135 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact873 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic23 _ _ _ Shared02.fact379 Shared03.fact460 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact874 : TopologyByExample.BSpace (sp53) :=
  propLogic23 _ _ _ Shared02.fact336 Shared03.fact450 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact875 : TopologyByExample.CSpace (sp53) :=
  propLogic23 _ _ _ Shared02.fact346 Shared03.fact452 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact876 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic23 _ _ _ Shared02.fact359 Shared03.fact137 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact877 : CompactSpace (sp53) :=
  propLogic23 _ _ _ Shared02.fact350 Shared03.fact455 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact878 : LocallyCompactSpace (sp53) :=
  propLogic23 _ _ _ Shared02.fact375 Shared03.fact136 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact879 : PrespectralSpace (sp53) :=
  propLogic23 _ _ _ Shared02.fact354 Shared03.fact456 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact880 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic23 _ _ _ Shared02.fact347 Shared03.fact454 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact881 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic26 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact882 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic26 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact883 : ¬(Finite (sp53)) :=
  propLogic26 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact884 : ¬(Countable (sp53)) :=
  propLogic26 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact885 : FirstCountableTopology (sp53) :=
  propLogic23 _ _ _ Shared02.fact369 Shared03.fact458 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact886 : ¬(SecondCountableTopology (sp53)) :=
  propLogic26 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact887 : ¬(BaireSpace (sp53)) :=
  propLogic20 _ _ _ Shared03.fact451 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact888 : T0Space (sp53) :=
  propLogic23 _ _ _ Shared02.fact393 Shared03.fact202 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact889 : TopologyByExample.TDSpace (sp62) :=
  propLogic6 _ _ _ Shared03.fact241 Shared03.fact480 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition890 : Nonempty TopologyByExample.ErdosSpace := by
  have h1770 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1770
private theorem fact891 : ¬(T1Space (sp62)) :=
  have _h1771 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1772 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic29 _ _ _ Shared03.fact481 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact892 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1775 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1776 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic98 _ _ _ Shared03.fact476 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact893 : ¬(T2Space (sp62)) :=
  have _h1779 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1780 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic29 _ _ _ Shared03.fact482 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact894 : TopologyByExample.DSpace (sp62) :=
  propLogic6 _ _ _ Shared03.fact237 Shared03.fact473 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact895 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic6 _ _ _ Shared03.fact244 Shared03.fact484 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact896 : TopologyByExample.SoberSpace (sp62) :=
  propLogic6 _ _ _ Shared03.fact234 Shared03.fact479 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact897 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h1789 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1790 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic19 _ _ _ Shared03.fact219 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact898 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h1793 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1794 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic32 _ _ _ _ _ Shared03.fact242 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact899 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h1797 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1798 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic19 _ _ _ Shared03.fact222 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact900 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h1801 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1802 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic19 _ _ _ Shared03.fact231 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact901 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  have _h1805 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1806 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic19 _ _ _ Shared03.fact235 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact902 : ¬(CompactSpace (sp62)) :=
  have _h1809 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1810 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic19 _ _ _ Shared03.fact233 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact903 : ¬(LocallyCompactSpace (sp62)) :=
  have _h1813 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1814 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic61 _ _ _ Shared03.fact230 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact904 : ¬(PrespectralSpace (sp62)) :=
  have _h1817 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1818 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic19 _ _ _ Shared03.fact221 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact905 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h1821 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1822 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic67 _ _ _ _ _ Shared03.fact107 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact906 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h1825 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1826 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic19 _ _ _ Shared03.fact240 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact907 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h1829 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1830 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic19 _ _ _ Shared03.fact217 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact908 : ¬(Finite (sp62)) :=
  have _h1833 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1834 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic19 _ _ _ Shared03.fact238 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact909 : ¬(Countable (sp62)) :=
  have _h1837 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1838 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic19 _ _ _ Shared03.fact236 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact910 : FirstCountableTopology (sp62) :=
  propLogic6 _ _ _ Shared03.fact239 Shared03.fact475 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact911 : SecondCountableTopology (sp62) :=
  propLogic6 _ _ _ Shared03.fact226 Shared03.fact478 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact912 : ¬(BaireSpace (sp62)) :=
  have _h1845 : Nonempty TopologyByExample.ErdosSpace := condition890
  have _h1846 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic64 _ _ _ _ _ _ _ Shared03.fact225 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact913 : T0Space (sp62) :=
  propLogic6 _ _ _ Shared03.fact243 Shared03.fact198 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact914 : TopologyByExample.TDSpace (sp66) :=
  propLogic24 _ _ Shared03.fact241 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ErdosSpace)))
private theorem fact915 : ¬(T1Space (sp66)) :=
  have _h1853 : Nonempty TopologyByExample.ErdosSpace := condition890
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ErdosSpace)))
private theorem fact916 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h1856 : Nonempty TopologyByExample.ErdosSpace := condition890
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact917 : ¬(T2Space (sp66)) :=
  have _h1859 : Nonempty TopologyByExample.ErdosSpace := condition890
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ErdosSpace)))
private theorem fact918 : TopologyByExample.DSpace (sp66) :=
  propLogic24 _ _ Shared03.fact237 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact919 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic24 _ _ Shared03.fact244 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ErdosSpace)))
private theorem fact920 : TopologyByExample.SoberSpace (sp66) :=
  propLogic24 _ _ Shared03.fact234 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ErdosSpace)))
private theorem fact921 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic22 _ _ Shared03.fact219 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ErdosSpace)))
private theorem fact922 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic22 _ _ Shared03.fact242 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ErdosSpace)))
private theorem fact923 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic22 _ _ Shared03.fact222 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact924 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic22 _ _ Shared03.fact231 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ErdosSpace)))
private theorem fact925 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic22 _ _ Shared03.fact235 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact926 : CompactSpace (sp66) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact927 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic22 _ _ Shared03.fact230 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ErdosSpace)))
private theorem fact928 : ¬(PrespectralSpace (sp66)) :=
  propLogic22 _ _ Shared03.fact221 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
private theorem fact929 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic24 _ _ Shared03.fact232 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ErdosSpace)))
private theorem fact930 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic22 _ _ Shared03.fact240 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ErdosSpace)))
private theorem fact931 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h1888 : Nonempty TopologyByExample.ErdosSpace := condition890
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
private theorem fact932 : ¬(Finite (sp66)) :=
  propLogic22 _ _ Shared03.fact238 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ErdosSpace)))
private theorem fact933 : ¬(Countable (sp66)) :=
  propLogic22 _ _ Shared03.fact236 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact934 : FirstCountableTopology (sp66) :=
  propLogic24 _ _ Shared03.fact239 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact935 : SecondCountableTopology (sp66) :=
  propLogic24 _ _ Shared03.fact226 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ErdosSpace)))
private theorem fact936 : ¬(BaireSpace (sp66)) :=
  propLogic22 _ _ Shared03.fact225 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ErdosSpace)))
private theorem fact937 : T0Space (sp66) :=
  propLogic24 _ _ Shared03.fact243 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ErdosSpace)))
private theorem fact938 : TopologyByExample.TDSpace (sp32) :=
  propLogic84 _ _ _ fact4 Shared02.fact654 («conditional_rule.sum-t-d» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact939 : ¬(T1Space (sp32)) :=
  propLogic86 _ _ _ Shared02.fact656 («conditional_rule.sum-t1» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact940 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic86 _ _ _ Shared02.fact648 («conditional_rule.sum-kc-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact941 : ¬(T2Space (sp32)) :=
  propLogic86 _ _ _ Shared02.fact657 («conditional_rule.sum-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact942 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic86 _ _ _ Shared02.fact645 («conditional_rule.sum-d-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact943 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic86 _ _ _ Shared02.fact658 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact944 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic86 _ _ _ Shared02.fact653 («conditional_rule.sum-sober» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact945 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic83 _ _ _ fact17 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact946 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic83 _ _ _ fact19 («conditional_rule.sum-scott» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact947 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic83 _ _ _ fact22 («conditional_rule.sum-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact948 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic83 _ _ _ fact21 («conditional_rule.sum-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact949 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic84 _ _ _ fact28 Shared02.fact643 («conditional_rule.sum-core-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact950 : CompactSpace (sp32) :=
  propLogic84 _ _ _ fact12 Shared02.fact641 («conditional_rule.sum-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact951 : LocallyCompactSpace (sp32) :=
  propLogic84 _ _ _ fact27 Shared02.fact649 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact952 : PrespectralSpace (sp32) :=
  propLogic84 _ _ _ fact36 Shared02.fact642 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact953 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic86 _ _ _ Shared02.fact640 («conditional_rule.sum-coherent» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact954 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic83 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact955 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic86 _ _ _ Shared02.fact659 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact956 : ¬(Finite (sp32)) :=
  propLogic83 _ _ _ fact15 («conditional_rule.sum-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact957 : ¬(Countable (sp32)) :=
  propLogic83 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact958 : ¬(FirstCountableTopology (sp32)) :=
  propLogic83 _ _ _ fact50 («conditional_rule.sum-first-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact959 : ¬(SecondCountableTopology (sp32)) :=
  propLogic83 _ _ _ fact14 («conditional_rule.sum-second-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact960 : BaireSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact961 : BaireSpace (sp32) :=
  propLogic84 _ _ _ fact960 Shared02.fact638 («conditional_rule.sum-baire» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact962 : T0Space (sp32) :=
  propLogic84 _ _ _ fact54 Shared02.fact655 («conditional_rule.sum-t0» (X := (TopologyByExample.FortTwoToC.Space)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact963 : TopologyByExample.TDSpace (sp61) :=
  propLogic31 _ _ _ fact4 Shared03.fact887 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact964 : T1Space (sp61) :=
  propLogic31 _ _ _ fact3 Shared03.fact840 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition965 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h1957 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h1957
private theorem fact966 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1958 : Nonempty TopologyByExample.FortTwoToC.Space := condition965
  have _h1959 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic78 _ _ _ Shared03.fact877 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact967 : ¬(T2Space (sp61)) :=
  have _h1962 : Nonempty TopologyByExample.FortTwoToC.Space := condition965
  have _h1963 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact892 («conditional_rule.product-t2» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact968 : TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact969 : TopologyByExample.DSpace (sp61) :=
  propLogic31 _ _ _ fact968 Shared03.fact870 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact970 : TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space :=
  propLogic10 _ _ _ fact34 fact54 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact971 : TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space :=
  propLogic0 _ _ fact970 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact972 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic31 _ _ _ fact971 Shared02.fact65 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact973 : TopologyByExample.SoberSpace (sp61) :=
  propLogic31 _ _ _ fact970 Shared02.fact64 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact974 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h1978 : Nonempty TopologyByExample.FortTwoToC.Space := condition965
  have _h1979 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact843 («conditional_rule.product-alexandrov» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact975 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h1982 : Nonempty TopologyByExample.FortTwoToC.Space := condition965
  have _h1983 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic91 _ _ _ _ _ Shared03.fact882 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact976 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h1986 : Nonempty TopologyByExample.FortTwoToC.Space := condition965
  have _h1987 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact847 («conditional_rule.product-b-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact977 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h1990 : Nonempty TopologyByExample.FortTwoToC.Space := condition965
  have _h1991 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact846 («conditional_rule.product-c-space» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact978 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic31 _ _ _ fact28 Shared03.fact866 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact979 : CompactSpace (sp61) :=
  propLogic31 _ _ _ fact12 Shared03.fact858 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact980 : LocallyCompactSpace (sp61) :=
  propLogic31 _ _ _ fact27 Shared03.fact865 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact981 : PrespectralSpace (sp61) :=
  propLogic31 _ _ _ fact36 Shared03.fact861 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact982 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h2002 : Nonempty TopologyByExample.FortTwoToC.Space := condition965
  have _h2003 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic74 _ _ _ _ _ Shared03.fact855 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact983 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h2006 : Nonempty TopologyByExample.FortTwoToC.Space := condition965
  have _h2007 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact880 («conditional_rule.product-noetherian» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact984 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h2010 : Nonempty TopologyByExample.FortTwoToC.Space := condition965
  have _h2011 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact841 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact985 : ¬(Finite (sp61)) :=
  have _h2014 : Nonempty TopologyByExample.FortTwoToC.Space := condition965
  have _h2015 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact872 («conditional_rule.product-finite» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact986 : ¬(Countable (sp61)) :=
  have _h2018 : Nonempty TopologyByExample.FortTwoToC.Space := condition965
  have _h2019 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact868 («conditional_rule.product-countable» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact987 : ¬(FirstCountableTopology (sp61)) :=
  have _h2022 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic12 _ _ fact50 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact988 : ¬(SecondCountableTopology (sp61)) :=
  have _h2025 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic12 _ _ fact14 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact989 : BaireSpace (sp61) :=
  have _h2028 : Nonempty TopologyByExample.FortTwoToC.Space := condition965
  have _h2029 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic73 _ _ _ _ _ _ _ fact960 Shared03.fact865 Shared02.fact65 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact990 : T0Space (sp61) :=
  propLogic31 _ _ _ fact54 Shared03.fact889 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.FortTwoToC.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact991 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic86 _ _ _ Shared02.fact691 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact992 : ¬(T1Space (sp16)) :=
  propLogic83 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact993 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic83 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact994 : ¬(T2Space (sp16)) :=
  propLogic83 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact995 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic86 _ _ _ Shared02.fact682 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact996 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic86 _ _ _ Shared02.fact696 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact997 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic86 _ _ _ Shared02.fact689 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact998 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic86 _ _ _ Shared02.fact663 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact999 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic86 _ _ _ Shared02.fact687 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1000 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic86 _ _ _ Shared02.fact666 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1001 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic86 _ _ _ Shared02.fact673 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1002 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic84 _ _ _ Shared02.fact359 Shared02.fact680 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1003 : CompactSpace (sp16) :=
  propLogic84 _ _ _ Shared02.fact350 Shared02.fact677 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1004 : LocallyCompactSpace (sp16) :=
  propLogic84 _ _ _ Shared02.fact375 Shared02.fact686 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1005 : PrespectralSpace (sp16) :=
  propLogic84 _ _ _ Shared02.fact354 Shared02.fact678 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1006 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic84 _ _ _ Shared02.fact347 Shared02.fact675 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1007 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic83 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1008 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic83 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1009 : ¬(Finite (sp16)) :=
  propLogic83 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1010 : ¬(Countable (sp16)) :=
  propLogic83 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1011 : ¬(FirstCountableTopology (sp16)) :=
  propLogic86 _ _ _ Shared02.fact684 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1012 : ¬(SecondCountableTopology (sp16)) :=
  propLogic83 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1013 : BaireSpace (sp16) :=
  propLogic84 _ _ _ Shared02.fact343 Shared02.fact672 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1014 : T0Space (sp16) :=
  propLogic84 _ _ _ Shared02.fact393 Shared02.fact693 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1015 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic29 _ _ _ Shared03.fact1044 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1016 : ¬(T1Space (sp54)) :=
  propLogic19 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1017 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic19 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1018 : ¬(T2Space (sp54)) :=
  propLogic19 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1019 : TopologyByExample.DSpace (sp54) :=
  propLogic89 _ _ _ Shared02.fact362 Shared03.fact1036 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1020 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic89 _ _ _ Shared02.fact400 Shared03.fact1028 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1021 : TopologyByExample.SoberSpace (sp54) :=
  propLogic89 _ _ _ Shared02.fact387 Shared03.fact1027 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1022 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic29 _ _ _ Shared02.fact661 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1023 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic29 _ _ _ Shared02.fact794 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1024 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic29 _ _ _ Shared02.fact665 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1025 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic29 _ _ _ Shared02.fact664 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1026 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic89 _ _ _ Shared02.fact359 Shared03.fact1033 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1027 : CompactSpace (sp54) :=
  propLogic89 _ _ _ Shared02.fact350 Shared02.fact676 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1028 : LocallyCompactSpace (sp54) :=
  propLogic89 _ _ _ Shared02.fact375 Shared03.fact1026 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1029 : PrespectralSpace (sp54) :=
  propLogic89 _ _ _ Shared02.fact354 Shared03.fact1025 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1030 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic89 _ _ _ Shared02.fact347 Shared01.fact952 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1031 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic19 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1032 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic19 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1033 : ¬(Finite (sp54)) :=
  propLogic19 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1034 : ¬(Countable (sp54)) :=
  propLogic19 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1035 : ¬(FirstCountableTopology (sp54)) :=
  propLogic29 _ _ _ Shared03.fact1038 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1036 : ¬(SecondCountableTopology (sp54)) :=
  propLogic19 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1037 : BaireSpace (sp54) :=
  propLogic89 _ _ _ Shared02.fact343 Shared01.fact951 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1038 : T0Space (sp54) :=
  propLogic89 _ _ _ Shared02.fact393 Shared03.fact1035 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1039 : TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FortTwoToC.Space)))
private theorem fact1040 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic22 _ _ fact238 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1041 : ¬(T1Space (sp30)) :=
  have _h2134 : Nonempty (sp52) := condition264
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1042 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h2137 : Nonempty (sp52) := condition264
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1043 : ¬(T2Space (sp30)) :=
  have _h2140 : Nonempty (sp52) := condition264
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1044 : TopologyByExample.DSpace (sp30) :=
  propLogic24 _ _ fact242 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1045 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic24 _ _ fact243 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1046 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic22 _ _ fact244 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1047 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic21 _ _ fact245 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1048 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic27 _ _ _ fact246 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1049 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic22 _ _ fact247 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1050 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic22 _ _ fact248 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1051 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic22 _ _ fact249 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1052 : ¬(CompactSpace (sp30)) :=
  propLogic22 _ _ fact250 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1053 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic22 _ _ fact251 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1054 : ¬(PrespectralSpace (sp30)) :=
  propLogic22 _ _ fact252 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1055 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic24 _ _ fact253 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1056 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic22 _ _ fact254 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1057 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h2169 : Nonempty (sp52) := condition264
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1058 : ¬(Finite (sp30)) :=
  propLogic22 _ _ fact256 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1059 : Countable (sp30) :=
  propLogic24 _ _ fact257 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1060 : ¬(FirstCountableTopology (sp30)) :=
  propLogic22 _ _ fact258 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1061 : ¬(SecondCountableTopology (sp30)) :=
  propLogic22 _ _ fact259 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1062 : BaireSpace (sp30) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1063 : T0Space (sp30) :=
  propLogic24 _ _ fact261 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1064 : TopologyByExample.TDSpace (sp56) :=
  propLogic16 _ _ Shared03.fact572 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1065 : TopologyByExample.PathPreconnectedSpace (sp56) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp67)))
private theorem fact1066 : PreconnectedSpace (sp56) :=
  propLogic1 _ _ fact1065 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp56)))
private theorem fact1067 : TopologyByExample.HasIsolatedPoint (sp56) :=
  propLogic15 _ («conditional_rule.closed-extension-isolated-point» (X := (sp67)))
private theorem fact1068 : ¬(Finite (sp56)) :=
  propLogic14 _ _ Shared03.fact549 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1069 : ¬(Subsingleton (sp56)) :=
  propLogic13 _ _ fact1068 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp56)))
private theorem fact1070 : ¬(T1Space (sp56)) :=
  propLogic90 _ _ _ _ fact1066 fact1067 fact1069 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp56)))
private theorem fact1071 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp56)) :=
  propLogic13 _ _ fact1070 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp56)))
private theorem fact1072 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic2 _ _ fact1071 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp56)))
private theorem fact1073 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic14 _ _ Shared03.fact569 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1074 : ¬(T2Space (sp56)) :=
  propLogic13 _ _ fact1073 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp56)))
private theorem fact1075 : TopologyByExample.DSpace (sp56) :=
  propLogic16 _ _ Shared03.fact547 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1076 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic16 _ _ Shared03.fact543 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1077 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic12 _ _ Shared03.fact513 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1078 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic102 _ _ _ Shared03.fact573 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1079 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic14 _ _ Shared03.fact517 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1080 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic14 _ _ Shared03.fact516 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1081 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic14 _ _ Shared03.fact544 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1082 : ¬(CompactSpace (sp56)) :=
  propLogic14 _ _ Shared03.fact524 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1083 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic14 _ _ Shared03.fact515 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1084 : ¬(PrespectralSpace (sp56)) :=
  propLogic14 _ _ Shared03.fact536 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1085 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic16 _ _ Shared03.fact533 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1086 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic14 _ _ Shared03.fact566 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1087 : ¬(SecondCountableTopology (sp56)) :=
  propLogic14 _ _ Shared03.fact575 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1088 : ¬(IndiscreteTopology (sp56)) :=
  propLogic2 _ _ fact1087 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp56)))
private theorem fact1089 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic38 _ _ _ fact1066 fact1088 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp56)))
private theorem fact1090 : Countable (sp56) :=
  propLogic16 _ _ Shared03.fact520 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1091 : ¬(FirstCountableTopology (sp56)) :=
  propLogic14 _ _ Shared03.fact553 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1092 : BaireSpace (sp56) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1093 : T0Space (sp56) :=
  propLogic16 _ _ Shared03.fact568 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1094 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic14 _ _ fact262 («conditional_rule.closed-extension-t-d» (X := (sp34)))
private theorem fact1095 : ¬(T1Space (sp9)) :=
  propLogic13 _ _ fact1094 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp9)))
private theorem fact1096 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp9)) :=
  propLogic13 _ _ fact1095 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp9)))
private theorem fact1097 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic2 _ _ fact1096 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp9)))
private theorem fact1098 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp34)))
private theorem fact1099 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp34)) :=
  have _h2256 : Nonempty (sp52) := condition264
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp52)))
private theorem fact1100 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic12 _ _ fact1099 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp34)))
private theorem fact1101 : ¬(T2Space (sp9)) :=
  propLogic35 _ _ _ fact1098 fact1100 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1102 : TopologyByExample.DSpace (sp9) :=
  propLogic16 _ _ fact268 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1103 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic16 _ _ fact269 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1104 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic14 _ _ fact270 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1105 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic12 _ _ fact271 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1106 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic102 _ _ _ fact272 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1107 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic14 _ _ fact273 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1108 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic14 _ _ fact274 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1109 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic14 _ _ fact275 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1110 : CompactSpace (sp9) :=
  propLogic16 _ _ fact276 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1111 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic14 _ _ fact277 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1112 : ¬(PrespectralSpace (sp9)) :=
  propLogic14 _ _ fact278 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1113 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic16 _ _ fact279 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1114 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic14 _ _ fact280 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1115 : LocallyPathConnectedSpace (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp34)))
private theorem fact1116 : LocallyConnectedSpace (sp9) :=
  propLogic1 _ _ fact1115 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp9)))
private theorem fact1117 : CountablyCompactSpace (sp34) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp52)))
private theorem fact1118 : CountablyCompactSpace (sp9) :=
  propLogic16 _ _ fact1117 («conditional_rule.closed-extension-countably-compact» (X := (sp34)))
private theorem fact1119 : ¬(FirstCountableTopology (sp9)) :=
  propLogic14 _ _ fact284 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1120 : ¬(PerfectlyNormalSpace (sp9)) :=
  propLogic38 _ _ _ fact1118 fact1119 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp9)))
private theorem fact1121 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic38 _ _ _ fact1116 fact1120 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp9)))
private theorem fact1122 : ¬(Finite (sp9)) :=
  propLogic14 _ _ fact282 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1123 : Countable (sp9) :=
  propLogic16 _ _ fact283 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1124 : ¬(SecondCountableTopology (sp9)) :=
  propLogic14 _ _ fact285 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1125 : BaireSpace (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1126 : T0Space (sp9) :=
  propLogic16 _ _ fact287 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1127 : TopologyByExample.TDSpace (sp36) :=
  propLogic16 _ _ Shared03.fact578 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1128 : Countable (sp36) :=
  propLogic16 _ _ Shared03.fact546 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1129 : TopologyByExample.UltraconnectedSpace (sp57) :=
  propLogic15 _ («conditional_rule.open-extension-ultraconnected» (X := (sp67)))
private theorem fact1130 : TopologyByExample.UltraconnectedSpace (sp36) :=
  propLogic16 _ _ fact1129 («conditional_rule.closed-extension-ultraconnected» (X := (sp57)))
private theorem fact1131 : NormalSpace (sp36) :=
  propLogic1 _ _ fact1130 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp36)))
private theorem fact1132 : CountablyCompactSpace (sp57) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp67)))
private theorem fact1133 : CountablyCompactSpace (sp36) :=
  propLogic16 _ _ fact1132 («conditional_rule.closed-extension-countably-compact» (X := (sp57)))
private theorem fact1134 : ¬(FirstCountableTopology (sp36)) :=
  propLogic14 _ _ Shared03.fact554 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1135 : ¬(PerfectlyNormalSpace (sp36)) :=
  propLogic38 _ _ _ fact1133 fact1134 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp36)))
private theorem fact1136 : ¬(T1Space (sp36)) :=
  propLogic90 _ _ _ _ fact1128 fact1131 fact1135 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp36)))
private theorem fact1137 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp36)) :=
  propLogic13 _ _ fact1136 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp36)))
private theorem fact1138 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic2 _ _ fact1137 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp36)))
private theorem fact1139 : TopologyByExample.PathPreconnectedSpace (sp36) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp57)))
private theorem fact1140 : TopologyByExample.PathPreconnectedSpace (sp57) :=
  propLogic15 _ («conditional_rule.open-extension-path-connected» (X := (sp67)))
private theorem fact1141 : ¬(Subsingleton (sp57)) :=
  propLogic13 _ _ Shared03.fact550 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp57)))
private theorem fact1142 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp57)) :=
  propLogic43 _ _ _ fact1140 fact1141 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp57)))
private theorem fact1143 : ¬(TopologyByExample.ArcConnectedSpace (sp36)) :=
  propLogic12 _ _ fact1142 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp57)))
private theorem fact1144 : ¬(T2Space (sp36)) :=
  propLogic35 _ _ _ fact1139 fact1143 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp36)))
private theorem fact1145 : TopologyByExample.DSpace (sp36) :=
  propLogic16 _ _ Shared03.fact548 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1146 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic16 _ _ Shared03.fact581 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1147 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic14 _ _ Shared03.fact577 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1148 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic12 _ _ Shared03.fact514 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1149 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic102 _ _ _ Shared03.fact574 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1150 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic14 _ _ Shared03.fact518 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1151 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic14 _ _ Shared03.fact530 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1152 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic14 _ _ Shared03.fact545 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1153 : CompactSpace (sp36) :=
  propLogic16 _ _ Shared03.fact535 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1154 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic14 _ _ Shared03.fact560 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1155 : ¬(PrespectralSpace (sp36)) :=
  propLogic14 _ _ Shared03.fact537 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1156 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic16 _ _ Shared03.fact534 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1157 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic14 _ _ Shared03.fact567 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1158 : LocallyPathConnectedSpace (sp36) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp57)))
private theorem fact1159 : LocallyConnectedSpace (sp36) :=
  propLogic1 _ _ fact1158 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp36)))
private theorem fact1160 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic38 _ _ _ fact1159 fact1135 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp36)))
private theorem fact1161 : ¬(Finite (sp36)) :=
  propLogic14 _ _ Shared03.fact550 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1162 : ¬(SecondCountableTopology (sp36)) :=
  propLogic14 _ _ Shared03.fact576 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1163 : BaireSpace (sp36) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1164 : T0Space (sp36) :=
  propLogic16 _ _ Shared03.fact579 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1165 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic20 _ _ _ Shared00.fact1076 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1166 : ¬(T1Space (sp29)) :=
  propLogic26 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1167 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic26 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1168 : ¬(T2Space (sp29)) :=
  propLogic26 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1169 : TopologyByExample.DSpace (sp29) :=
  propLogic23 _ _ _ Shared02.fact362 Shared00.fact1060 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1170 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic23 _ _ _ Shared02.fact400 Shared00.fact1083 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1171 : TopologyByExample.SoberSpace (sp29) :=
  propLogic23 _ _ _ Shared02.fact387 Shared00.fact1075 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1172 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic20 _ _ _ Shared00.fact1033 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1173 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic20 _ _ _ Shared00.fact1072 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1174 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic20 _ _ _ Shared00.fact1036 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1175 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic20 _ _ _ Shared00.fact1045 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1176 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic23 _ _ _ Shared02.fact359 Shared00.fact1053 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1177 : CompactSpace (sp29) :=
  propLogic23 _ _ _ Shared02.fact350 Shared00.fact1049 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1178 : LocallyCompactSpace (sp29) :=
  propLogic23 _ _ _ Shared02.fact375 Shared00.fact1068 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1179 : ¬(PrespectralSpace (sp29)) :=
  propLogic20 _ _ _ Shared00.fact1050 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1180 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic20 _ _ _ Shared00.fact1047 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1181 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic26 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1182 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic26 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1183 : ¬(Finite (sp29)) :=
  propLogic26 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1184 : ¬(Countable (sp29)) :=
  propLogic26 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1185 : FirstCountableTopology (sp29) :=
  propLogic23 _ _ _ Shared02.fact369 Shared00.fact1065 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1186 : ¬(SecondCountableTopology (sp29)) :=
  propLogic26 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1187 : BaireSpace (sp29) :=
  propLogic23 _ _ _ Shared02.fact343 Shared00.fact1040 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1188 : T0Space (sp29) :=
  propLogic23 _ _ _ Shared02.fact393 Shared00.fact1078 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1189 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic83 _ _ _ Shared03.fact812 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1190 : ¬(T1Space (sp19)) :=
  propLogic86 _ _ _ Shared02.fact1072 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1191 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic86 _ _ _ Shared02.fact1065 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1192 : ¬(T2Space (sp19)) :=
  propLogic86 _ _ _ Shared02.fact1073 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1193 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic86 _ _ _ Shared02.fact1062 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1194 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic86 _ _ _ Shared02.fact1074 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1195 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic86 _ _ _ Shared02.fact1070 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1196 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic83 _ _ _ Shared03.fact813 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1197 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic84 _ _ _ Shared03.fact664 Shared02.fact1068 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1198 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic83 _ _ _ Shared03.fact817 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1199 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic83 _ _ _ Shared03.fact816 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1200 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic84 _ _ _ Shared03.fact830 Shared02.fact1060 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1201 : ¬(CompactSpace (sp19)) :=
  propLogic86 _ _ _ Shared02.fact1058 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1202 : LocallyCompactSpace (sp19) :=
  propLogic84 _ _ _ Shared03.fact820 Shared02.fact1066 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1203 : PrespectralSpace (sp19) :=
  propLogic84 _ _ _ Shared03.fact819 Shared02.fact1059 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1204 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic86 _ _ _ Shared02.fact1057 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1205 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic86 _ _ _ Shared02.fact1067 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1206 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic86 _ _ _ Shared02.fact1075 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1207 : ¬(Finite (sp19)) :=
  propLogic86 _ _ _ Shared02.fact1063 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1208 : ¬(Countable (sp19)) :=
  propLogic86 _ _ _ Shared02.fact1061 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1209 : FirstCountableTopology (sp19) :=
  propLogic84 _ _ _ Shared03.fact655 Shared02.fact1064 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1210 : ¬(SecondCountableTopology (sp19)) :=
  propLogic86 _ _ _ Shared02.fact1069 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1211 : BaireSpace (sp19) :=
  propLogic84 _ _ _ Shared03.fact1155 Shared02.fact1056 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1212 : T0Space (sp19) :=
  propLogic84 _ _ _ Shared03.fact680 Shared02.fact1071 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1213 : ¬(T1Space (sp48)) :=
  propLogic86 _ _ _ Shared02.fact833 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1214 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic86 _ _ _ Shared02.fact827 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1215 : ¬(T2Space (sp48)) :=
  propLogic86 _ _ _ Shared02.fact834 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1216 : TopologyByExample.DSpace (sp48) :=
  propLogic84 _ _ _ Shared02.fact1313 Shared02.fact572 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1217 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic84 _ _ _ Shared03.fact822 Shared02.fact835 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1218 : TopologyByExample.SoberSpace (sp48) :=
  propLogic84 _ _ _ Shared03.fact821 Shared02.fact832 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1219 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic86 _ _ _ Shared02.fact836 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1220 : ¬(Finite (sp48)) :=
  propLogic86 _ _ _ Shared02.fact826 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1221 : BaireSpace (sp48) :=
  propLogic84 _ _ _ Shared03.fact1155 Shared02.fact817 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1222 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic22 _ _ fact403 («conditional_rule.closed-extension-t-d» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1223 : Nonempty (sp46) := by
  have h2505 : Nonempty (sp65) := condition424
  let : Nonempty (sp65) := h2505
  have h2506 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2506
  have h2504 : Nonempty (sp46) := inferInstance
  exact h2504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1224 : Nonempty (sp8) := by
  have h2507 : Nonempty (sp46) := condition1223
  let : Nonempty (sp46) := h2507
  have h2503 : Nonempty (sp8) := inferInstance
  exact h2503
private theorem fact1225 : ¬(T1Space (sp3)) :=
  have _h2508 : Nonempty (sp8) := condition1224
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp8)))
private theorem fact1226 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2511 : Nonempty (sp8) := condition1224
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp8)))
private theorem fact1227 : ¬(T2Space (sp3)) :=
  have _h2514 : Nonempty (sp8) := condition1224
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp8)))
private theorem fact1228 : TopologyByExample.DSpace (sp3) :=
  propLogic24 _ _ fact408 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1229 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic22 _ _ fact409 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1230 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic22 _ _ fact410 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1231 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic21 _ _ fact411 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1232 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic27 _ _ _ fact412 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1233 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic22 _ _ fact413 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1234 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic22 _ _ fact414 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1235 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic24 _ _ fact416 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1236 : CompactSpace (sp3) :=
  propLogic24 _ _ fact418 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1237 : LocallyCompactSpace (sp3) :=
  propLogic24 _ _ fact420 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1238 : PrespectralSpace (sp3) :=
  propLogic24 _ _ fact422 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1239 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic22 _ _ fact427 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1240 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic22 _ _ fact429 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1241 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2543 : Nonempty (sp8) := condition1224
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact1242 : ¬(Finite (sp3)) :=
  propLogic22 _ _ fact431 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1243 : ¬(Countable (sp3)) :=
  propLogic22 _ _ fact433 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1244 : FirstCountableTopology (sp3) :=
  propLogic24 _ _ fact435 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1245 : ¬(SecondCountableTopology (sp3)) :=
  propLogic22 _ _ fact437 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1246 : BaireSpace (sp3) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1247 : T0Space (sp3) :=
  propLogic24 _ _ fact440 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1248 : TopologyByExample.TDSpace (sp10) :=
  propLogic24 _ _ fact441 («conditional_rule.closed-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1249 : Nonempty (sp35) := by
  have h2561 : Nonempty (sp65) := condition424
  let : Nonempty (sp65) := h2561
  have h2560 : Nonempty (sp35) := inferInstance
  exact h2560
private theorem fact1250 : ¬(T1Space (sp10)) :=
  have _h2562 : Nonempty (sp35) := condition1249
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1251 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2565 : Nonempty (sp35) := condition1249
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1252 : ¬(T2Space (sp10)) :=
  have _h2568 : Nonempty (sp35) := condition1249
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1253 : TopologyByExample.DSpace (sp10) :=
  propLogic24 _ _ fact445 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1254 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic22 _ _ fact446 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1255 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic22 _ _ fact447 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1256 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic21 _ _ fact448 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1257 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic27 _ _ _ fact449 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1258 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic22 _ _ fact450 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1259 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic22 _ _ fact451 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1260 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic24 _ _ fact452 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1261 : CompactSpace (sp10) :=
  propLogic24 _ _ fact453 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1262 : LocallyCompactSpace (sp10) :=
  propLogic24 _ _ fact454 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1263 : PrespectralSpace (sp10) :=
  propLogic24 _ _ fact455 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1264 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic22 _ _ fact456 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1265 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic22 _ _ fact457 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1266 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2597 : Nonempty (sp35) := condition1249
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1267 : ¬(Finite (sp10)) :=
  propLogic22 _ _ fact459 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1268 : ¬(Countable (sp10)) :=
  propLogic22 _ _ fact460 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1269 : FirstCountableTopology (sp10) :=
  propLogic24 _ _ fact461 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1270 : ¬(SecondCountableTopology (sp10)) :=
  propLogic22 _ _ fact462 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1271 : BaireSpace (sp10) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1272 : T0Space (sp10) :=
  propLogic24 _ _ fact464 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1273 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic86 _ _ _ Shared01.fact602 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1274 : ¬(T1Space (sp20)) :=
  propLogic83 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1275 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic83 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1276 : ¬(T2Space (sp20)) :=
  propLogic83 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1277 : TopologyByExample.DSpace (sp20) :=
  propLogic84 _ _ _ Shared02.fact362 Shared01.fact597 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1278 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic84 _ _ _ Shared02.fact400 Shared01.fact604 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1279 : TopologyByExample.SoberSpace (sp20) :=
  propLogic84 _ _ _ Shared02.fact387 Shared01.fact601 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1280 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic86 _ _ _ Shared01.fact585 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1281 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic86 _ _ _ Shared01.fact600 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1282 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic86 _ _ _ Shared01.fact586 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1283 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic86 _ _ _ Shared01.fact591 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1284 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic84 _ _ _ Shared02.fact359 Shared01.fact596 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1285 : CompactSpace (sp20) :=
  propLogic84 _ _ _ Shared02.fact350 Shared01.fact594 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1286 : LocallyCompactSpace (sp20) :=
  propLogic84 _ _ _ Shared02.fact375 Shared01.fact599 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1287 : PrespectralSpace (sp20) :=
  propLogic84 _ _ _ Shared02.fact354 Shared01.fact595 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1288 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic86 _ _ _ Shared01.fact592 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1289 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic83 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1290 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic83 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1291 : ¬(Finite (sp20)) :=
  propLogic83 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1292 : ¬(Countable (sp20)) :=
  propLogic83 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1293 : FirstCountableTopology (sp20) :=
  propLogic84 _ _ _ Shared02.fact369 Shared01.fact598 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1294 : ¬(SecondCountableTopology (sp20)) :=
  propLogic83 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1295 : BaireSpace (sp20) :=
  propLogic84 _ _ _ Shared02.fact343 Shared01.fact590 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1296 : T0Space (sp20) :=
  propLogic84 _ _ _ Shared02.fact393 Shared01.fact603 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1297 : TopologyByExample.TDSpace (sp46) :=
  propLogic31 _ _ _ Shared02.fact392 Shared03.fact887 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1298 : ¬(T1Space (sp46)) :=
  have _h2662 : Nonempty (sp65) := condition424
  have _h2663 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic26 _ _ _ Shared02.fact394 («conditional_rule.product-t1» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1299 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h2666 : Nonempty (sp65) := condition424
  have _h2667 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic78 _ _ _ Shared03.fact877 («conditional_rule.product-kc-space-factors» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1300 : ¬(T2Space (sp46)) :=
  have _h2670 : Nonempty (sp65) := condition424
  have _h2671 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact892 («conditional_rule.product-t2» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1301 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic31 _ _ _ Shared02.fact400 Shared02.fact65 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1302 : TopologyByExample.SoberSpace (sp46) :=
  propLogic31 _ _ _ Shared02.fact387 Shared02.fact64 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1303 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h2678 : Nonempty (sp65) := condition424
  have _h2679 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact843 («conditional_rule.product-alexandrov» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1304 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h2682 : Nonempty (sp65) := condition424
  have _h2683 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic91 _ _ _ _ _ Shared03.fact882 («conditional_rule.product-scott-transfers» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1305 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h2686 : Nonempty (sp65) := condition424
  have _h2687 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact847 («conditional_rule.product-b-space» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1306 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h2690 : Nonempty (sp65) := condition424
  have _h2691 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact846 («conditional_rule.product-c-space» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1307 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h2694 : Nonempty (sp65) := condition424
  have _h2695 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact841 («conditional_rule.product-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1308 : ¬(Finite (sp46)) :=
  have _h2698 : Nonempty (sp65) := condition424
  have _h2699 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic20 _ _ _ Shared03.fact872 («conditional_rule.product-finite» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1309 : BaireSpace (sp46) :=
  have _h2702 : Nonempty (sp65) := condition424
  have _h2703 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition425
  propLogic73 _ _ _ _ _ _ _ Shared02.fact343 Shared03.fact865 Shared02.fact65 («conditional_rule.product-baire-transfers» (X := (sp65)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1310 : TopologyByExample.TDSpace (sp63) :=
  propLogic23 _ _ _ fact468 Shared03.fact887 («conditional_rule.sum-t-d» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1311 : T1Space (sp63) :=
  propLogic23 _ _ _ fact467 Shared03.fact840 («conditional_rule.sum-t1» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1312 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic20 _ _ _ Shared03.fact877 («conditional_rule.sum-kc-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1313 : ¬(T2Space (sp63)) :=
  propLogic20 _ _ _ Shared03.fact892 («conditional_rule.sum-t2» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1314 : TopologyByExample.DSpace (sp63) :=
  propLogic23 _ _ _ fact473 Shared03.fact870 («conditional_rule.sum-d-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1315 : TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact782 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1316 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic23 _ _ _ fact1315 Shared02.fact65 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1317 : TopologyByExample.SoberSpace (sp63) :=
  propLogic23 _ _ _ fact503 Shared02.fact64 («conditional_rule.sum-sober» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1318 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic20 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1319 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic20 _ _ _ Shared03.fact882 («conditional_rule.sum-scott» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1320 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic20 _ _ _ Shared03.fact847 («conditional_rule.sum-b-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1321 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic20 _ _ _ Shared03.fact846 («conditional_rule.sum-c-space» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1322 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic23 _ _ _ fact494 Shared03.fact866 («conditional_rule.sum-core-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1323 : CompactSpace (sp63) :=
  propLogic23 _ _ _ fact490 Shared03.fact858 («conditional_rule.sum-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1324 : LocallyCompactSpace (sp63) :=
  propLogic23 _ _ _ fact493 Shared03.fact865 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1325 : PrespectralSpace (sp63) :=
  propLogic23 _ _ _ fact500 Shared03.fact861 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1326 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  propLogic20 _ _ _ Shared03.fact855 («conditional_rule.sum-coherent» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1327 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic20 _ _ _ Shared03.fact880 («conditional_rule.sum-noetherian» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1328 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic20 _ _ _ Shared03.fact841 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1329 : ¬(Finite (sp63)) :=
  propLogic20 _ _ _ Shared03.fact872 («conditional_rule.sum-finite» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1330 : ¬(Countable (sp63)) :=
  propLogic20 _ _ _ Shared03.fact868 («conditional_rule.sum-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1331 : FirstCountableTopology (sp63) :=
  propLogic23 _ _ _ fact504 Shared03.fact875 («conditional_rule.sum-first-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1332 : ¬(SecondCountableTopology (sp63)) :=
  propLogic26 _ _ _ fact478 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1333 : CountablyCompactSpace TopologyByExample.DoubleArrow :=
  propLogic0 _ _ fact490 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1334 : BaireSpace TopologyByExample.DoubleArrow :=
  propLogic6 _ _ _ fact1333 fact492 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.DoubleArrow)))
private theorem fact1335 : BaireSpace (sp63) :=
  propLogic23 _ _ _ fact1334 Shared02.fact66 («conditional_rule.sum-baire» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1336 : T0Space (sp63) :=
  propLogic23 _ _ _ fact515 Shared03.fact889 («conditional_rule.sum-t0» (X := (TopologyByExample.DoubleArrow)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1337 : ¬(T1Space (sp44)) :=
  have _h2761 : Nonempty (sp65) := condition424
  have _h2762 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic26 _ _ _ Shared02.fact394 («conditional_rule.product-t1» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1338 : ¬(T1Space (sp13)) :=
  propLogic86 _ _ _ fact1337 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1339 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h2767 : Nonempty (sp65) := condition424
  have _h2768 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic104 _ _ _ Shared02.fact374 («conditional_rule.product-kc-space-factors» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1340 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic86 _ _ _ fact1339 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1341 : ¬(T2Space (sp44)) :=
  have _h2773 : Nonempty (sp65) := condition424
  have _h2774 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic26 _ _ _ Shared02.fact396 («conditional_rule.product-t2» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1342 : ¬(T2Space (sp13)) :=
  propLogic86 _ _ _ fact1341 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1343 : TopologyByExample.DSpace (sp13) :=
  propLogic84 _ _ _ Shared02.fact1313 Shared00.fact958 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1344 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic84 _ _ _ Shared03.fact822 Shared00.fact971 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1345 : TopologyByExample.SoberSpace (sp13) :=
  propLogic84 _ _ _ Shared03.fact821 Shared00.fact967 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1346 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h2785 : Nonempty (sp65) := condition424
  have _h2786 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic26 _ _ _ Shared02.fact407 («conditional_rule.product-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1347 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic86 _ _ _ fact1346 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1348 : ¬(Finite (sp44)) :=
  have _h2791 : Nonempty (sp65) := condition424
  have _h2792 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition546
  propLogic26 _ _ _ Shared02.fact364 («conditional_rule.product-finite» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1349 : ¬(Finite (sp13)) :=
  propLogic86 _ _ _ fact1348 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1350 : BaireSpace (sp13) :=
  propLogic84 _ _ _ Shared03.fact1155 Shared00.fact948 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp44)))
private theorem fact1351 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic20 _ _ _ Shared03.fact1013 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1352 : ¬(T1Space (sp27)) :=
  propLogic26 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1353 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1354 : ¬(T2Space (sp27)) :=
  propLogic26 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1355 : TopologyByExample.DSpace (sp27) :=
  propLogic23 _ _ _ Shared02.fact362 Shared03.fact1002 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1356 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic23 _ _ _ Shared02.fact400 Shared03.fact1020 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1357 : TopologyByExample.SoberSpace (sp27) :=
  propLogic23 _ _ _ Shared02.fact387 Shared03.fact1012 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1358 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic20 _ _ _ Shared03.fact991 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1359 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic23 _ _ _ Shared02.fact379 Shared03.fact1009 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1360 : TopologyByExample.BSpace (sp27) :=
  propLogic23 _ _ _ Shared02.fact336 Shared03.fact992 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1361 : TopologyByExample.CSpace (sp27) :=
  propLogic23 _ _ _ Shared02.fact346 Shared03.fact995 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1362 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic23 _ _ _ Shared02.fact359 Shared03.fact1000 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1363 : CompactSpace (sp27) :=
  propLogic23 _ _ _ Shared02.fact350 Shared03.fact998 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1364 : LocallyCompactSpace (sp27) :=
  propLogic23 _ _ _ Shared02.fact375 Shared03.fact1007 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1365 : PrespectralSpace (sp27) :=
  propLogic23 _ _ _ Shared02.fact354 Shared03.fact999 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1366 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic20 _ _ _ Shared03.fact996 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1367 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1368 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic26 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1369 : ¬(Finite (sp27)) :=
  propLogic26 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1370 : ¬(Countable (sp27)) :=
  propLogic26 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1371 : FirstCountableTopology (sp27) :=
  propLogic23 _ _ _ Shared02.fact369 Shared03.fact1004 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1372 : ¬(SecondCountableTopology (sp27)) :=
  propLogic26 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1373 : BaireSpace (sp27) :=
  propLogic23 _ _ _ Shared02.fact343 Shared03.fact994 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1374 : T0Space (sp27) :=
  propLogic23 _ _ _ Shared02.fact393 Shared03.fact1014 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1375 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic86 _ _ _ Shared03.fact837 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1376 : ¬(T1Space (sp11)) :=
  propLogic83 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1377 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic83 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1378 : ¬(T2Space (sp11)) :=
  propLogic83 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1379 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic86 _ _ _ Shared03.fact832 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1380 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic86 _ _ _ Shared03.fact839 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1381 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic86 _ _ _ Shared03.fact836 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1382 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic86 _ _ _ Shared03.fact815 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1383 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic86 _ _ _ Shared03.fact835 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1384 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic86 _ _ _ Shared03.fact818 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1385 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic86 _ _ _ Shared03.fact824 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1386 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic84 _ _ _ Shared02.fact359 Shared03.fact831 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1387 : CompactSpace (sp11) :=
  propLogic84 _ _ _ Shared02.fact350 Shared03.fact828 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1388 : LocallyCompactSpace (sp11) :=
  propLogic84 _ _ _ Shared02.fact375 Shared03.fact834 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1389 : PrespectralSpace (sp11) :=
  propLogic84 _ _ _ Shared02.fact354 Shared03.fact829 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1390 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic84 _ _ _ Shared02.fact347 Shared03.fact826 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1391 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic83 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1392 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic83 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1393 : ¬(Finite (sp11)) :=
  propLogic83 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1394 : ¬(Countable (sp11)) :=
  propLogic83 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1395 : FirstCountableTopology (sp11) :=
  propLogic84 _ _ _ Shared02.fact369 Shared03.fact833 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1396 : ¬(SecondCountableTopology (sp11)) :=
  propLogic83 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1397 : BaireSpace (sp11) :=
  propLogic84 _ _ _ Shared02.fact343 Shared03.fact823 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1398 : T0Space (sp11) :=
  propLogic84 _ _ _ Shared02.fact393 Shared03.fact838 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact1399 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic22 _ _ fact719 («conditional_rule.closed-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1400 : Nonempty (sp37) := by
  have h2897 : Nonempty (sp65) := condition424
  let : Nonempty (sp65) := h2897
  have h2896 : Nonempty (sp37) := inferInstance
  exact h2896
private theorem fact1401 : ¬(T1Space (sp12)) :=
  have _h2898 : Nonempty (sp37) := condition1400
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1402 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2901 : Nonempty (sp37) := condition1400
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1403 : ¬(T2Space (sp12)) :=
  have _h2904 : Nonempty (sp37) := condition1400
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1404 : TopologyByExample.DSpace (sp12) :=
  propLogic24 _ _ fact723 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1405 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic22 _ _ fact724 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1406 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic22 _ _ fact725 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1407 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic21 _ _ fact726 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1408 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic27 _ _ _ fact727 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1409 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic22 _ _ fact728 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1410 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic22 _ _ fact729 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1411 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic24 _ _ fact730 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1412 : CompactSpace (sp12) :=
  propLogic24 _ _ fact731 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1413 : LocallyCompactSpace (sp12) :=
  propLogic24 _ _ fact732 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1414 : PrespectralSpace (sp12) :=
  propLogic24 _ _ fact733 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1415 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic24 _ _ fact734 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1416 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic22 _ _ fact735 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1417 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2933 : Nonempty (sp37) := condition1400
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1418 : ¬(Finite (sp12)) :=
  propLogic22 _ _ fact737 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1419 : ¬(Countable (sp12)) :=
  propLogic22 _ _ fact738 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1420 : FirstCountableTopology (sp12) :=
  propLogic24 _ _ fact739 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1421 : ¬(SecondCountableTopology (sp12)) :=
  propLogic22 _ _ fact740 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1422 : BaireSpace (sp12) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1423 : T0Space (sp12) :=
  propLogic24 _ _ fact742 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1424 : TopologyByExample.TDSpace (sp40) :=
  propLogic24 _ _ fact743 («conditional_rule.closed-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1425 : Nonempty (sp58) := by
  have h2951 : Nonempty (sp65) := condition424
  let : Nonempty (sp65) := h2951
  have h2950 : Nonempty (sp58) := inferInstance
  exact h2950
private theorem fact1426 : ¬(T1Space (sp40)) :=
  have _h2952 : Nonempty (sp58) := condition1425
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1427 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h2955 : Nonempty (sp58) := condition1425
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1428 : ¬(T2Space (sp40)) :=
  have _h2958 : Nonempty (sp58) := condition1425
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1429 : TopologyByExample.DSpace (sp40) :=
  propLogic24 _ _ fact747 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1430 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic22 _ _ fact748 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1431 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic22 _ _ fact749 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1432 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic21 _ _ fact750 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1433 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic27 _ _ _ fact751 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1434 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic22 _ _ fact752 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1435 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic22 _ _ fact753 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1436 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic24 _ _ fact754 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1437 : CompactSpace (sp40) :=
  propLogic24 _ _ fact755 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1438 : LocallyCompactSpace (sp40) :=
  propLogic24 _ _ fact756 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1439 : PrespectralSpace (sp40) :=
  propLogic24 _ _ fact757 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1440 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic24 _ _ fact758 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1441 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic22 _ _ fact759 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1442 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h2987 : Nonempty (sp58) := condition1425
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1443 : ¬(Finite (sp40)) :=
  propLogic22 _ _ fact761 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1444 : ¬(Countable (sp40)) :=
  propLogic22 _ _ fact762 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1445 : FirstCountableTopology (sp40) :=
  propLogic24 _ _ fact763 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1446 : ¬(SecondCountableTopology (sp40)) :=
  propLogic22 _ _ fact764 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1447 : BaireSpace (sp40) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1448 : T0Space (sp40) :=
  propLogic24 _ _ fact766 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1449 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic20 _ _ _ Shared02.fact1262 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1450 : ¬(T1Space (sp17)) :=
  propLogic26 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1451 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic26 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1452 : ¬(T2Space (sp17)) :=
  propLogic26 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1453 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic20 _ _ _ Shared03.fact1400 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1454 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic20 _ _ _ Shared03.fact1412 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1455 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic20 _ _ _ Shared03.fact1408 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1456 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic20 _ _ _ Shared02.fact1240 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1457 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic23 _ _ _ Shared02.fact379 Shared03.fact1405 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1458 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic20 _ _ _ Shared02.fact1243 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1459 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic20 _ _ _ Shared02.fact1245 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1460 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic23 _ _ _ Shared02.fact359 Shared02.fact1253 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1461 : CompactSpace (sp17) :=
  propLogic23 _ _ _ Shared02.fact350 Shared02.fact1248 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1462 : LocallyCompactSpace (sp17) :=
  propLogic23 _ _ _ Shared02.fact375 Shared02.fact1258 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1463 : PrespectralSpace (sp17) :=
  propLogic23 _ _ _ Shared02.fact354 Shared02.fact1250 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1464 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic23 _ _ _ Shared02.fact347 Shared03.fact1398 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1465 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic26 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1466 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic26 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1467 : ¬(Finite (sp17)) :=
  propLogic26 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1468 : ¬(Countable (sp17)) :=
  propLogic26 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1469 : FirstCountableTopology (sp17) :=
  propLogic23 _ _ _ Shared02.fact369 Shared03.fact1402 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1470 : ¬(SecondCountableTopology (sp17)) :=
  propLogic26 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1471 : BaireSpace (sp17) :=
  propLogic23 _ _ _ Shared02.fact343 Shared03.fact1395 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1472 : T0Space (sp17) :=
  propLogic23 _ _ _ Shared02.fact393 Shared03.fact1410 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1473 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic29 _ _ _ Shared03.fact812 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1474 : ¬(T1Space (sp45)) :=
  propLogic19 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1475 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic19 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1476 : ¬(T2Space (sp45)) :=
  propLogic19 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1477 : TopologyByExample.DSpace (sp45) :=
  propLogic89 _ _ _ Shared02.fact362 Shared02.fact1313 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1478 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic89 _ _ _ Shared02.fact400 Shared03.fact822 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1479 : TopologyByExample.SoberSpace (sp45) :=
  propLogic89 _ _ _ Shared02.fact387 Shared03.fact821 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1480 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic29 _ _ _ Shared03.fact813 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1481 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic89 _ _ _ Shared02.fact379 Shared03.fact664 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1482 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic29 _ _ _ Shared03.fact817 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1483 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic29 _ _ _ Shared03.fact816 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1484 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic89 _ _ _ Shared02.fact359 Shared03.fact830 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1485 : CompactSpace (sp45) :=
  propLogic89 _ _ _ Shared02.fact350 Shared03.fact827 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1486 : LocallyCompactSpace (sp45) :=
  propLogic89 _ _ _ Shared02.fact375 Shared03.fact820 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1487 : PrespectralSpace (sp45) :=
  propLogic89 _ _ _ Shared02.fact354 Shared03.fact819 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1488 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic89 _ _ _ Shared02.fact347 Shared03.fact688 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1489 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic19 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1490 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic19 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1491 : ¬(Finite (sp45)) :=
  propLogic19 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1492 : ¬(Countable (sp45)) :=
  propLogic19 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1493 : FirstCountableTopology (sp45) :=
  propLogic89 _ _ _ Shared02.fact369 Shared03.fact655 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1494 : ¬(SecondCountableTopology (sp45)) :=
  propLogic19 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1495 : BaireSpace (sp45) :=
  propLogic89 _ _ _ Shared02.fact343 Shared03.fact1155 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1496 : T0Space (sp45) :=
  propLogic89 _ _ _ Shared02.fact393 Shared03.fact680 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1497 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic86 _ _ _ Shared03.fact798 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1498 : ¬(T1Space (sp14)) :=
  propLogic83 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1499 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic83 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1500 : ¬(T2Space (sp14)) :=
  propLogic83 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1501 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic86 _ _ _ Shared03.fact782 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1502 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic86 _ _ _ Shared03.fact804 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1503 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic86 _ _ _ Shared03.fact797 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1504 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic86 _ _ _ Shared03.fact756 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1505 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic86 _ _ _ Shared03.fact793 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1506 : TopologyByExample.BSpace (sp14) :=
  propLogic84 _ _ _ Shared02.fact336 Shared03.fact759 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1507 : TopologyByExample.CSpace (sp14) :=
  propLogic84 _ _ _ Shared02.fact346 Shared03.fact765 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1508 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic84 _ _ _ Shared02.fact359 Shared03.fact777 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1509 : CompactSpace (sp14) :=
  propLogic84 _ _ _ Shared02.fact350 Shared03.fact771 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1510 : LocallyCompactSpace (sp14) :=
  propLogic84 _ _ _ Shared02.fact375 Shared03.fact792 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1511 : PrespectralSpace (sp14) :=
  propLogic84 _ _ _ Shared02.fact354 Shared03.fact774 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1512 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic84 _ _ _ Shared02.fact347 Shared03.fact768 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1513 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic83 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1514 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic83 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1515 : ¬(Finite (sp14)) :=
  propLogic83 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1516 : ¬(Countable (sp14)) :=
  propLogic83 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1517 : FirstCountableTopology (sp14) :=
  propLogic84 _ _ _ Shared02.fact369 Shared03.fact787 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1518 : ¬(SecondCountableTopology (sp14)) :=
  propLogic83 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1519 : BaireSpace (sp14) :=
  propLogic84 _ _ _ Shared02.fact343 Shared03.fact763 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1520 : T0Space (sp14) :=
  propLogic84 _ _ _ Shared02.fact393 Shared03.fact799 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1521 : TopologyByExample.TDSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact392 Shared02.fact260 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1522 : ¬(T1Space (sp42)) :=
  propLogic20 _ _ _ Shared03.fact800 («conditional_rule.sum-t1» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1523 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic20 _ _ _ Shared03.fact790 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1524 : ¬(T2Space (sp42)) :=
  propLogic20 _ _ _ Shared03.fact802 («conditional_rule.sum-t2» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1525 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic20 _ _ _ Shared03.fact781 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1526 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic20 _ _ _ Shared03.fact789 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1527 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic20 _ _ _ Shared03.fact796 («conditional_rule.sum-sober» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1528 : AlexandrovDiscrete (sp42) :=
  propLogic23 _ _ _ fact594 Shared03.fact757 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1529 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic20 _ _ _ Shared03.fact783 («conditional_rule.sum-scott» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1530 : TopologyByExample.BSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact336 Shared03.fact758 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1531 : TopologyByExample.CSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact346 Shared03.fact764 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1532 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact359 Shared03.fact776 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1533 : CompactSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact350 Shared03.fact769 («conditional_rule.sum-compact» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1534 : LocallyCompactSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact375 Shared03.fact775 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1535 : PrespectralSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact354 Shared03.fact772 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1536 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact347 Shared02.fact239 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1537 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic26 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1538 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic20 _ _ _ Shared03.fact810 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1539 : ¬(Finite (sp42)) :=
  propLogic20 _ _ _ Shared03.fact784 («conditional_rule.sum-finite» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1540 : ¬(Countable (sp42)) :=
  propLogic20 _ _ _ Shared03.fact779 («conditional_rule.sum-countable» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1541 : FirstCountableTopology (sp42) :=
  propLogic23 _ _ _ Shared02.fact369 Shared03.fact786 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1542 : ¬(SecondCountableTopology (sp42)) :=
  propLogic20 _ _ _ Shared03.fact794 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1543 : BaireSpace (sp42) :=
  propLogic23 _ _ _ Shared02.fact343 Shared03.fact760 («conditional_rule.sum-baire» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1544 : T0Space (sp42) :=
  propLogic23 _ _ _ Shared02.fact393 Shared03.fact788 («conditional_rule.sum-t0» (X := (sp65)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1545 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact90 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1546 : ¬(T1Space (sp50)) :=
  propLogic26 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1547 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic26 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1548 : ¬(T2Space (sp50)) :=
  propLogic26 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1549 : TopologyByExample.DSpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact362 Shared03.fact604 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1550 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact400 Shared03.fact762 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1551 : TopologyByExample.SoberSpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact387 Shared03.fact761 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1552 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic20 _ _ _ Shared03.fact91 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1553 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact379 Shared01.fact403 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1554 : TopologyByExample.BSpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact336 Shared03.fact121 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1555 : TopologyByExample.CSpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact346 Shared03.fact122 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1556 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact359 Shared03.fact124 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1557 : CompactSpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact350 Shared03.fact770 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1558 : LocallyCompactSpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact375 Shared03.fact123 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1559 : PrespectralSpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact354 Shared03.fact773 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1560 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact347 Shared02.fact148 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1561 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic26 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1562 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic26 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1563 : ¬(Finite (sp50)) :=
  propLogic26 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1564 : ¬(Countable (sp50)) :=
  propLogic26 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1565 : FirstCountableTopology (sp50) :=
  propLogic23 _ _ _ Shared02.fact369 Shared03.fact613 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1566 : ¬(SecondCountableTopology (sp50)) :=
  propLogic26 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1567 : BaireSpace (sp50) :=
  propLogic23 _ _ _ Shared02.fact343 Shared01.fact392 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1568 : T0Space (sp50) :=
  propLogic23 _ _ _ Shared02.fact393 Shared03.fact89 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1569 : TopologyByExample.TDSpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact392 Shared02.fact464 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1570 : ¬(T1Space (sp47)) :=
  propLogic26 _ _ _ Shared02.fact394 («conditional_rule.sum-t1» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1571 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic26 _ _ _ Shared02.fact374 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1572 : ¬(T2Space (sp47)) :=
  propLogic26 _ _ _ Shared02.fact396 («conditional_rule.sum-t2» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1573 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic20 _ _ _ Shared03.fact1292 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1574 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic20 _ _ _ Shared03.fact1304 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1575 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic20 _ _ _ Shared03.fact1305 («conditional_rule.sum-sober» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1576 : AlexandrovDiscrete (sp47) :=
  propLogic23 _ _ _ fact594 Shared03.fact1294 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1577 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact379 Shared03.fact1404 («conditional_rule.sum-scott» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1578 : TopologyByExample.BSpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact336 Shared02.fact445 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1579 : TopologyByExample.CSpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact346 Shared02.fact447 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1580 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact359 Shared02.fact453 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1581 : CompactSpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact350 Shared02.fact450 («conditional_rule.sum-compact» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1582 : LocallyCompactSpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact375 Shared02.fact452 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1583 : PrespectralSpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact354 Shared02.fact451 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1584 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact347 Shared03.fact1397 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1585 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic26 _ _ _ Shared02.fact363 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1586 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic26 _ _ _ Shared02.fact407 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1587 : ¬(Finite (sp47)) :=
  propLogic26 _ _ _ Shared02.fact364 («conditional_rule.sum-finite» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1588 : ¬(Countable (sp47)) :=
  propLogic26 _ _ _ Shared02.fact361 («conditional_rule.sum-countable» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1589 : FirstCountableTopology (sp47) :=
  propLogic23 _ _ _ Shared02.fact369 Shared03.fact1295 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1590 : ¬(SecondCountableTopology (sp47)) :=
  propLogic26 _ _ _ Shared02.fact381 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1591 : BaireSpace (sp47) :=
  propLogic23 _ _ _ Shared02.fact343 Shared03.fact1287 («conditional_rule.sum-baire» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1592 : T0Space (sp47) :=
  propLogic23 _ _ _ Shared02.fact393 Shared03.fact1303 («conditional_rule.sum-t0» (X := (sp65)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1593 : TopologyByExample.DSpace Bool :=
  propLogic1 _ _ Shared01.fact8 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Bool)))
private theorem fact1594 : TopologyByExample.CoherentSpace Bool :=
  propLogic1 _ _ Shared02.fact352 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Bool)))
private theorem fact1595 : Countable Bool :=
  propLogic1 _ _ Shared02.fact333 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Bool)))
private theorem fact1596 : T1Space (sp59) :=
  propLogic16 _ _ Shared01.fact334 («conditional_rule.alexandroff-duplicate-t1» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1597 : TopologyByExample.TDSpace (sp59) :=
  propLogic1 _ _ fact1596 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp59)))
private theorem fact1598 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic12 _ _ Shared01.fact325 («conditional_rule.alexandroff-duplicate-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1599 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic13 _ _ fact1598 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp59)))
private theorem fact1600 : ¬(T2Space (sp59)) :=
  propLogic14 _ _ Shared01.fact336 («conditional_rule.alexandroff-duplicate-t2» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1601 : TopologyByExample.DSpace (sp59) :=
  propLogic1 _ _ fact1596 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp59)))
private theorem fact1602 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic16 _ _ Shared01.fact330 («conditional_rule.alexandroff-duplicate-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1603 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic14 _ _ Shared01.fact328 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1604 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic43 _ _ _ fact1602 fact1603 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (sp59)))
private theorem fact1605 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic43 _ _ _ fact1602 fact1603 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp59)))
private theorem fact1606 : ¬(FirstCountableTopology (sp59)) :=
  propLogic119 _ _ _ Shared01.fact332 («conditional_rule.alexandroff-duplicate-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1607 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic2 _ _ fact1606 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp59)))
private theorem fact1608 : Countable (sp59) :=
  propLogic16 _ _ Shared01.fact331 («conditional_rule.alexandroff-duplicate-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1609 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic120 _ _ _ _ fact1608 fact1602 fact1603 (fun _ _ _ ↦ «conditional_rule.countable-core-compact-scott-implies-locally-compact» (X := (sp59)))
private theorem fact1610 : ¬(PrespectralSpace (sp59)) :=
  propLogic14 _ _ Shared01.fact329 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1611 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic2 _ _ fact1610 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp59)))
private theorem fact1612 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic2 _ _ fact1603 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp59)))
private theorem fact1613 : ¬(CompactSpace (sp59)) :=
  propLogic14 _ _ Shared01.fact327 («conditional_rule.alexandroff-duplicate-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1614 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic13 _ _ fact1613 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (sp59)))
private theorem fact1615 : T0Space (sp59) :=
  propLogic16 _ _ Shared01.fact335 («conditional_rule.alexandroff-duplicate-t0» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1616 : ¬(TotallySeparatedSpace (sp59)) :=
  propLogic13 _ _ fact1600 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp59)))
private theorem fact1617 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic43 _ _ _ fact1615 fact1616 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (sp59)))
private theorem fact1618 : ¬(Finite (sp59)) :=
  propLogic13 _ _ fact1613 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (sp59)))
private theorem fact1619 : ¬(SecondCountableTopology (sp59)) :=
  propLogic13 _ _ fact1606 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp59)))
private theorem fact1620 : BaireSpace (sp59) :=
  propLogic15 _ («conditional_rule.alexandroff-duplicate-baire» (X := (TopologyByExample.CountableCoreExample.Point)))
private theorem fact1621 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic19 _ _ _ Shared01.fact982 («conditional_rule.sum-t-d» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1622 : ¬(T1Space (sp0)) :=
  propLogic19 _ _ _ Shared01.fact990 («conditional_rule.sum-t1» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1623 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic29 _ _ _ fact1599 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1624 : ¬(T2Space (sp0)) :=
  propLogic29 _ _ _ fact1600 («conditional_rule.sum-t2» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1625 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic19 _ _ _ Shared01.fact979 («conditional_rule.sum-d-space» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1626 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic29 _ _ _ fact1604 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1627 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic29 _ _ _ fact1605 («conditional_rule.sum-sober» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1628 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic29 _ _ _ fact1607 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1629 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic29 _ _ _ fact1609 («conditional_rule.sum-scott» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1630 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic29 _ _ _ fact1611 («conditional_rule.sum-b-space» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1631 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic29 _ _ _ fact1612 («conditional_rule.sum-c-space» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1632 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic89 _ _ _ Shared01.fact970 fact1602 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1633 : ¬(CompactSpace (sp0)) :=
  propLogic29 _ _ _ fact1613 («conditional_rule.sum-compact» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1634 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic29 _ _ _ fact1603 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1635 : ¬(PrespectralSpace (sp0)) :=
  propLogic29 _ _ _ fact1610 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1636 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic29 _ _ _ fact1598 («conditional_rule.sum-coherent» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1637 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic29 _ _ _ fact1614 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1638 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic29 _ _ _ fact1617 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1639 : ¬(Finite (sp0)) :=
  propLogic29 _ _ _ fact1618 («conditional_rule.sum-finite» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1640 : Countable (sp0) :=
  propLogic89 _ _ _ Shared01.fact975 fact1608 («conditional_rule.sum-countable» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1641 : ¬(FirstCountableTopology (sp0)) :=
  propLogic29 _ _ _ fact1606 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1642 : ¬(SecondCountableTopology (sp0)) :=
  propLogic29 _ _ _ fact1619 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1643 : BaireSpace (sp0) :=
  propLogic89 _ _ _ Shared01.fact962 fact1620 («conditional_rule.sum-baire» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1644 : T0Space (sp0) :=
  propLogic89 _ _ _ Shared01.fact987 fact1615 («conditional_rule.sum-t0» (X := ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) (Y := (sp59)))
private theorem fact1645 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact284 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1646 : ¬(T1Space (sp1)) :=
  propLogic26 _ _ _ Shared01.fact289 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1647 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact264 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1648 : ¬(T2Space (sp1)) :=
  propLogic26 _ _ _ Shared01.fact290 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1649 : TopologyByExample.DSpace (sp1) :=
  propLogic23 _ _ _ Shared01.fact254 fact1601 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1650 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact293 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1651 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact281 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1652 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic26 _ _ _ Shared01.fact208 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1653 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact272 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1654 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact213 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1655 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact217 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1656 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic23 _ _ _ Shared01.fact237 fact1602 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1657 : ¬(CompactSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact223 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1658 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic20 _ _ _ fact1603 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1659 : ¬(PrespectralSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact227 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1660 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact220 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1661 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact268 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1662 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic26 _ _ _ Shared01.fact294 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1663 : ¬(Finite (sp1)) :=
  propLogic26 _ _ _ Shared01.fact258 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1664 : ¬(Countable (sp1)) :=
  propLogic26 _ _ _ Shared01.fact244 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1665 : ¬(FirstCountableTopology (sp1)) :=
  propLogic26 _ _ _ Shared01.fact261 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1666 : ¬(SecondCountableTopology (sp1)) :=
  propLogic26 _ _ _ Shared01.fact276 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1667 : BaireSpace (sp1) :=
  propLogic23 _ _ _ Shared01.fact214 fact1620 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1668 : T0Space (sp1) :=
  propLogic23 _ _ _ Shared01.fact288 fact1615 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) (Y := (sp59)))
private theorem fact1669 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic29 _ _ _ Shared03.fact90 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1670 : ¬(T1Space (sp39)) :=
  propLogic29 _ _ _ Shared03.fact1015 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1671 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic19 _ _ _ fact1599 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1672 : ¬(T2Space (sp39)) :=
  propLogic19 _ _ _ fact1600 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1673 : TopologyByExample.DSpace (sp39) :=
  propLogic89 _ _ _ fact1601 Shared03.fact604 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1674 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic19 _ _ _ fact1604 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1675 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic19 _ _ _ fact1605 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1676 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic19 _ _ _ fact1607 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1677 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic19 _ _ _ fact1609 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1678 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic19 _ _ _ fact1611 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1679 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic19 _ _ _ fact1612 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1680 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic89 _ _ _ fact1602 Shared03.fact124 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1681 : ¬(CompactSpace (sp39)) :=
  propLogic19 _ _ _ fact1613 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1682 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic19 _ _ _ fact1603 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1683 : ¬(PrespectralSpace (sp39)) :=
  propLogic19 _ _ _ fact1610 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1684 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic19 _ _ _ fact1598 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1685 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic19 _ _ _ fact1614 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1686 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic19 _ _ _ fact1617 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1687 : ¬(Finite (sp39)) :=
  propLogic19 _ _ _ fact1618 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1688 : Countable (sp39) :=
  propLogic89 _ _ _ fact1608 Shared03.fact142 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1689 : ¬(FirstCountableTopology (sp39)) :=
  propLogic19 _ _ _ fact1606 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1690 : ¬(SecondCountableTopology (sp39)) :=
  propLogic19 _ _ _ fact1619 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1691 : BaireSpace (sp39) :=
  propLogic89 _ _ _ fact1620 Shared01.fact392 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1692 : T0Space (sp39) :=
  propLogic89 _ _ _ fact1615 Shared03.fact89 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1693 : TopologyByExample.TDSpace (sp2) :=
  propLogic23 _ _ _ Shared01.fact190 fact1597 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1694 : ¬(T1Space (sp2)) :=
  propLogic26 _ _ _ Shared01.fact197 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1695 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic26 _ _ _ Shared01.fact167 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1696 : ¬(T2Space (sp2)) :=
  propLogic26 _ _ _ Shared01.fact198 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1697 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic26 _ _ _ Shared01.fact152 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1698 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic26 _ _ _ Shared01.fact201 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1699 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic26 _ _ _ Shared01.fact184 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1700 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic26 _ _ _ Shared01.fact93 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1701 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic26 _ _ _ Shared01.fact174 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1702 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic26 _ _ _ Shared01.fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1703 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic26 _ _ _ Shared01.fact114 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1704 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic23 _ _ _ Shared01.fact142 fact1602 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1705 : ¬(CompactSpace (sp2)) :=
  propLogic26 _ _ _ Shared01.fact126 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1706 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic20 _ _ _ fact1603 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1707 : ¬(PrespectralSpace (sp2)) :=
  propLogic26 _ _ _ Shared01.fact128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1708 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic26 _ _ _ Shared01.fact120 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1709 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic26 _ _ _ Shared01.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1710 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic26 _ _ _ Shared01.fact202 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1711 : ¬(Finite (sp2)) :=
  propLogic26 _ _ _ Shared01.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1712 : ¬(Countable (sp2)) :=
  propLogic26 _ _ _ Shared01.fact148 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1713 : ¬(FirstCountableTopology (sp2)) :=
  propLogic26 _ _ _ Shared01.fact164 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1714 : ¬(SecondCountableTopology (sp2)) :=
  propLogic26 _ _ _ Shared01.fact178 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1715 : BaireSpace (sp2) :=
  propLogic23 _ _ _ Shared01.fact108 fact1620 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
private theorem fact1716 : T0Space (sp2) :=
  propLogic23 _ _ _ Shared01.fact196 fact1615 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) (Y := (sp59)))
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
-- 00001100000000010001000: sum(nat-top-scott, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557104 : Nat).testBit i.val) :=
  Core.mk_realises 557104 (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557104 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact261, realises171⟩
-- 11101100000000010001000: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨Shared03.fact572, Shared03.fact510, Shared03.fact532, Shared00.fact388, Shared03.fact547, Shared03.fact543, Shared03.fact569, Shared03.fact513, Shared03.fact573, Shared03.fact517, Shared03.fact516, Shared03.fact544, Shared03.fact524, Shared03.fact515, Shared03.fact536, Shared03.fact533, Shared03.fact566, Shared00.fact390, Shared03.fact549, Shared03.fact520, Shared03.fact553, Shared03.fact575, Shared03.fact528⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (557111 : Nat).testBit i.val) :=
  Core.mk_realises 557111 (dec_true Shared03.fact572) (dec_true Shared03.fact510) (dec_true Shared03.fact532) (dec_false Shared00.fact388) (dec_true Shared03.fact547) (dec_true Shared03.fact543) (dec_false Shared03.fact569) (dec_false Shared03.fact513) (dec_false Shared03.fact573) (dec_false Shared03.fact517) (dec_false Shared03.fact516) (dec_false Shared03.fact544) (dec_false Shared03.fact524) (dec_false Shared03.fact515) (dec_false Shared03.fact536) (dec_true Shared03.fact533) (dec_false Shared03.fact566) (dec_false Shared00.fact390) (dec_false Shared03.fact549) (dec_true Shared03.fact520) (dec_false Shared03.fact553) (dec_false Shared03.fact575) (dec_false Shared03.fact528)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, Shared03.fact568, realises174⟩
-- 00001100000010010001000: open-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact262, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (561200 : Nat).testBit i.val) :=
  Core.mk_realises 561200 (dec_false fact262) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact287, realises187⟩
-- 10001100000010010001000: open-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared03.fact578, Shared03.fact557, Shared03.fact559, Shared03.fact580, Shared03.fact548, Shared03.fact581, Shared03.fact577, Shared03.fact514, Shared03.fact574, Shared03.fact518, Shared03.fact530, Shared03.fact545, Shared03.fact535, Shared03.fact560, Shared03.fact537, Shared03.fact534, Shared03.fact567, Shared03.fact582, Shared03.fact550, Shared03.fact546, Shared03.fact554, Shared03.fact576, Shared03.fact529⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (561201 : Nat).testBit i.val) :=
  Core.mk_realises 561201 (dec_true Shared03.fact578) (dec_false Shared03.fact557) (dec_false Shared03.fact559) (dec_false Shared03.fact580) (dec_true Shared03.fact548) (dec_true Shared03.fact581) (dec_false Shared03.fact577) (dec_false Shared03.fact514) (dec_false Shared03.fact574) (dec_false Shared03.fact518) (dec_false Shared03.fact530) (dec_false Shared03.fact545) (dec_true Shared03.fact535) (dec_false Shared03.fact560) (dec_false Shared03.fact537) (dec_true Shared03.fact534) (dec_false Shared03.fact567) (dec_false Shared03.fact582) (dec_false Shared03.fact550) (dec_true Shared03.fact546) (dec_false Shared03.fact554) (dec_false Shared03.fact576) (dec_false Shared03.fact529)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared03.fact579, realises188⟩
-- 00000000100101000000100: sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness232 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact288, fact289, fact290, fact291, Shared02.fact549, Shared02.fact593, Shared02.fact584, fact292, Shared02.fact575, fact293, fact295, fact297, fact298, fact300, fact301, Shared02.fact546, fact302, fact303, fact304, fact305, Shared02.fact558, Shared02.fact582, fact306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises232 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  Core.mk_realises 1059072 (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false Shared02.fact549) (dec_false Shared02.fact593) (dec_false Shared02.fact584) (dec_false fact292) (dec_true Shared02.fact575) (dec_false fact293) (dec_false fact295) (dec_true fact297) (dec_false fact298) (dec_true fact300) (dec_false fact301) (dec_false Shared02.fact546) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_true Shared02.fact558) (dec_false Shared02.fact582) (dec_false fact306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow232 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, Shared02.fact591, realises232⟩
-- 10000000000111000000100: sum(either-or, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness236 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises236 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  Core.mk_realises 1062913 (dec_true fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_true fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow236 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062913 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact330, realises236⟩
-- 00000000100111000000100: open-extension(sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness240 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) := ⟨fact331, fact334, fact335, fact336, Shared02.fact550, Shared02.fact594, Shared02.fact585, fact337, Shared02.fact576, fact338, fact339, fact340, Shared02.fact548, fact341, fact342, Shared02.fact547, fact343, fact344, fact345, fact346, Shared02.fact559, Shared02.fact583, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises240 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  Core.mk_realises 1063168 (dec_false fact331) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false Shared02.fact550) (dec_false Shared02.fact594) (dec_false Shared02.fact585) (dec_false fact337) (dec_true Shared02.fact576) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_true Shared02.fact548) (dec_true fact341) (dec_false fact342) (dec_false Shared02.fact547) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_true Shared02.fact559) (dec_false Shared02.fact583) (dec_false fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow240 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, Shared02.fact592, realises240⟩
-- 00000000100101100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness248 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact357, fact358, fact360, fact361, fact362, fact364, fact365, fact367, fact368, fact370, fact371, fact372, fact374, fact375, fact376, fact377⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises248 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  Core.mk_realises 1075456 (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact357) (dec_true fact358) (dec_false fact360) (dec_false fact361) (dec_true fact362) (dec_false fact364) (dec_true fact365) (dec_true fact367) (dec_false fact368) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact374) (dec_true fact375) (dec_false fact376) (dec_false fact377)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow248 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact378, realises248⟩
-- 10000000000111100000100: sum(either-or, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness254 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises254 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  Core.mk_realises 1079297 (dec_true fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_true fact391) (dec_true fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_true fact399) (dec_false fact400) (dec_false fact401)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow254 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079297 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact402, realises254⟩
-- 00001000000111100000100: sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness255 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact403, fact404, fact405, fact406, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact416, fact418, fact420, fact422, fact427, fact429, fact430, fact431, fact433, fact435, fact437, fact438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises255 : Core.studyRow (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  Core.mk_realises 1079312 (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_true fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_true fact416) (dec_true fact418) (dec_true fact420) (dec_true fact422) (dec_false fact427) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact433) (dec_true fact435) (dec_false fact437) (dec_false fact438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow255 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079312 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact440, realises255⟩
-- 10001000000111100000100: sum(either-or, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness256 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises256 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  Core.mk_realises 1079313 (dec_true fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_true fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_true fact452) (dec_true fact453) (dec_true fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_true fact461) (dec_false fact462) (dec_false fact463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow256 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079313 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact464, realises256⟩
-- 11001000000111100000100: sum(double-arrow, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness257 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact469, fact470, fact471, fact472, fact474, fact475, fact476, fact482, fact484, fact487, fact488, fact495, fact496, fact497, fact501, fact502, fact507, fact508, fact510, fact511, fact512, fact513, fact514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises257 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  Core.mk_realises 1079315 (dec_true fact469) (dec_true fact470) (dec_false fact471) (dec_false fact472) (dec_true fact474) (dec_false fact475) (dec_false fact476) (dec_false fact482) (dec_false fact484) (dec_false fact487) (dec_false fact488) (dec_true fact495) (dec_true fact496) (dec_true fact497) (dec_true fact501) (dec_false fact502) (dec_false fact507) (dec_false fact508) (dec_false fact510) (dec_false fact511) (dec_true fact512) (dec_false fact513) (dec_false fact514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow257 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079315 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact516, realises257⟩
-- 00000000100111100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness258 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact526, fact528, fact530, fact532, fact535, fact537, fact540, fact543, fact545, fact549, fact550, fact551, fact554, fact556, fact558, fact559⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises258 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  Core.mk_realises 1079552 (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact526) (dec_true fact528) (dec_false fact530) (dec_false fact532) (dec_true fact535) (dec_true fact537) (dec_true fact540) (dec_true fact543) (dec_false fact545) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact554) (dec_true fact556) (dec_false fact558) (dec_false fact559)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow258 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact561, realises258⟩
-- 00000000111111100000100: sum(either-or, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness261 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises261 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  Core.mk_realises 1081088 (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_true fact570) (dec_true fact571) (dec_true fact572) (dec_true fact573) (dec_true fact574) (dec_true fact575) (dec_true fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_true fact582) (dec_false fact583) (dec_false fact584)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact585, realises261⟩
-- 10000001111111100000100: sum(nat-upper-alexandrov, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness262 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact596, fact597, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises262 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  Core.mk_realises 1081217 (dec_true fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_true fact596) (dec_true fact597) (dec_true fact599) (dec_true fact600) (dec_true fact601) (dec_true fact602) (dec_true fact603) (dec_true fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact610) (dec_false fact611) (dec_false fact612)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact613, realises262⟩
-- 00000000100101010000100: sum(either-or, sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness284 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact614, fact615, fact616, fact617, Shared02.fact512, Shared02.fact539, Shared02.fact532, fact618, Shared02.fact524, fact619, fact620, fact621, fact622, fact623, fact624, Shared02.fact507, fact625, fact626, fact627, fact628, Shared02.fact519, Shared02.fact526, fact629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises284 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  Core.mk_realises 1091840 (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false Shared02.fact512) (dec_false Shared02.fact539) (dec_false Shared02.fact532) (dec_false fact618) (dec_true Shared02.fact524) (dec_false fact619) (dec_false fact620) (dec_true fact621) (dec_false fact622) (dec_true fact623) (dec_false fact624) (dec_true Shared02.fact507) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_true Shared02.fact519) (dec_false Shared02.fact526) (dec_false fact629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow284 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, Shared02.fact536, realises284⟩
-- 00000000101101010000100: sum(either-or, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness286 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises286 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  Core.mk_realises 1092864 (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_true fact638) (dec_false fact639) (dec_true fact640) (dec_true fact641) (dec_false fact642) (dec_true fact643) (dec_false fact644) (dec_true fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_true fact650) (dec_false fact651) (dec_false fact652)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow286 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact653, realises286⟩
-- 00000000100111010000100: open-extension(sum(either-or, sum(real-scott, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness292 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact654, fact656, fact657, fact658, Shared02.fact513, Shared02.fact540, Shared02.fact533, fact659, Shared02.fact525, fact660, fact661, fact662, Shared02.fact509, fact663, fact664, Shared02.fact508, fact665, fact666, fact667, fact668, Shared02.fact520, Shared02.fact527, fact669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises292 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  Core.mk_realises 1095936 (dec_false fact654) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false Shared02.fact513) (dec_false Shared02.fact540) (dec_false Shared02.fact533) (dec_false fact659) (dec_true Shared02.fact525) (dec_false fact660) (dec_false fact661) (dec_true fact662) (dec_true Shared02.fact509) (dec_true fact663) (dec_false fact664) (dec_true Shared02.fact508) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_true Shared02.fact520) (dec_false Shared02.fact527) (dec_false fact669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow292 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, Shared02.fact537, realises292⟩
-- 00000000101111010000100: open-extension(sum(either-or, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness294 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact670, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises294 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  Core.mk_realises 1096960 (dec_false fact670) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_true fact679) (dec_false fact680) (dec_true fact681) (dec_true fact682) (dec_true fact683) (dec_true fact684) (dec_false fact685) (dec_true fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_true fact691) (dec_false fact692) (dec_false fact693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow294 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact694, realises294⟩
-- 00000000100101110000100: sum(discrete-reals, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness300 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises300 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  Core.mk_realises 1108224 (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_true fact703) (dec_false fact704) (dec_false fact705) (dec_true fact706) (dec_false fact707) (dec_true fact708) (dec_true fact709) (dec_true fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_true fact715) (dec_false fact716) (dec_false fact717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow300 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact718, realises300⟩
-- 00001000000111110000100: sum(either-or, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness307 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises307 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  Core.mk_realises 1112080 (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_true fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_true fact730) (dec_true fact731) (dec_true fact732) (dec_true fact733) (dec_true fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_true fact739) (dec_false fact740) (dec_false fact741)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow307 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact742, realises307⟩
-- 10001000000111110000100: sum(either-or, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness308 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises308 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  Core.mk_realises 1112081 (dec_true fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_true fact754) (dec_true fact755) (dec_true fact756) (dec_true fact757) (dec_true fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow308 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112081 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)), inferInstance, fact766, realises308⟩
-- 11001000000111110000100: sum(double-arrow, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness309 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)))) := ⟨fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises309 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  Core.mk_realises 1112083 (dec_true fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_true fact778) (dec_true fact779) (dec_true fact780) (dec_true fact781) (dec_true fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_true fact789) (dec_false fact790) (dec_false fact791)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow309 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112083 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (CofiniteTopology ℕ)), inferInstance, fact792, realises309⟩
-- 00000000100111110000100: sum(either-or, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness310 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises310 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  Core.mk_realises 1112320 (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_true fact804) (dec_true fact805) (dec_true fact806) (dec_true fact807) (dec_true fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_true fact813) (dec_false fact814) (dec_false fact815)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow310 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact816, realises310⟩
-- 10000001011111110000100: sum(either-or, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness312 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises312 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  Core.mk_realises 1113729 (dec_true fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_true fact824) (dec_false fact825) (dec_true fact826) (dec_true fact827) (dec_true fact828) (dec_true fact829) (dec_true fact830) (dec_true fact831) (dec_true fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_true fact837) (dec_false fact838) (dec_false fact839)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow312 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113729 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact840, realises312⟩
-- 00000000111111110000100: sum(either-or, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness313 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises313 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  Core.mk_realises 1113856 (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_true fact850) (dec_true fact851) (dec_true fact852) (dec_true fact853) (dec_true fact854) (dec_true fact855) (dec_true fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact861) (dec_false fact862) (dec_false fact863)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow313 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113856 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact864, realises313⟩
-- 10000001111111110000100: sum(either-or, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness314 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises314 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  Core.mk_realises 1113985 (dec_true fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_true fact872) (dec_true fact873) (dec_true fact874) (dec_true fact875) (dec_true fact876) (dec_true fact877) (dec_true fact878) (dec_true fact879) (dec_true fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_true fact885) (dec_false fact886) (dec_false fact887)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow314 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact888, realises314⟩
-- 10001110000000000000110: product(erdos-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness329 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact889, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises329 : Core.studyRow ((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  Core.mk_realises 3145841 (dec_true fact889) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_true fact894) (dec_true fact895) (dec_true fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_true fact910) (dec_true fact911) (dec_false fact912)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow329 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145841 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact913, realises329⟩
-- 11111110000000010000110: erdos-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness378 : (TopologyByExample.TDSpace TopologyByExample.ErdosSpace) ∧ (T1Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.ErdosSpace) ∧ (T2Space TopologyByExample.ErdosSpace) ∧ (TopologyByExample.DSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.ErdosSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(CompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.ErdosSpace)) ∧ (¬(PrespectralSpace TopologyByExample.ErdosSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace)) ∧ (¬(Finite TopologyByExample.ErdosSpace)) ∧ (¬(Countable TopologyByExample.ErdosSpace)) ∧ (FirstCountableTopology TopologyByExample.ErdosSpace) ∧ (SecondCountableTopology TopologyByExample.ErdosSpace) ∧ (¬(BaireSpace TopologyByExample.ErdosSpace)) := ⟨Shared03.fact241, Shared03.fact216, Shared03.fact220, Shared03.fact215, Shared03.fact237, Shared03.fact244, Shared03.fact234, Shared03.fact219, Shared03.fact242, Shared03.fact222, Shared03.fact231, Shared03.fact235, Shared03.fact233, Shared03.fact230, Shared03.fact221, Shared03.fact232, Shared03.fact240, Shared03.fact217, Shared03.fact238, Shared03.fact236, Shared03.fact239, Shared03.fact226, Shared03.fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises378 : Core.studyRow (TopologyByExample.ErdosSpace) = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  Core.mk_realises 3178623 (dec_true Shared03.fact241) (dec_true Shared03.fact216) (dec_true Shared03.fact220) (dec_true Shared03.fact215) (dec_true Shared03.fact237) (dec_true Shared03.fact244) (dec_true Shared03.fact234) (dec_false Shared03.fact219) (dec_false Shared03.fact242) (dec_false Shared03.fact222) (dec_false Shared03.fact231) (dec_false Shared03.fact235) (dec_false Shared03.fact233) (dec_false Shared03.fact230) (dec_false Shared03.fact221) (dec_true Shared03.fact232) (dec_false Shared03.fact240) (dec_false Shared03.fact217) (dec_false Shared03.fact238) (dec_false Shared03.fact236) (dec_true Shared03.fact239) (dec_true Shared03.fact226) (dec_false Shared03.fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow378 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178623 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ErdosSpace), inferInstance, Shared03.fact243, realises378⟩
-- 10001110000010010000110: open-extension(erdos-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness385 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)))) := ⟨fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises385 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)) = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  Core.mk_realises 3182705 (dec_true fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_true fact918) (dec_true fact919) (dec_true fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_true fact926) (dec_false fact927) (dec_false fact928) (dec_true fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_true fact934) (dec_true fact935) (dec_false fact936)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow385 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ErdosSpace)), inferInstance, fact937, realises385⟩
-- 10000000000111100000001: sum(fort-two-to-c, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness566 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact961⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises566 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  Core.mk_realises 4225025 (dec_true fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_true fact950) (dec_true fact951) (dec_true fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_true fact961)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow566 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225025 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact962, realises566⟩
-- 11001110000111100000001: product(fort-two-to-c, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness572 : (TopologyByExample.TDSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact963, fact964, fact966, fact967, fact969, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises572 : Core.studyRow ((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  Core.mk_realises 4225139 (dec_true fact963) (dec_true fact964) (dec_false fact966) (dec_false fact967) (dec_true fact969) (dec_true fact972) (dec_true fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_true fact979) (dec_true fact980) (dec_true fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact989)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow572 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225139 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FortTwoToC.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact990, realises572⟩
-- 00000000000111110000001: sum(either-or, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness647 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises647 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  Core.mk_realises 4257792 (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_true fact1002) (dec_true fact1003) (dec_true fact1004) (dec_true fact1005) (dec_true fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow647 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1014, realises647⟩
-- 00001110000111110000001: sum(either-or, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness652 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises652 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  Core.mk_realises 4257904 (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_true fact1020) (dec_true fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_true fact1027) (dec_true fact1028) (dec_true fact1029) (dec_true fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow652 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1038, realises652⟩
-- 11111110000111110100001: fort-two-to-c
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness672 : (TopologyByExample.TDSpace TopologyByExample.FortTwoToC.Space) ∧ (T1Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.FortTwoToC.Space) ∧ (T2Space TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.DSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.FortTwoToC.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.FortTwoToC.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (CompactSpace TopologyByExample.FortTwoToC.Space) ∧ (LocallyCompactSpace TopologyByExample.FortTwoToC.Space) ∧ (PrespectralSpace TopologyByExample.FortTwoToC.Space) ∧ (TopologyByExample.CoherentSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.FortTwoToC.Space)) ∧ (ZeroDimensionalSpace TopologyByExample.FortTwoToC.Space) ∧ (¬(Finite TopologyByExample.FortTwoToC.Space)) ∧ (¬(Countable TopologyByExample.FortTwoToC.Space)) ∧ (¬(FirstCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (¬(SecondCountableTopology TopologyByExample.FortTwoToC.Space)) ∧ (BaireSpace TopologyByExample.FortTwoToC.Space) := ⟨fact4, fact3, fact39, fact2, fact968, fact971, fact970, fact17, fact19, fact22, fact21, fact28, fact12, fact27, fact36, fact1039, fact40, fact35, fact15, fact48, fact50, fact14, fact960⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises672 : Core.studyRow (TopologyByExample.FortTwoToC.Space) = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  Core.mk_realises 4388991 (dec_true fact4) (dec_true fact3) (dec_true fact39) (dec_true fact2) (dec_true fact968) (dec_true fact971) (dec_true fact970) (dec_false fact17) (dec_false fact19) (dec_false fact22) (dec_false fact21) (dec_true fact28) (dec_true fact12) (dec_true fact27) (dec_true fact36) (dec_true fact1039) (dec_false fact40) (dec_true fact35) (dec_false fact15) (dec_false fact48) (dec_false fact50) (dec_false fact14) (dec_true fact960)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow672 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4388991 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FortTwoToC.Space), inferInstance, fact54, realises672⟩
-- 00001100000000010001001: closed-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness707 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises707 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  Core.mk_realises 4751408 (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044) (dec_true fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_true fact1059) (dec_false fact1060) (dec_false fact1061) (dec_true fact1062)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow707 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1063, realises707⟩
-- 10001100000000010001001: closed-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness708 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact1064, fact1070, fact1072, fact1074, fact1075, fact1076, fact1073, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1089, fact1068, fact1090, fact1091, fact1087, fact1092⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises708 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  Core.mk_realises 4751409 (dec_true fact1064) (dec_false fact1070) (dec_false fact1072) (dec_false fact1074) (dec_true fact1075) (dec_true fact1076) (dec_false fact1073) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_true fact1085) (dec_false fact1086) (dec_false fact1089) (dec_false fact1068) (dec_true fact1090) (dec_false fact1091) (dec_false fact1087) (dec_true fact1092)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow708 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact1093, realises708⟩
-- 00001100000010010001001: closed-extension(open-extension(sum(nat-top-scott, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness720 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1094, fact1095, fact1097, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1121, fact1122, fact1123, fact1119, fact1124, fact1125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises720 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  Core.mk_realises 4755504 (dec_false fact1094) (dec_false fact1095) (dec_false fact1097) (dec_false fact1101) (dec_true fact1102) (dec_true fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_true fact1110) (dec_false fact1111) (dec_false fact1112) (dec_true fact1113) (dec_false fact1114) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123) (dec_false fact1119) (dec_false fact1124) (dec_true fact1125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow720 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1126, realises720⟩
-- 10001100000010010001001: closed-extension(open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness721 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1127, fact1136, fact1138, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1160, fact1161, fact1128, fact1134, fact1162, fact1163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises721 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  Core.mk_realises 4755505 (dec_true fact1127) (dec_false fact1136) (dec_false fact1138) (dec_false fact1144) (dec_true fact1145) (dec_true fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false fact1160) (dec_false fact1161) (dec_true fact1128) (dec_false fact1134) (dec_false fact1162) (dec_true fact1163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow721 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1164, realises721⟩
-- 00001110000111000000101: sum(either-or, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness772 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises772 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  Core.mk_realises 5257328 (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_true fact1169) (dec_true fact1170) (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_true fact1177) (dec_true fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_true fact1185) (dec_false fact1186) (dec_true fact1187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow772 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1188, realises772⟩
-- 00000000100101100000101: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness787 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises787 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  Core.mk_realises 5269760 (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_true fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_false fact1201) (dec_true fact1202) (dec_true fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_true fact1209) (dec_false fact1210) (dec_true fact1211)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow787 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1212, realises787⟩
-- 00001110100101100000101: sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness788 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact348, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact356, Shared02.fact574, fact359, fact294, fact296, fact363, fact299, fact366, Shared02.fact545, fact369, fact1219, fact1220, fact373, Shared02.fact557, Shared02.fact581, fact1221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises788 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  Core.mk_realises 5269872 (dec_false fact348) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_true fact1217) (dec_true fact1218) (dec_false fact356) (dec_true Shared02.fact574) (dec_false fact359) (dec_false fact294) (dec_true fact296) (dec_false fact363) (dec_true fact299) (dec_true fact366) (dec_false Shared02.fact545) (dec_false fact369) (dec_false fact1219) (dec_false fact1220) (dec_false fact373) (dec_true Shared02.fact557) (dec_false Shared02.fact581) (dec_true fact1221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow788 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, Shared02.fact590, realises788⟩
-- 00001000000111100000101: closed-extension(sum(product(either-or, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness797 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1222, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises797 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  Core.mk_realises 5273616 (dec_false fact1222) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_true fact1236) (dec_true fact1237) (dec_true fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_true fact1246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow797 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1247, realises797⟩
-- 10001000000111100000101: closed-extension(sum(either-or, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness798 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1248, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises798 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  Core.mk_realises 5273617 (dec_true fact1248) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_true fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_true fact1260) (dec_true fact1261) (dec_true fact1262) (dec_true fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_false fact1270) (dec_true fact1271)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow798 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273617 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1272, realises798⟩
-- 00001110000111100000101: sum(either-or, product(cantor-two-origins, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness799 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises799 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  Core.mk_realises 5273712 (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_true fact1278) (dec_true fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_true fact1284) (dec_true fact1285) (dec_true fact1286) (dec_true fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_false fact1294) (dec_true fact1295)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow799 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1296, realises799⟩
-- 10001110000111100000101: product(either-or, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness800 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1297, fact1298, fact1299, fact1300, fact407, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact415, fact417, fact419, fact421, fact426, fact428, fact1307, fact1308, fact432, fact434, fact436, fact1309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises800 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  Core.mk_realises 5273713 (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_true fact407) (dec_true fact1301) (dec_true fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact415) (dec_true fact417) (dec_true fact419) (dec_true fact421) (dec_false fact426) (dec_false fact428) (dec_false fact1307) (dec_false fact1308) (dec_false fact432) (dec_true fact434) (dec_false fact436) (dec_true fact1309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow800 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact439, realises800⟩
-- 11001110000111100000101: sum(double-arrow, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness801 : (TopologyByExample.TDSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1310, fact1311, fact1312, fact1313, fact1314, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises801 : Core.studyRow ((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  Core.mk_realises 5273715 (dec_true fact1310) (dec_true fact1311) (dec_false fact1312) (dec_false fact1313) (dec_true fact1314) (dec_true fact1316) (dec_true fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_true fact1323) (dec_true fact1324) (dec_true fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_true fact1331) (dec_false fact1332) (dec_true fact1335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow801 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DoubleArrow) ⊕ (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1336, realises801⟩
-- 00001110100111100000101: sum(two-chains-top-scott, product(either-or, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness803 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact517, fact1338, fact1340, fact1342, fact1343, fact1344, fact1345, fact525, fact527, fact529, fact531, fact534, fact536, fact539, fact542, fact544, fact548, fact1347, fact1349, fact553, fact555, fact557, fact1350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises803 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  Core.mk_realises 5273968 (dec_false fact517) (dec_false fact1338) (dec_false fact1340) (dec_false fact1342) (dec_true fact1343) (dec_true fact1344) (dec_true fact1345) (dec_false fact525) (dec_true fact527) (dec_false fact529) (dec_false fact531) (dec_true fact534) (dec_true fact536) (dec_true fact539) (dec_true fact542) (dec_false fact544) (dec_false fact548) (dec_false fact1347) (dec_false fact1349) (dec_false fact553) (dec_true fact555) (dec_false fact557) (dec_true fact1350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow803 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact560, realises803⟩
-- 00001110111111100000101: sum(either-or, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness807 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises807 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  Core.mk_realises 5275504 (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_true fact1355) (dec_true fact1356) (dec_true fact1357) (dec_false fact1358) (dec_true fact1359) (dec_true fact1360) (dec_true fact1361) (dec_true fact1362) (dec_true fact1363) (dec_true fact1364) (dec_true fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_true fact1371) (dec_false fact1372) (dec_true fact1373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow807 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1374, realises807⟩
-- 10001111111111100000101: product(either-or, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness809 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact586, fact1337, fact1339, fact1341, Shared00.fact958, Shared00.fact971, Shared00.fact967, fact595, Shared00.fact962, fact598, Shared00.fact953, fact533, Shared00.fact956, fact538, fact541, Shared00.fact954, fact547, fact1346, fact1348, fact552, Shared00.fact961, Shared00.fact964, Shared00.fact948⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises809 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  Core.mk_realises 5275633 (dec_true fact586) (dec_false fact1337) (dec_false fact1339) (dec_false fact1341) (dec_true Shared00.fact958) (dec_true Shared00.fact971) (dec_true Shared00.fact967) (dec_true fact595) (dec_true Shared00.fact962) (dec_true fact598) (dec_true Shared00.fact953) (dec_true fact533) (dec_true Shared00.fact956) (dec_true fact538) (dec_true fact541) (dec_false Shared00.fact954) (dec_false fact547) (dec_false fact1346) (dec_false fact1348) (dec_false fact552) (dec_true Shared00.fact961) (dec_false Shared00.fact964) (dec_true Shared00.fact948)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow809 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared00.fact969, realises809⟩
-- 00000000000111110000101: sum(either-or, product(closed-ray-omega-one, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness863 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises863 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  Core.mk_realises 5306368 (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_true fact1386) (dec_true fact1387) (dec_true fact1388) (dec_true fact1389) (dec_true fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_true fact1395) (dec_false fact1396) (dec_true fact1397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow863 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1398, realises863⟩
-- 00001000000111110000101: closed-extension(sum(either-or, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness865 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1399, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises865 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  Core.mk_realises 5306384 (dec_false fact1399) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_true fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_true fact1412) (dec_true fact1413) (dec_true fact1414) (dec_true fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_true fact1420) (dec_false fact1421) (dec_true fact1422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow865 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1423, realises865⟩
-- 10001000000111110000101: closed-extension(sum(either-or, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness866 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1424, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises866 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  Core.mk_realises 5306385 (dec_true fact1424) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_true fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_false fact1446) (dec_true fact1447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow866 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1448, realises866⟩
-- 00000000100111110000101: sum(either-or, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness869 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises869 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  Core.mk_realises 5306624 (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_true fact1457) (dec_false fact1458) (dec_false fact1459) (dec_true fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463) (dec_true fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_false fact1470) (dec_true fact1471)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow869 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1472, realises869⟩
-- 00001110100111110000101: sum(either-or, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness870 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises870 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  Core.mk_realises 5306736 (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_true fact1477) (dec_true fact1478) (dec_true fact1479) (dec_false fact1480) (dec_true fact1481) (dec_false fact1482) (dec_false fact1483) (dec_true fact1484) (dec_true fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1493) (dec_false fact1494) (dec_true fact1495)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow870 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1496, realises870⟩
-- 00000000011111110000101: sum(either-or, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness871 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises871 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  Core.mk_realises 5307904 (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_true fact1507) (dec_true fact1508) (dec_true fact1509) (dec_true fact1510) (dec_true fact1511) (dec_true fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_true fact1517) (dec_false fact1518) (dec_true fact1519)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow871 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5307904 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1520, realises871⟩
-- 10000001011111110000101: sum(either-or, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness872 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises872 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  Core.mk_realises 5308033 (dec_true fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_true fact1528) (dec_false fact1529) (dec_true fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1533) (dec_true fact1534) (dec_true fact1535) (dec_true fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_true fact1541) (dec_false fact1542) (dec_true fact1543)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow872 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1544, realises872⟩
-- 00001110111111110000101: sum(either-or, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness874 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises874 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  Core.mk_realises 5308272 (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_true fact1549) (dec_true fact1550) (dec_true fact1551) (dec_false fact1552) (dec_true fact1553) (dec_true fact1554) (dec_true fact1555) (dec_true fact1556) (dec_true fact1557) (dec_true fact1558) (dec_true fact1559) (dec_true fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_true fact1565) (dec_false fact1566) (dec_true fact1567)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow874 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1568, realises874⟩
-- 10000001111111110000101: sum(either-or, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness875 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises875 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  Core.mk_realises 5308289 (dec_true fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_true fact1576) (dec_true fact1577) (dec_true fact1578) (dec_true fact1579) (dec_true fact1580) (dec_true fact1581) (dec_true fact1582) (dec_true fact1583) (dec_true fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_true fact1589) (dec_false fact1590) (dec_true fact1591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow875 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308289 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1592, realises875⟩
-- 10001111111111110000101: either-or
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness876 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool))) ∧ (BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := ⟨Shared02.fact392, Shared02.fact394, Shared02.fact374, Shared02.fact396, Shared02.fact362, Shared02.fact400, Shared02.fact387, fact594, Shared02.fact379, Shared02.fact336, Shared02.fact346, Shared02.fact359, Shared02.fact350, Shared02.fact375, Shared02.fact354, Shared02.fact347, Shared02.fact363, Shared02.fact407, Shared02.fact364, Shared02.fact361, Shared02.fact369, Shared02.fact381, Shared02.fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises876 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  Core.mk_realises 5308401 (dec_true Shared02.fact392) (dec_false Shared02.fact394) (dec_false Shared02.fact374) (dec_false Shared02.fact396) (dec_true Shared02.fact362) (dec_true Shared02.fact400) (dec_true Shared02.fact387) (dec_true fact594) (dec_true Shared02.fact379) (dec_true Shared02.fact336) (dec_true Shared02.fact346) (dec_true Shared02.fact359) (dec_true Shared02.fact350) (dec_true Shared02.fact375) (dec_true Shared02.fact354) (dec_true Shared02.fact347) (dec_false Shared02.fact363) (dec_false Shared02.fact407) (dec_false Shared02.fact364) (dec_false Shared02.fact361) (dec_true Shared02.fact369) (dec_false Shared02.fact381) (dec_true Shared02.fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow876 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5308401 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool), inferInstance, Shared02.fact393, realises876⟩
-- 11111110000111110100101: double-arrow
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness887 : (TopologyByExample.TDSpace TopologyByExample.DoubleArrow) ∧ (T1Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.KCSpace TopologyByExample.DoubleArrow) ∧ (T2Space TopologyByExample.DoubleArrow) ∧ (TopologyByExample.DSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.SoberSpace TopologyByExample.DoubleArrow) ∧ (¬(AlexandrovDiscrete TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.DoubleArrow)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.DoubleArrow)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.DoubleArrow) ∧ (CompactSpace TopologyByExample.DoubleArrow) ∧ (LocallyCompactSpace TopologyByExample.DoubleArrow) ∧ (PrespectralSpace TopologyByExample.DoubleArrow) ∧ (TopologyByExample.CoherentSpace TopologyByExample.DoubleArrow) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.DoubleArrow)) ∧ (ZeroDimensionalSpace TopologyByExample.DoubleArrow) ∧ (¬(Finite TopologyByExample.DoubleArrow)) ∧ (¬(Countable TopologyByExample.DoubleArrow)) ∧ (FirstCountableTopology TopologyByExample.DoubleArrow) ∧ (¬(SecondCountableTopology TopologyByExample.DoubleArrow)) ∧ (BaireSpace TopologyByExample.DoubleArrow) := ⟨fact468, fact467, fact782, fact466, fact473, fact1315, fact503, fact481, fact483, fact486, fact485, fact494, fact490, fact493, fact500, fact783, fact506, fact499, fact509, fact505, fact504, fact478, fact1334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises887 : Core.studyRow (TopologyByExample.DoubleArrow) = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  Core.mk_realises 5437567 (dec_true fact468) (dec_true fact467) (dec_true fact782) (dec_true fact466) (dec_true fact473) (dec_true fact1315) (dec_true fact503) (dec_false fact481) (dec_false fact483) (dec_false fact486) (dec_false fact485) (dec_true fact494) (dec_true fact490) (dec_true fact493) (dec_true fact500) (dec_true fact783) (dec_false fact506) (dec_true fact499) (dec_false fact509) (dec_false fact505) (dec_true fact504) (dec_false fact478) (dec_true fact1334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow887 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5437567 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DoubleArrow), inferInstance, fact515, realises887⟩
-- 11111111111111111111111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1116 : (TopologyByExample.TDSpace Bool) ∧ (T1Space Bool) ∧ (TopologyByExample.KCSpace Bool) ∧ (T2Space Bool) ∧ (TopologyByExample.DSpace Bool) ∧ (TopologyByExample.WellFilteredSpace Bool) ∧ (TopologyByExample.SoberSpace Bool) ∧ (AlexandrovDiscrete Bool) ∧ (TopologyByExample.ScottTopologySpace Bool) ∧ (TopologyByExample.BSpace Bool) ∧ (TopologyByExample.CSpace Bool) ∧ (TopologyByExample.CoreCompactSpace Bool) ∧ (CompactSpace Bool) ∧ (LocallyCompactSpace Bool) ∧ (PrespectralSpace Bool) ∧ (TopologyByExample.CoherentSpace Bool) ∧ (TopologicalSpace.NoetherianSpace Bool) ∧ (ZeroDimensionalSpace Bool) ∧ (Finite Bool) ∧ (Countable Bool) ∧ (FirstCountableTopology Bool) ∧ (SecondCountableTopology Bool) ∧ (BaireSpace Bool) := ⟨Shared02.fact391, Shared01.fact8, Shared02.fact398, Shared02.fact385, fact1593, Shared02.fact399, Shared02.fact386, Shared02.fact334, Shared02.fact378, Shared02.fact335, Shared02.fact345, Shared02.fact358, Shared02.fact349, Shared02.fact357, Shared02.fact353, fact1594, Shared02.fact352, Shared01.fact22, Shared02.fact333, fact1595, Shared02.fact368, Shared02.fact367, Shared02.fact342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1116 : Core.studyRow (Bool) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared02.fact391) (dec_true Shared01.fact8) (dec_true Shared02.fact398) (dec_true Shared02.fact385) (dec_true fact1593) (dec_true Shared02.fact399) (dec_true Shared02.fact386) (dec_true Shared02.fact334) (dec_true Shared02.fact378) (dec_true Shared02.fact335) (dec_true Shared02.fact345) (dec_true Shared02.fact358) (dec_true Shared02.fact349) (dec_true Shared02.fact357) (dec_true Shared02.fact353) (dec_true fact1594) (dec_true Shared02.fact352) (dec_true Shared01.fact22) (dec_true Shared02.fact333) (dec_true fact1595) (dec_true Shared02.fact368) (dec_true Shared02.fact367) (dec_true Shared02.fact342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1116 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared02.fact390, realises1116⟩
-- 11001000000100000001001: duplicate-countable-branch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1190 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ∧ (¬(CompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ∧ (¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) := ⟨fact1597, fact1596, fact1599, fact1600, fact1601, fact1604, fact1605, fact1607, fact1609, fact1611, fact1612, fact1602, fact1613, fact1603, fact1610, fact1598, fact1614, fact1617, fact1618, fact1608, fact1606, fact1619, fact1620⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1190 : Core.studyRow (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) = (fun i ↦ (4720659 : Nat).testBit i.val) :=
  Core.mk_realises 4720659 (dec_true fact1597) (dec_true fact1596) (dec_false fact1599) (dec_false fact1600) (dec_true fact1601) (dec_false fact1604) (dec_false fact1605) (dec_false fact1607) (dec_false fact1609) (dec_false fact1611) (dec_false fact1612) (dec_true fact1602) (dec_false fact1613) (dec_false fact1603) (dec_false fact1610) (dec_false fact1598) (dec_false fact1614) (dec_false fact1617) (dec_false fact1618) (dec_true fact1608) (dec_false fact1606) (dec_false fact1619) (dec_true fact1620)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1190 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4720659 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point), inferInstance, fact1615, realises1190⟩
-- 00000000000100000001001: sum(sum(closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)), duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1193 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (Countable (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1193 : Core.studyRow (((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4720640 : Nat).testBit i.val) :=
  Core.mk_realises 4720640 (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_true fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_true fact1640) (dec_false fact1641) (dec_false fact1642) (dec_true fact1643)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1193 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4720640 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1644, realises1193⟩
-- 00001000000100000000001: sum(closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))), duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1194 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1194 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4196368 : Nat).testBit i.val) :=
  Core.mk_realises 4196368 (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_true fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_true fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_true fact1667)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1194 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196368 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1668, realises1194⟩
-- 00001000000100000001001: sum(duplicate-countable-branch-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1196 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1196 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (4720656 : Nat).testBit i.val) :=
  Core.mk_realises 4720656 (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_true fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_true fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_true fact1688) (dec_false fact1689) (dec_false fact1690) (dec_true fact1691)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1196 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4720656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1692, realises1196⟩
-- 10000000000100000000001: sum(closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov))), duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1197 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1197 : Core.studyRow ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4196353 : Nat).testBit i.val) :=
  Core.mk_realises 4196353 (dec_true fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_true fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_true fact1715)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1716, realises1197⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
