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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.Helly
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
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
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
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CoordinateCardinalities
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
import TopologyByExample.Theorems.GenericPoints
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
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp12 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp15 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp16 := ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp24 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp32 := (TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp34 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp36 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp37 := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)
private noncomputable abbrev sp38 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp39 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp40 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp41 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp42 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp43 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp44 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp45 := (TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp46 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp49 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp50 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp51 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp52 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp54 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp56 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp57 := (TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp58 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp59 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp61 := (TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp62 := (TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp63 := (TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)
private noncomputable abbrev sp65 := (TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp66 := (ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp67 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp68 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp69 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp70 := TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp71 := TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp72 := TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)
private noncomputable abbrev sp73 := (TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic62 _ _ _ Shared00.fact1084 («conditional_rule.sum-t-d» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp24)) :=
  propLogic62 _ _ _ Shared00.fact1086 («conditional_rule.sum-t1» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic62 _ _ _ Shared00.fact1082 («conditional_rule.sum-kc-space» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp24)) :=
  propLogic82 _ _ _ Shared00.fact404 («conditional_rule.sum-t2» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp24) :=
  propLogic63 _ _ _ Shared00.fact393 Shared00.fact1079 («conditional_rule.sum-d-space» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic63 _ _ _ Shared00.fact391 Shared00.fact1089 («conditional_rule.sum-well-filtered» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic82 _ _ _ Shared00.fact402 («conditional_rule.sum-sober» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic82 _ _ _ Shared00.fact370 («conditional_rule.sum-alexandrov» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic82 _ _ _ Shared00.fact400 («conditional_rule.sum-scott» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic82 _ _ _ Shared00.fact374 («conditional_rule.sum-b-space» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic82 _ _ _ Shared00.fact373 («conditional_rule.sum-c-space» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic82 _ _ _ Shared00.fact392 («conditional_rule.sum-core-compact» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact12 : ¬(CompactSpace (sp24)) :=
  propLogic82 _ _ _ Shared00.fact384 («conditional_rule.sum-compact» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic82 _ _ _ Shared00.fact372 («conditional_rule.sum-locally-compact» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp24)) :=
  propLogic82 _ _ _ Shared00.fact385 («conditional_rule.sum-compact-open-basis» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic62 _ _ _ Shared00.fact1076 («conditional_rule.sum-coherent» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic82 _ _ _ Shared00.fact398 («conditional_rule.sum-noetherian» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic82 _ _ _ Shared00.fact406 («conditional_rule.sum-zero-dimensional» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact18 : ¬(Finite (sp24)) :=
  propLogic82 _ _ _ Shared00.fact394 («conditional_rule.sum-finite» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact19 : ¬(Countable (sp24)) :=
  propLogic62 _ _ _ Shared00.fact1078 («conditional_rule.sum-countable» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp24)) :=
  propLogic82 _ _ _ Shared00.fact397 («conditional_rule.sum-first-countable» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp24)) :=
  propLogic82 _ _ _ Shared00.fact401 («conditional_rule.sum-second-countable» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : ¬(BaireSpace (sp24)) :=
  propLogic82 _ _ _ Shared00.fact380 («conditional_rule.sum-baire» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact23 : T0Space (sp24) :=
  propLogic63 _ _ _ Shared00.fact403 Shared00.fact1085 («conditional_rule.sum-t0» (X := (sp72)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp54) :=
  propLogic58 _ _ _ Shared03.fact476 Shared00.fact399 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact25 : T1Space (sp54) :=
  propLogic58 _ _ _ Shared03.fact472 Shared00.fact367 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic20 _ _ _ Shared01.fact1559 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact27 : ¬(T2Space (sp54)) :=
  propLogic31 _ _ _ Shared00.fact404 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact28 : TopologyByExample.DSpace (sp54) :=
  propLogic58 _ _ _ Shared03.fact473 Shared00.fact393 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact29 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic58 _ _ _ Shared01.fact1562 Shared00.fact391 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact402 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact31 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic31 _ _ _ Shared00.fact370 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact400 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact374 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact373 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact392 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact36 : ¬(CompactSpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact384 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact37 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact372 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact38 : ¬(PrespectralSpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact385 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic20 _ _ _ Shared02.fact924 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact398 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact406 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact42 : ¬(Finite (sp54)) :=
  propLogic31 _ _ _ Shared00.fact394 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact43 : ¬(Countable (sp54)) :=
  propLogic20 _ _ _ Shared03.fact468 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact44 : ¬(FirstCountableTopology (sp54)) :=
  propLogic31 _ _ _ Shared00.fact397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact45 : ¬(SecondCountableTopology (sp54)) :=
  propLogic31 _ _ _ Shared00.fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact46 : ¬(BaireSpace (sp54)) :=
  propLogic31 _ _ _ Shared00.fact380 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact47 : T0Space (sp54) :=
  propLogic58 _ _ _ Shared03.fact479 Shared00.fact403 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp72)))
private theorem fact48 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic23 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp24)))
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
private theorem condition52 : Nonempty (sp24) := by
  have h106 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := condition51
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := h106
  have h100 : Nonempty (sp24) := inferInstance
  exact h100
private theorem fact53 : ¬(T1Space (sp10)) :=
  have _h107 : Nonempty (sp24) := condition52
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp24)))
private theorem fact54 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h110 : Nonempty (sp24) := condition52
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp24)))
private theorem fact55 : ¬(T2Space (sp10)) :=
  have _h113 : Nonempty (sp24) := condition52
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp24)))
private theorem fact56 : TopologyByExample.DSpace (sp10) :=
  propLogic26 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp24)))
private theorem fact57 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic26 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp24)))
private theorem fact58 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic23 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp24)))
private theorem fact59 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic23 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp24)))
private theorem fact60 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic23 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp24)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic23 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp24)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic23 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp24)))
private theorem fact63 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic23 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp24)))
private theorem fact64 : CompactSpace (sp10) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp24)))
private theorem fact65 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic23 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp24)))
private theorem fact66 : ¬(PrespectralSpace (sp10)) :=
  propLogic23 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp24)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic23 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp24)))
private theorem fact68 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic23 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp24)))
private theorem fact69 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h142 : Nonempty (sp24) := condition52
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact70 : ¬(Finite (sp10)) :=
  propLogic23 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp24)))
private theorem fact71 : ¬(Countable (sp10)) :=
  propLogic23 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp24)))
private theorem fact72 : ¬(FirstCountableTopology (sp10)) :=
  propLogic23 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp24)))
private theorem fact73 : ¬(SecondCountableTopology (sp10)) :=
  propLogic23 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp24)))
private theorem fact74 : ¬(BaireSpace (sp10)) :=
  propLogic23 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp24)))
private theorem fact75 : T0Space (sp10) :=
  propLogic26 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp24)))
private theorem fact76 : TopologyByExample.TDSpace (sp31) :=
  propLogic26 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty (sp54) := by
  have h160 : Nonempty TopologyByExample.Telophase := condition49
  let : Nonempty TopologyByExample.Telophase := h160
  have h159 : Nonempty (sp54) := inferInstance
  exact h159
private theorem fact78 : ¬(T1Space (sp31)) :=
  have _h161 : Nonempty (sp54) := condition77
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact79 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h164 : Nonempty (sp54) := condition77
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact80 : ¬(T2Space (sp31)) :=
  have _h167 : Nonempty (sp54) := condition77
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact81 : TopologyByExample.DSpace (sp31) :=
  propLogic26 _ _ fact28 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact82 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic26 _ _ fact29 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact83 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic23 _ _ fact30 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact84 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic23 _ _ fact31 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact85 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic23 _ _ fact32 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact86 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic23 _ _ fact33 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact87 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic23 _ _ fact34 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact88 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic23 _ _ fact35 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact89 : CompactSpace (sp31) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact90 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic23 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact91 : ¬(PrespectralSpace (sp31)) :=
  propLogic23 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact92 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic23 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact93 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic23 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact94 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h196 : Nonempty (sp54) := condition77
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact95 : ¬(Finite (sp31)) :=
  propLogic23 _ _ fact42 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact96 : ¬(Countable (sp31)) :=
  propLogic23 _ _ fact43 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact97 : ¬(FirstCountableTopology (sp31)) :=
  propLogic23 _ _ fact44 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact98 : ¬(SecondCountableTopology (sp31)) :=
  propLogic23 _ _ fact45 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact99 : ¬(BaireSpace (sp31)) :=
  propLogic23 _ _ fact46 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact100 : T0Space (sp31) :=
  propLogic26 _ _ fact47 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact101 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic20 _ _ _ Shared03.fact960 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact102 : ¬(T1Space (sp51)) :=
  propLogic20 _ _ _ Shared02.fact1440 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact103 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic20 _ _ _ Shared01.fact1173 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact104 : ¬(T2Space (sp51)) :=
  propLogic31 _ _ _ Shared00.fact404 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact105 : TopologyByExample.DSpace (sp51) :=
  propLogic58 _ _ _ Shared03.fact953 Shared00.fact393 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact106 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic58 _ _ _ Shared03.fact945 Shared00.fact391 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact107 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact402 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact108 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic31 _ _ _ Shared00.fact370 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact109 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact400 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact110 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact374 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact111 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact373 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact112 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact392 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact113 : ¬(CompactSpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact384 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact114 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact372 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact115 : ¬(PrespectralSpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact385 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact116 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic58 _ _ _ Shared01.fact1171 Shared00.fact383 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact117 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact398 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact406 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact119 : ¬(Finite (sp51)) :=
  propLogic31 _ _ _ Shared00.fact394 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact120 : ¬(Countable (sp51)) :=
  propLogic20 _ _ _ Shared02.fact828 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact121 : ¬(FirstCountableTopology (sp51)) :=
  propLogic31 _ _ _ Shared00.fact397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact122 : ¬(SecondCountableTopology (sp51)) :=
  propLogic31 _ _ _ Shared00.fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact123 : ¬(BaireSpace (sp51)) :=
  propLogic31 _ _ _ Shared00.fact380 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact124 : T0Space (sp51) :=
  propLogic58 _ _ _ Shared03.fact952 Shared00.fact403 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp72)))
private theorem fact125 : TopologyByExample.TDSpace (sp38) :=
  propLogic25 _ _ _ Shared03.fact122 Shared00.fact592 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact126 : ¬(T1Space (sp38)) :=
  propLogic21 _ _ _ Shared00.fact594 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact127 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp55)) :=
  propLogic3 _ _ Shared00.fact594 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp55)))
private theorem fact128 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic1 _ _ fact127 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp55)))
private theorem fact129 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic21 _ _ _ fact128 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact130 : CompactSpace (sp55) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp72)))
private theorem fact131 : ¬(TopologyByExample.ScatteredSpace (sp72)) :=
  propLogic14 _ _ _ Shared00.fact403 Shared00.fact402 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (sp72)))
private theorem fact132 : ¬(TopologyByExample.ScatteredSpace (sp55)) :=
  propLogic12 _ _ fact131 («conditional_rule.open-extension-scattered» (X := (sp72)))
private theorem fact133 : ¬(T2Space (sp55)) :=
  propLogic11 _ _ _ _ fact130 Shared00.fact584 fact132 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (sp55)))
private theorem fact134 : ¬(T2Space (sp38)) :=
  propLogic21 _ _ _ fact133 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact135 : TopologyByExample.DSpace (sp38) :=
  propLogic25 _ _ _ Shared03.fact86 Shared00.fact585 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact136 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic25 _ _ _ Shared03.fact499 Shared00.fact595 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact137 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic21 _ _ _ Shared00.fact591 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact138 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic12 _ _ Shared00.fact370 («conditional_rule.open-extension-alexandrov» (X := (sp72)))
private theorem fact139 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic21 _ _ _ fact138 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact140 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic12 _ _ Shared00.fact400 («conditional_rule.open-extension-scott» (X := (sp72)))
private theorem fact141 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic21 _ _ _ fact140 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact142 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic12 _ _ Shared00.fact374 («conditional_rule.open-extension-b-space» (X := (sp72)))
private theorem fact143 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic21 _ _ _ fact142 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact144 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic12 _ _ Shared00.fact373 («conditional_rule.open-extension-c-space» (X := (sp72)))
private theorem fact145 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic21 _ _ _ fact144 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact146 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic21 _ _ _ Shared00.fact583 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact147 : ¬(CompactSpace (sp38)) :=
  propLogic28 _ _ _ Shared03.fact60 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact148 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic21 _ _ _ Shared00.fact587 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact149 : ¬(PrespectralSpace (sp55)) :=
  propLogic12 _ _ Shared00.fact385 («conditional_rule.open-extension-compact-open-basis» (X := (sp72)))
private theorem fact150 : ¬(PrespectralSpace (sp38)) :=
  propLogic21 _ _ _ fact149 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact151 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic2 _ _ Shared00.fact383 («conditional_rule.open-extension-coherent» (X := (sp72)))
private theorem fact152 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic25 _ _ _ Shared03.fact490 fact151 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact153 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic12 _ _ Shared00.fact398 («conditional_rule.open-extension-noetherian» (X := (sp72)))
private theorem fact154 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic21 _ _ _ fact153 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact155 : LocallyConnectedSpace (sp72) :=
  propLogic6 _ _ Shared00.fact375 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp72)))
private theorem fact156 : LocallyConnectedSpace (sp55) :=
  propLogic2 _ _ fact155 («conditional_rule.open-extension-locally-connected» (X := (sp72)))
private theorem fact157 : TopologyByExample.TotallyPathDisconnectedSpace (sp72) :=
  propLogic45 _ _ _ Shared00.fact376 Shared00.fact367 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (sp72)))
private theorem fact158 : ¬(LocallyPathConnectedSpace (sp72)) :=
  propLogic38 _ _ _ fact157 Shared00.fact369 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (sp72)))
private theorem fact159 : ¬(LocallyPathConnectedSpace (sp55)) :=
  propLogic12 _ _ fact158 («conditional_rule.open-extension-locally-path-connected» (X := (sp72)))
private theorem fact160 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic36 _ _ _ fact156 fact159 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (sp55)))
private theorem fact161 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic21 _ _ _ fact160 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact162 : ¬(Finite (sp55)) :=
  propLogic12 _ _ Shared00.fact394 («conditional_rule.open-extension-finite» (X := (sp72)))
private theorem fact163 : ¬(Finite (sp38)) :=
  propLogic21 _ _ _ fact162 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact164 : ¬(Countable (sp38)) :=
  propLogic28 _ _ _ Shared03.fact82 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact165 : ¬(FirstCountableTopology (sp38)) :=
  propLogic21 _ _ _ Shared00.fact586 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact166 : ¬(SecondCountableTopology (sp38)) :=
  propLogic21 _ _ _ Shared00.fact590 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact167 : ¬(BaireSpace (sp38)) :=
  propLogic21 _ _ _ Shared00.fact581 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact168 : T0Space (sp38) :=
  propLogic25 _ _ _ Shared03.fact129 Shared00.fact593 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp55)))
private theorem fact169 : TopologyByExample.TDSpace (sp66) :=
  propLogic25 _ _ _ Shared03.fact122 Shared00.fact399 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact170 : T1Space (sp66) :=
  propLogic25 _ _ _ Shared03.fact498 Shared00.fact367 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact171 : TopologyByExample.KCSpace (sp66) :=
  propLogic25 _ _ _ Shared03.fact489 Shared00.fact382 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact172 : ¬(T2Space (sp66)) :=
  propLogic21 _ _ _ Shared00.fact404 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact173 : TopologyByExample.DSpace (sp66) :=
  propLogic25 _ _ _ Shared03.fact86 Shared00.fact393 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact174 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic25 _ _ _ Shared03.fact499 Shared00.fact391 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact175 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic21 _ _ _ Shared00.fact402 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact176 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic21 _ _ _ Shared00.fact370 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact177 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic21 _ _ _ Shared00.fact400 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact178 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic21 _ _ _ Shared00.fact374 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact179 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic21 _ _ _ Shared00.fact373 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact180 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic21 _ _ _ Shared00.fact392 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact181 : ¬(CompactSpace (sp66)) :=
  propLogic21 _ _ _ Shared00.fact384 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact182 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic21 _ _ _ Shared00.fact372 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact183 : ¬(PrespectralSpace (sp66)) :=
  propLogic21 _ _ _ Shared00.fact385 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact184 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic25 _ _ _ Shared03.fact490 Shared00.fact383 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact185 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic21 _ _ _ Shared00.fact398 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact186 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic21 _ _ _ Shared00.fact406 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact187 : ¬(Finite (sp66)) :=
  propLogic21 _ _ _ Shared00.fact394 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact188 : ¬(Countable (sp66)) :=
  propLogic28 _ _ _ Shared03.fact82 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact189 : ¬(FirstCountableTopology (sp66)) :=
  propLogic21 _ _ _ Shared00.fact397 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact190 : ¬(SecondCountableTopology (sp66)) :=
  propLogic21 _ _ _ Shared00.fact401 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact191 : ¬(BaireSpace (sp66)) :=
  propLogic21 _ _ _ Shared00.fact380 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact192 : T0Space (sp66) :=
  propLogic25 _ _ _ Shared03.fact129 Shared00.fact403 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp72)))
private theorem fact193 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic23 _ _ fact101 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition194 : Nonempty (sp51) := by
  have h398 : Nonempty TopologyByExample.SpecRealSpace := condition50
  let : Nonempty TopologyByExample.SpecRealSpace := h398
  have h397 : Nonempty (sp51) := inferInstance
  exact h397
private theorem fact195 : ¬(T1Space (sp27)) :=
  have _h399 : Nonempty (sp51) := condition194
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact196 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h402 : Nonempty (sp51) := condition194
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact197 : ¬(T2Space (sp27)) :=
  have _h405 : Nonempty (sp51) := condition194
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact198 : TopologyByExample.DSpace (sp27) :=
  propLogic26 _ _ fact105 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact199 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic26 _ _ fact106 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact200 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic23 _ _ fact107 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact201 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic23 _ _ fact108 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact202 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic23 _ _ fact109 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact203 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic23 _ _ fact110 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact204 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic23 _ _ fact111 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact205 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic23 _ _ fact112 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact206 : CompactSpace (sp27) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact207 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic23 _ _ fact114 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact208 : ¬(PrespectralSpace (sp27)) :=
  propLogic23 _ _ fact115 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact209 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic26 _ _ fact116 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact210 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic23 _ _ fact117 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact211 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h434 : Nonempty (sp51) := condition194
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact212 : ¬(Finite (sp27)) :=
  propLogic23 _ _ fact119 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact213 : ¬(Countable (sp27)) :=
  propLogic23 _ _ fact120 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact214 : ¬(FirstCountableTopology (sp27)) :=
  propLogic23 _ _ fact121 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact215 : ¬(SecondCountableTopology (sp27)) :=
  propLogic23 _ _ fact122 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact216 : ¬(BaireSpace (sp27)) :=
  propLogic23 _ _ fact123 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact217 : T0Space (sp27) :=
  propLogic26 _ _ fact124 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact218 : TopologyByExample.TDSpace (sp40) :=
  propLogic26 _ _ fact169 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition219 : Nonempty ℝ := by
  have h453 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition220 : Nonempty (ℝ × ℝ) := by
  have h454 : Nonempty ℝ := condition219
  let : Nonempty ℝ := h454
  have h455 : Nonempty ℝ := condition219
  let : Nonempty ℝ := h455
  have h452 : Nonempty (ℝ × ℝ) := inferInstance
  exact h452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition221 : Nonempty (sp66) := by
  have h456 : Nonempty (ℝ × ℝ) := condition220
  let : Nonempty (ℝ × ℝ) := h456
  have h451 : Nonempty (sp66) := inferInstance
  exact h451
private theorem fact222 : ¬(T1Space (sp40)) :=
  have _h457 : Nonempty (sp66) := condition221
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact223 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h460 : Nonempty (sp66) := condition221
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact224 : ¬(T2Space (sp40)) :=
  have _h463 : Nonempty (sp66) := condition221
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact225 : TopologyByExample.DSpace (sp40) :=
  propLogic26 _ _ fact173 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact226 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic26 _ _ fact174 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact227 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic23 _ _ fact175 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact228 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic23 _ _ fact176 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact229 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic23 _ _ fact177 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact230 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic23 _ _ fact178 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact231 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic23 _ _ fact179 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact232 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic23 _ _ fact180 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact233 : CompactSpace (sp40) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact234 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic23 _ _ fact182 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact235 : ¬(PrespectralSpace (sp40)) :=
  propLogic23 _ _ fact183 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact236 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic26 _ _ fact184 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact237 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic23 _ _ fact185 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact238 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h492 : Nonempty (sp66) := condition221
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact239 : ¬(Finite (sp40)) :=
  propLogic23 _ _ fact187 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact240 : ¬(Countable (sp40)) :=
  propLogic23 _ _ fact188 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact241 : ¬(FirstCountableTopology (sp40)) :=
  propLogic23 _ _ fact189 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact242 : ¬(SecondCountableTopology (sp40)) :=
  propLogic23 _ _ fact190 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact243 : ¬(BaireSpace (sp40)) :=
  propLogic23 _ _ fact191 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact244 : T0Space (sp40) :=
  propLogic26 _ _ fact192 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact245 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic62 _ _ _ Shared03.fact931 («conditional_rule.sum-t-d» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact246 : ¬(T1Space (sp15)) :=
  propLogic62 _ _ _ Shared03.fact934 («conditional_rule.sum-t1» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact247 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic62 _ _ _ Shared03.fact925 («conditional_rule.sum-kc-space» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact248 : ¬(T2Space (sp15)) :=
  propLogic82 _ _ _ Shared00.fact404 («conditional_rule.sum-t2» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact249 : TopologyByExample.DSpace (sp15) :=
  propLogic63 _ _ _ Shared00.fact393 Shared03.fact920 («conditional_rule.sum-d-space» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact250 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic63 _ _ _ Shared00.fact391 Shared03.fact937 («conditional_rule.sum-well-filtered» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact251 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic82 _ _ _ Shared00.fact402 («conditional_rule.sum-sober» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact252 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic82 _ _ _ Shared00.fact370 («conditional_rule.sum-alexandrov» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact253 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic82 _ _ _ Shared00.fact400 («conditional_rule.sum-scott» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact254 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic82 _ _ _ Shared00.fact374 («conditional_rule.sum-b-space» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact255 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic82 _ _ _ Shared00.fact373 («conditional_rule.sum-c-space» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact256 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic82 _ _ _ Shared00.fact392 («conditional_rule.sum-core-compact» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact257 : ¬(CompactSpace (sp15)) :=
  propLogic82 _ _ _ Shared00.fact384 («conditional_rule.sum-compact» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact258 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic82 _ _ _ Shared00.fact372 («conditional_rule.sum-locally-compact» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact259 : ¬(PrespectralSpace (sp15)) :=
  propLogic82 _ _ _ Shared00.fact385 («conditional_rule.sum-compact-open-basis» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact260 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic62 _ _ _ Shared03.fact915 («conditional_rule.sum-coherent» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact261 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic82 _ _ _ Shared00.fact398 («conditional_rule.sum-noetherian» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact262 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic82 _ _ _ Shared00.fact406 («conditional_rule.sum-zero-dimensional» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact263 : ¬(Finite (sp15)) :=
  propLogic82 _ _ _ Shared00.fact394 («conditional_rule.sum-finite» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact264 : Countable (sp15) :=
  propLogic63 _ _ _ Shared00.fact376 Shared03.fact919 («conditional_rule.sum-countable» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact265 : ¬(FirstCountableTopology (sp15)) :=
  propLogic82 _ _ _ Shared00.fact397 («conditional_rule.sum-first-countable» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact266 : ¬(SecondCountableTopology (sp15)) :=
  propLogic82 _ _ _ Shared00.fact401 («conditional_rule.sum-second-countable» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact267 : ¬(BaireSpace (sp15)) :=
  propLogic82 _ _ _ Shared00.fact380 («conditional_rule.sum-baire» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact268 : T0Space (sp15) :=
  propLogic63 _ _ _ Shared00.fact403 Shared03.fact932 («conditional_rule.sum-t0» (X := (sp72)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact269 : TopologyByExample.TDSpace (sp50) :=
  propLogic58 _ _ _ Shared03.fact526 Shared00.fact399 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact270 : ¬(T1Space (sp50)) :=
  propLogic20 _ _ _ Shared03.fact527 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact271 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact518 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact272 : ¬(T2Space (sp50)) :=
  propLogic31 _ _ _ Shared00.fact404 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact273 : TopologyByExample.DSpace (sp50) :=
  propLogic58 _ _ _ Shared03.fact514 Shared00.fact393 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact274 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic58 _ _ _ Shared03.fact529 Shared00.fact391 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact275 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact402 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact276 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic31 _ _ _ Shared00.fact370 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact277 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact400 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact278 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact374 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact279 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact373 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact280 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact392 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact281 : ¬(CompactSpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact384 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact282 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact372 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact283 : ¬(PrespectralSpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact385 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact284 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact507 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact285 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact398 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact286 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact406 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact287 : ¬(Finite (sp50)) :=
  propLogic31 _ _ _ Shared00.fact394 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact288 : Countable (sp50) :=
  propLogic58 _ _ _ Shared03.fact513 Shared00.fact376 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact289 : ¬(FirstCountableTopology (sp50)) :=
  propLogic31 _ _ _ Shared00.fact397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact290 : ¬(SecondCountableTopology (sp50)) :=
  propLogic31 _ _ _ Shared00.fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact291 : ¬(BaireSpace (sp50)) :=
  propLogic31 _ _ _ Shared00.fact380 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact292 : T0Space (sp50) :=
  propLogic58 _ _ _ Shared03.fact524 Shared00.fact403 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp72)))
private theorem fact293 : TopologyByExample.TDSpace (sp45) :=
  propLogic58 _ _ _ Shared03.fact999 Shared00.fact399 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact294 : T1Space (sp45) :=
  propLogic58 _ _ _ Shared03.fact993 Shared00.fact367 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact295 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact1407 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact296 : ¬(T2Space (sp45)) :=
  propLogic31 _ _ _ Shared00.fact404 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact297 : TopologyByExample.DSpace (sp45) :=
  propLogic58 _ _ _ Shared03.fact1400 Shared00.fact393 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact298 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic58 _ _ _ Shared03.fact1427 Shared00.fact391 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact299 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact402 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact300 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic31 _ _ _ Shared00.fact370 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact301 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact400 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact302 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact374 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact303 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact373 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact304 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact392 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact305 : ¬(CompactSpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact384 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact306 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact372 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact307 : ¬(PrespectralSpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact385 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact308 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact1005 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact309 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact398 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact310 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact406 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact311 : ¬(Finite (sp45)) :=
  propLogic31 _ _ _ Shared00.fact394 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact312 : Countable (sp45) :=
  propLogic58 _ _ _ Shared03.fact1016 Shared00.fact376 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact313 : ¬(FirstCountableTopology (sp45)) :=
  propLogic31 _ _ _ Shared00.fact397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact314 : ¬(SecondCountableTopology (sp45)) :=
  propLogic31 _ _ _ Shared00.fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact315 : ¬(BaireSpace (sp45)) :=
  propLogic31 _ _ _ Shared00.fact380 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact316 : T0Space (sp45) :=
  propLogic58 _ _ _ Shared03.fact1038 Shared00.fact403 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoLimitSequence)) (Y := (sp72)))
private theorem fact317 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic23 _ _ fact245 («conditional_rule.open-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition318 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h655 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition319 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h657 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h657
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition320 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h656 : Nonempty TopologyByExample.PosetTwoZeros := condition318
  let : Nonempty TopologyByExample.PosetTwoZeros := h656
  have h658 : Nonempty TopologyByExample.NatTopScottSpace := condition319
  let : Nonempty TopologyByExample.NatTopScottSpace := h658
  have h654 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h654
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition321 : Nonempty (sp15) := by
  have h659 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition320
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h659
  have h653 : Nonempty (sp15) := inferInstance
  exact h653
private theorem fact322 : ¬(T1Space (sp5)) :=
  have _h660 : Nonempty (sp15) := condition321
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp15)))
private theorem fact323 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h663 : Nonempty (sp15) := condition321
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp15)))
private theorem fact324 : ¬(T2Space (sp5)) :=
  have _h666 : Nonempty (sp15) := condition321
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp15)))
private theorem fact325 : TopologyByExample.DSpace (sp5) :=
  propLogic26 _ _ fact249 («conditional_rule.open-extension-d-space» (X := (sp15)))
private theorem fact326 : TopologyByExample.WellFilteredSpace (sp5) :=
  propLogic26 _ _ fact250 («conditional_rule.open-extension-well-filtered» (X := (sp15)))
private theorem fact327 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic23 _ _ fact251 («conditional_rule.open-extension-sober» (X := (sp15)))
private theorem fact328 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic23 _ _ fact252 («conditional_rule.open-extension-alexandrov» (X := (sp15)))
private theorem fact329 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic23 _ _ fact253 («conditional_rule.open-extension-scott» (X := (sp15)))
private theorem fact330 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic23 _ _ fact254 («conditional_rule.open-extension-b-space» (X := (sp15)))
private theorem fact331 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic23 _ _ fact255 («conditional_rule.open-extension-c-space» (X := (sp15)))
private theorem fact332 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic23 _ _ fact256 («conditional_rule.open-extension-core-compact» (X := (sp15)))
private theorem fact333 : CompactSpace (sp5) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp15)))
private theorem fact334 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic23 _ _ fact258 («conditional_rule.open-extension-locally-compact» (X := (sp15)))
private theorem fact335 : ¬(PrespectralSpace (sp5)) :=
  propLogic23 _ _ fact259 («conditional_rule.open-extension-compact-open-basis» (X := (sp15)))
private theorem fact336 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic23 _ _ fact260 («conditional_rule.open-extension-coherent» (X := (sp15)))
private theorem fact337 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic23 _ _ fact261 («conditional_rule.open-extension-noetherian» (X := (sp15)))
private theorem fact338 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h695 : Nonempty (sp15) := condition321
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact339 : ¬(Finite (sp5)) :=
  propLogic23 _ _ fact263 («conditional_rule.open-extension-finite» (X := (sp15)))
private theorem fact340 : Countable (sp5) :=
  propLogic26 _ _ fact264 («conditional_rule.open-extension-countable» (X := (sp15)))
private theorem fact341 : ¬(FirstCountableTopology (sp5)) :=
  propLogic23 _ _ fact265 («conditional_rule.open-extension-first-countable» (X := (sp15)))
private theorem fact342 : ¬(SecondCountableTopology (sp5)) :=
  propLogic23 _ _ fact266 («conditional_rule.open-extension-second-countable» (X := (sp15)))
private theorem fact343 : ¬(BaireSpace (sp5)) :=
  propLogic23 _ _ fact267 («conditional_rule.open-extension-baire» (X := (sp15)))
private theorem fact344 : T0Space (sp5) :=
  propLogic26 _ _ fact268 («conditional_rule.open-extension-t0» (X := (sp15)))
private theorem fact345 : TopologyByExample.TDSpace (sp26) :=
  propLogic26 _ _ fact269 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition346 : Nonempty (sp50) := by
  have h713 : Nonempty TopologyByExample.PosetTwoZeros := condition318
  let : Nonempty TopologyByExample.PosetTwoZeros := h713
  have h712 : Nonempty (sp50) := inferInstance
  exact h712
private theorem fact347 : ¬(T1Space (sp26)) :=
  have _h714 : Nonempty (sp50) := condition346
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact348 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h717 : Nonempty (sp50) := condition346
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact349 : ¬(T2Space (sp26)) :=
  have _h720 : Nonempty (sp50) := condition346
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact350 : TopologyByExample.DSpace (sp26) :=
  propLogic26 _ _ fact273 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact351 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic26 _ _ fact274 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact352 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic23 _ _ fact275 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact353 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic23 _ _ fact276 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact354 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic23 _ _ fact277 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact355 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic23 _ _ fact278 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact356 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic23 _ _ fact279 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact357 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic23 _ _ fact280 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact358 : CompactSpace (sp26) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact359 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic23 _ _ fact282 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact360 : ¬(PrespectralSpace (sp26)) :=
  propLogic23 _ _ fact283 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact361 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic23 _ _ fact284 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact362 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic23 _ _ fact285 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact363 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h749 : Nonempty (sp50) := condition346
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact364 : ¬(Finite (sp26)) :=
  propLogic23 _ _ fact287 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact365 : Countable (sp26) :=
  propLogic26 _ _ fact288 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact366 : ¬(FirstCountableTopology (sp26)) :=
  propLogic23 _ _ fact289 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact367 : ¬(SecondCountableTopology (sp26)) :=
  propLogic23 _ _ fact290 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact368 : ¬(BaireSpace (sp26)) :=
  propLogic23 _ _ fact291 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact369 : T0Space (sp26) :=
  propLogic26 _ _ fact292 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact370 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact576 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact371 : ¬(T1Space (sp44)) :=
  propLogic20 _ _ _ Shared03.fact933 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact372 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact924 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact373 : ¬(T2Space (sp44)) :=
  propLogic31 _ _ _ Shared00.fact404 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact374 : TopologyByExample.DSpace (sp44) :=
  propLogic58 _ _ _ Shared03.fact588 Shared00.fact393 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact375 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic58 _ _ _ Shared03.fact590 Shared00.fact391 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact376 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact402 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact377 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic31 _ _ _ Shared00.fact370 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact378 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact400 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact379 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact374 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact380 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact373 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact381 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact392 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact382 : ¬(CompactSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact384 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact383 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact372 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact384 : ¬(PrespectralSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact385 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact385 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic58 _ _ _ Shared03.fact1239 Shared00.fact383 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact386 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact398 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact387 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact406 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact388 : ¬(Finite (sp44)) :=
  propLogic31 _ _ _ Shared00.fact394 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact389 : Countable (sp44) :=
  propLogic58 _ _ _ Shared03.fact617 Shared00.fact376 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact390 : ¬(FirstCountableTopology (sp44)) :=
  propLogic31 _ _ _ Shared00.fact397 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact391 : ¬(SecondCountableTopology (sp44)) :=
  propLogic31 _ _ _ Shared00.fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact392 : ¬(BaireSpace (sp44)) :=
  propLogic31 _ _ _ Shared00.fact380 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact393 : T0Space (sp44) :=
  propLogic58 _ _ _ Shared03.fact575 Shared00.fact403 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact394 : TopologyByExample.TDSpace (sp42) :=
  propLogic25 _ _ _ Shared02.fact1001 Shared00.fact592 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp55)))
private theorem fact395 : ¬(T1Space (sp42)) :=
  propLogic21 _ _ _ Shared00.fact594 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp55)))
private theorem fact396 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic21 _ _ _ fact128 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp55)))
private theorem fact397 : ¬(T2Space (sp42)) :=
  propLogic21 _ _ _ fact133 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp55)))
private theorem fact398 : TopologyByExample.DSpace (sp42) :=
  propLogic25 _ _ _ Shared02.fact995 Shared00.fact585 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp55)))
private theorem fact399 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic25 _ _ _ Shared02.fact1009 Shared00.fact595 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp55)))
private theorem fact400 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic21 _ _ _ Shared00.fact591 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp55)))
private theorem fact401 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic21 _ _ _ fact138 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp55)))
private theorem fact402 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic21 _ _ _ fact140 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp55)))
private theorem fact403 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic21 _ _ _ fact142 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp55)))
private theorem fact404 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic21 _ _ _ fact144 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp55)))
private theorem fact405 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic21 _ _ _ Shared00.fact583 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp55)))
private theorem fact406 : ¬(CompactSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact1410 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp55)))
private theorem fact407 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic21 _ _ _ Shared00.fact587 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp55)))
private theorem fact408 : ¬(PrespectralSpace (sp42)) :=
  propLogic21 _ _ _ fact149 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp55)))
private theorem fact409 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic25 _ _ _ Shared00.fact1094 fact151 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp55)))
private theorem fact410 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic21 _ _ _ fact153 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp55)))
private theorem fact411 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic21 _ _ _ fact160 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp55)))
private theorem fact412 : ¬(Finite (sp42)) :=
  propLogic21 _ _ _ fact162 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp55)))
private theorem fact413 : Countable (sp42) :=
  propLogic25 _ _ _ Shared03.fact1377 Shared00.fact584 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp55)))
private theorem fact414 : ¬(FirstCountableTopology (sp42)) :=
  propLogic21 _ _ _ Shared00.fact586 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp55)))
private theorem fact415 : ¬(SecondCountableTopology (sp42)) :=
  propLogic21 _ _ _ Shared00.fact590 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp55)))
private theorem fact416 : ¬(BaireSpace (sp42)) :=
  propLogic21 _ _ _ Shared00.fact581 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp55)))
private theorem fact417 : T0Space (sp42) :=
  propLogic25 _ _ _ Shared03.fact1419 Shared00.fact593 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp55)))
private theorem fact418 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic23 _ _ fact370 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition419 : Nonempty (sp44) := by
  have h863 : Nonempty TopologyByExample.NatTopScottSpace := condition319
  let : Nonempty TopologyByExample.NatTopScottSpace := h863
  have h862 : Nonempty (sp44) := inferInstance
  exact h862
private theorem fact420 : ¬(T1Space (sp21)) :=
  have _h864 : Nonempty (sp44) := condition419
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact421 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h867 : Nonempty (sp44) := condition419
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact422 : ¬(T2Space (sp21)) :=
  have _h870 : Nonempty (sp44) := condition419
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact423 : TopologyByExample.DSpace (sp21) :=
  propLogic26 _ _ fact374 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact424 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic26 _ _ fact375 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact425 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic23 _ _ fact376 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact426 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic23 _ _ fact377 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact427 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic23 _ _ fact378 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact428 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic23 _ _ fact379 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact429 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic23 _ _ fact380 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact430 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic23 _ _ fact381 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact431 : CompactSpace (sp21) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact432 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic23 _ _ fact383 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact433 : ¬(PrespectralSpace (sp21)) :=
  propLogic23 _ _ fact384 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact434 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic26 _ _ fact385 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact435 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic23 _ _ fact386 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact436 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h899 : Nonempty (sp44) := condition419
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact437 : ¬(Finite (sp21)) :=
  propLogic23 _ _ fact388 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact438 : Countable (sp21) :=
  propLogic26 _ _ fact389 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact439 : ¬(FirstCountableTopology (sp21)) :=
  propLogic23 _ _ fact390 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact440 : ¬(SecondCountableTopology (sp21)) :=
  propLogic23 _ _ fact391 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact441 : ¬(BaireSpace (sp21)) :=
  propLogic23 _ _ fact392 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact442 : T0Space (sp21) :=
  propLogic26 _ _ fact393 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact443 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic21 _ _ _ Shared03.fact987 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact444 : ¬(T1Space (sp36)) :=
  propLogic21 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact445 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic21 _ _ _ Shared03.fact980 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact446 : ¬(T2Space (sp36)) :=
  propLogic21 _ _ _ Shared03.fact991 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact447 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic21 _ _ _ Shared03.fact976 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact448 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic21 _ _ _ Shared03.fact992 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact449 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic21 _ _ _ Shared03.fact985 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact450 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
private theorem fact451 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic7 _ _ fact450 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact452 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
private theorem fact453 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact452 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact454 : ¬(TopologyByExample.PSpace TopologyByExample.HalfDisc) :=
  propLogic81 _ _ _ fact451 fact453 (fun _ _ ↦ «conditional_rule.p-space-connected-strongly-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact455 : ¬(AlexandrovDiscrete TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact454 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact456 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic28 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact457 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
private theorem fact458 : IsGδ (Set.diagonal TopologyByExample.HalfDisc) :=
  propLogic7 _ _ fact457 (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.HalfDisc)))
private theorem fact459 : ∀ x : TopologyByExample.HalfDisc, IsGδ ({x} : Set TopologyByExample.HalfDisc) :=
  propLogic6 _ _ fact458 (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact460 : T1Space TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact459 (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact461 : TopologyByExample.TDSpace TopologyByExample.HalfDisc :=
  propLogic7 _ _ fact460 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact462 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc) :=
  propLogic38 _ _ _ fact461 fact455 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact463 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic28 _ _ _ fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact464 : TopologyByExample.StronglyKCSpace TopologyByExample.HalfDisc :=
  propLogic7 _ _ fact457 (fun _ ↦ «conditional_rule.submetrizable-implies-strongly-kc» (X := (TopologyByExample.HalfDisc)))
private theorem fact465 : TopologyByExample.KCSpace TopologyByExample.HalfDisc :=
  propLogic7 _ _ fact464 (fun _ ↦ «conditional_rule.strongly-kc-implies-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact466 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
private theorem fact467 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact466 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
private theorem fact468 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact469 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact468 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact470 : ¬(PrespectralSpace TopologyByExample.HalfDisc) :=
  propLogic4 _ _ _ fact465 fact469 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact471 : ¬(TopologyByExample.BSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact470 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact472 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic28 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact473 : ¬(TopologyByExample.CSpace TopologyByExample.HalfDisc) :=
  propLogic38 _ _ _ fact461 fact455 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact474 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic28 _ _ _ fact473 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact475 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic7 _ _ fact457 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
private theorem fact476 : T25Space TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact475 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
private theorem fact477 : T2Space TopologyByExample.HalfDisc :=
  propLogic7 _ _ fact476 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact478 : TopologyByExample.SoberSpace TopologyByExample.HalfDisc :=
  propLogic7 _ _ fact477 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact479 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic30 _ _ _ fact477 fact467 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact480 : ¬(LocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact479 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact481 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc) :=
  propLogic16 _ _ _ fact478 fact480 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact482 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic28 _ _ _ fact481 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact483 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact452 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact484 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact483 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact485 : ¬(CompactSpace (sp36)) :=
  propLogic28 _ _ _ fact484 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact486 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic28 _ _ _ fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact487 : ¬(PrespectralSpace (sp36)) :=
  propLogic28 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact488 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic21 _ _ _ Shared03.fact970 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact489 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact484 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact490 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic28 _ _ _ fact489 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact491 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic28 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact492 : ¬(Finite TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact484 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact493 : ¬(Finite (sp36)) :=
  propLogic28 _ _ _ fact492 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact494 : Cardinal.mk TopologyByExample.HalfDisc = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.halfDisc
private theorem fact495 : ¬(Cardinal.mk TopologyByExample.HalfDisc < Cardinal.continuum) :=
  propLogic93 _ _ fact494 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact496 : ¬(Countable TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact495 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)))
private theorem fact497 : ¬(Countable (sp36)) :=
  propLogic28 _ _ _ fact496 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact498 : FirstCountableTopology TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.firstCountableTopology
private theorem fact499 : FirstCountableTopology (sp36) :=
  propLogic25 _ _ _ fact498 Shared03.fact979 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact500 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
private theorem fact501 : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic93 _ _ fact500 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact502 : ¬(LindelofSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact501 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.HalfDisc)))
private theorem fact503 : ¬(SecondCountableTopology TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact502 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HalfDisc)))
private theorem fact504 : ¬(SecondCountableTopology (sp36)) :=
  propLogic28 _ _ _ fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact505 : ¬(BaireSpace (sp36)) :=
  propLogic21 _ _ _ Shared03.fact969 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact506 : T0Space TopologyByExample.HalfDisc :=
  propLogic7 _ _ fact460 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact507 : T0Space (sp36) :=
  propLogic25 _ _ _ fact506 Shared03.fact988 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact508 : TopologyByExample.TDSpace (sp49) :=
  propLogic25 _ _ _ fact461 Shared01.fact1152 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact509 : ¬(T1Space (sp49)) :=
  propLogic21 _ _ _ Shared01.fact1155 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact510 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic21 _ _ _ Shared01.fact1141 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact511 : ¬(T2Space (sp49)) :=
  propLogic21 _ _ _ Shared01.fact1157 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact512 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic21 _ _ _ Shared01.fact1133 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact513 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic21 _ _ _ Shared01.fact1158 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact514 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic21 _ _ _ Shared01.fact1150 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact515 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic28 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact516 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic28 _ _ _ fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact517 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic28 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact518 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic28 _ _ _ fact473 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact519 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic28 _ _ _ fact481 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact520 : ¬(CompactSpace (sp49)) :=
  propLogic28 _ _ _ fact484 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact521 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic28 _ _ _ fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact522 : ¬(PrespectralSpace (sp49)) :=
  propLogic28 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact523 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic21 _ _ _ Shared01.fact1127 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact524 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic28 _ _ _ fact489 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact525 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic28 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact526 : ¬(Finite (sp49)) :=
  propLogic28 _ _ _ fact492 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact527 : ¬(Countable (sp49)) :=
  propLogic28 _ _ _ fact496 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact528 : FirstCountableTopology (sp49) :=
  propLogic25 _ _ _ fact498 Shared01.fact1139 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact529 : ¬(SecondCountableTopology (sp49)) :=
  propLogic28 _ _ _ fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact530 : ¬(BaireSpace (sp49)) :=
  propLogic21 _ _ _ Shared01.fact1124 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact531 : T0Space (sp49) :=
  propLogic25 _ _ _ fact506 Shared01.fact1153 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact532 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic21 _ _ _ Shared03.fact1456 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact533 : ¬(T1Space (sp16)) :=
  propLogic21 _ _ _ Shared00.fact830 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact534 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic21 _ _ _ Shared00.fact823 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact535 : ¬(T2Space (sp16)) :=
  propLogic21 _ _ _ Shared00.fact832 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : TopologyByExample.DSpace TopologyByExample.HalfDisc :=
  propLogic7 _ _ fact460 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact537 : TopologyByExample.DSpace (sp65) :=
  propLogic33 _ _ _ fact536 Shared03.fact90 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact538 : TopologyByExample.DSpace (sp16) :=
  propLogic25 _ _ _ fact537 Shared03.fact1443 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact539 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic21 _ _ _ Shared03.fact1460 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact540 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic21 _ _ _ Shared03.fact1454 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact541 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic21 _ _ _ Shared00.fact808 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact542 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic21 _ _ _ Shared00.fact825 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact543 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic21 _ _ _ Shared00.fact809 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact544 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic21 _ _ _ Shared00.fact811 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition545 : Nonempty TopologyByExample.HalfDisc := by
  have h1105 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h1105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition546 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1107 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1107
private theorem fact547 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h1106 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h1108 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic28 _ _ _ fact481 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact548 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic28 _ _ _ fact547 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact549 : ¬(CompactSpace (sp65)) :=
  have _h1113 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h1114 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic28 _ _ _ fact484 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact550 : ¬(CompactSpace (sp16)) :=
  propLogic28 _ _ _ fact549 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact551 : ¬(LocallyCompactSpace (sp65)) :=
  have _h1119 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h1120 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic113 _ _ _ fact480 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact552 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic28 _ _ _ fact551 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact553 : ¬(PrespectralSpace (sp65)) :=
  have _h1125 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h1126 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic28 _ _ _ fact470 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact554 : ¬(PrespectralSpace (sp16)) :=
  propLogic28 _ _ _ fact553 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact555 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  have _h1131 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h1132 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic97 _ _ _ _ _ Shared03.fact54 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact556 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic28 _ _ _ fact555 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact557 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h1137 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h1138 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic21 _ _ _ Shared03.fact716 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact558 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic28 _ _ _ fact557 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact559 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic21 _ _ _ Shared00.fact836 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact560 : ¬(Finite (sp16)) :=
  propLogic21 _ _ _ Shared00.fact820 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact561 : ¬(Countable (sp65)) :=
  have _h1147 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h1148 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic21 _ _ _ Shared03.fact702 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact562 : ¬(Countable (sp16)) :=
  propLogic28 _ _ _ fact561 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact563 : FirstCountableTopology (sp65) :=
  propLogic33 _ _ _ fact498 Shared03.fact711 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact564 : FirstCountableTopology (sp16) :=
  propLogic25 _ _ _ fact563 Shared03.fact1446 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact565 : ¬(SecondCountableTopology (sp65)) :=
  have _h1157 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic17 _ _ fact503 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact566 : ¬(SecondCountableTopology (sp16)) :=
  propLogic28 _ _ _ fact565 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact567 : ¬(BaireSpace (sp16)) :=
  propLogic21 _ _ _ Shared00.fact810 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact568 : T0Space (sp65) :=
  propLogic33 _ _ _ fact506 Shared03.fact131 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact569 : T0Space (sp16) :=
  propLogic25 _ _ _ fact568 Shared03.fact1458 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact570 : TopologyByExample.TDSpace (sp41) :=
  propLogic63 _ _ _ fact461 Shared03.fact762 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact571 : ¬(T1Space (sp41)) :=
  propLogic62 _ _ _ Shared03.fact764 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact572 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic62 _ _ _ Shared03.fact755 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact573 : ¬(T2Space (sp41)) :=
  propLogic62 _ _ _ Shared03.fact766 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact574 : TopologyByExample.DSpace (sp41) :=
  propLogic63 _ _ _ fact536 Shared03.fact748 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact575 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic62 _ _ _ Shared03.fact767 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact576 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic62 _ _ _ Shared03.fact761 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact577 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic82 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact578 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic82 _ _ _ fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact579 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic82 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact580 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic82 _ _ _ fact473 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact581 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic82 _ _ _ fact481 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact582 : ¬(CompactSpace (sp41)) :=
  propLogic82 _ _ _ fact484 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact583 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic82 _ _ _ fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact584 : ¬(PrespectralSpace (sp41)) :=
  propLogic82 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact585 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic62 _ _ _ Shared03.fact744 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact586 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic82 _ _ _ fact489 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact587 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic82 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact588 : ¬(Finite (sp41)) :=
  propLogic82 _ _ _ fact492 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact589 : ¬(Countable (sp41)) :=
  propLogic82 _ _ _ fact496 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact590 : FirstCountableTopology (sp41) :=
  propLogic63 _ _ _ fact498 Shared03.fact753 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact591 : ¬(SecondCountableTopology (sp41)) :=
  propLogic82 _ _ _ fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact592 : ¬(BaireSpace (sp41)) :=
  propLogic62 _ _ _ Shared03.fact742 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact593 : T0Space (sp41) :=
  propLogic63 _ _ _ fact506 Shared03.fact763 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact594 : TopologyByExample.TDSpace (sp52) :=
  propLogic63 _ _ _ fact461 Shared03.fact725 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact595 : T1Space (sp52) :=
  propLogic63 _ _ _ fact460 Shared03.fact728 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact596 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic62 _ _ _ Shared03.fact714 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact597 : ¬(T2Space (sp52)) :=
  propLogic62 _ _ _ Shared03.fact730 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact598 : TopologyByExample.DSpace (sp52) :=
  propLogic63 _ _ _ fact536 Shared03.fact705 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact599 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic62 _ _ _ Shared03.fact731 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact600 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic62 _ _ _ Shared03.fact723 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact601 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic82 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact602 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic82 _ _ _ fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact603 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic82 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact604 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic82 _ _ _ fact473 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact605 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic82 _ _ _ fact481 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact606 : ¬(CompactSpace (sp52)) :=
  propLogic82 _ _ _ fact484 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact607 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic82 _ _ _ fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact608 : ¬(PrespectralSpace (sp52)) :=
  propLogic82 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact609 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic62 _ _ _ Shared03.fact692 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact610 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic82 _ _ _ fact489 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact611 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic82 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact612 : ¬(Finite (sp52)) :=
  propLogic82 _ _ _ fact492 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact613 : ¬(Countable (sp52)) :=
  propLogic82 _ _ _ fact496 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact614 : FirstCountableTopology (sp52) :=
  propLogic63 _ _ _ fact498 Shared03.fact712 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact615 : ¬(SecondCountableTopology (sp52)) :=
  propLogic82 _ _ _ fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact616 : ¬(BaireSpace (sp52)) :=
  propLogic62 _ _ _ Shared03.fact690 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact617 : T0Space (sp52) :=
  propLogic63 _ _ _ fact506 Shared03.fact727 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact618 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic23 _ _ fact443 («conditional_rule.open-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition619 : Nonempty (sp36) := by
  have h1266 : Nonempty TopologyByExample.HalfDisc := condition545
  let : Nonempty TopologyByExample.HalfDisc := h1266
  have h1265 : Nonempty (sp36) := inferInstance
  exact h1265
private theorem fact620 : ¬(T1Space (sp14)) :=
  have _h1267 : Nonempty (sp36) := condition619
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp36)))
private theorem fact621 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h1270 : Nonempty (sp36) := condition619
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp36)))
private theorem fact622 : ¬(T2Space (sp14)) :=
  have _h1273 : Nonempty (sp36) := condition619
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp36)))
private theorem fact623 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic23 _ _ fact447 («conditional_rule.open-extension-d-space» (X := (sp36)))
private theorem fact624 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic23 _ _ fact448 («conditional_rule.open-extension-well-filtered» (X := (sp36)))
private theorem fact625 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic23 _ _ fact449 («conditional_rule.open-extension-sober» (X := (sp36)))
private theorem fact626 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic23 _ _ fact456 («conditional_rule.open-extension-alexandrov» (X := (sp36)))
private theorem fact627 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic23 _ _ fact463 («conditional_rule.open-extension-scott» (X := (sp36)))
private theorem fact628 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic23 _ _ fact472 («conditional_rule.open-extension-b-space» (X := (sp36)))
private theorem fact629 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic23 _ _ fact474 («conditional_rule.open-extension-c-space» (X := (sp36)))
private theorem fact630 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic23 _ _ fact482 («conditional_rule.open-extension-core-compact» (X := (sp36)))
private theorem fact631 : CompactSpace (sp14) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp36)))
private theorem fact632 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic23 _ _ fact486 («conditional_rule.open-extension-locally-compact» (X := (sp36)))
private theorem fact633 : ¬(PrespectralSpace (sp14)) :=
  propLogic23 _ _ fact487 («conditional_rule.open-extension-compact-open-basis» (X := (sp36)))
private theorem fact634 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic23 _ _ fact488 («conditional_rule.open-extension-coherent» (X := (sp36)))
private theorem fact635 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic23 _ _ fact490 («conditional_rule.open-extension-noetherian» (X := (sp36)))
private theorem fact636 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h1302 : Nonempty (sp36) := condition619
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact637 : ¬(Finite (sp14)) :=
  propLogic23 _ _ fact493 («conditional_rule.open-extension-finite» (X := (sp36)))
private theorem fact638 : ¬(Countable (sp14)) :=
  propLogic23 _ _ fact497 («conditional_rule.open-extension-countable» (X := (sp36)))
private theorem fact639 : FirstCountableTopology (sp14) :=
  propLogic26 _ _ fact499 («conditional_rule.open-extension-first-countable» (X := (sp36)))
private theorem fact640 : ¬(SecondCountableTopology (sp14)) :=
  propLogic23 _ _ fact504 («conditional_rule.open-extension-second-countable» (X := (sp36)))
private theorem fact641 : ¬(BaireSpace (sp14)) :=
  propLogic23 _ _ fact505 («conditional_rule.open-extension-baire» (X := (sp36)))
private theorem fact642 : T0Space (sp14) :=
  propLogic26 _ _ fact507 («conditional_rule.open-extension-t0» (X := (sp36)))
private theorem fact643 : TopologyByExample.TDSpace (sp25) :=
  propLogic26 _ _ fact508 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition644 : Nonempty (sp49) := by
  have h1320 : Nonempty TopologyByExample.HalfDisc := condition545
  let : Nonempty TopologyByExample.HalfDisc := h1320
  have h1319 : Nonempty (sp49) := inferInstance
  exact h1319
private theorem fact645 : ¬(T1Space (sp25)) :=
  have _h1321 : Nonempty (sp49) := condition644
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact646 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h1324 : Nonempty (sp49) := condition644
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact647 : ¬(T2Space (sp25)) :=
  have _h1327 : Nonempty (sp49) := condition644
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact648 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic23 _ _ fact512 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact649 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic23 _ _ fact513 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact650 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic23 _ _ fact514 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact651 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic23 _ _ fact515 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact652 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic23 _ _ fact516 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact653 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic23 _ _ fact517 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact654 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic23 _ _ fact518 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact655 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic23 _ _ fact519 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact656 : CompactSpace (sp25) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact657 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic23 _ _ fact521 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact658 : ¬(PrespectralSpace (sp25)) :=
  propLogic23 _ _ fact522 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact659 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic23 _ _ fact523 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic23 _ _ fact524 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact661 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h1356 : Nonempty (sp49) := condition644
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact662 : ¬(Finite (sp25)) :=
  propLogic23 _ _ fact526 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact663 : ¬(Countable (sp25)) :=
  propLogic23 _ _ fact527 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact664 : FirstCountableTopology (sp25) :=
  propLogic26 _ _ fact528 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact665 : ¬(SecondCountableTopology (sp25)) :=
  propLogic23 _ _ fact529 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact666 : ¬(BaireSpace (sp25)) :=
  propLogic23 _ _ fact530 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact667 : T0Space (sp25) :=
  propLogic26 _ _ fact531 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact668 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic23 _ _ fact532 («conditional_rule.open-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition669 : Nonempty (sp65) := by
  have h1375 : Nonempty TopologyByExample.HalfDisc := condition545
  let : Nonempty TopologyByExample.HalfDisc := h1375
  have h1376 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1376
  have h1374 : Nonempty (sp65) := inferInstance
  exact h1374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition670 : Nonempty (sp16) := by
  have h1377 : Nonempty (sp65) := condition669
  let : Nonempty (sp65) := h1377
  have h1373 : Nonempty (sp16) := inferInstance
  exact h1373
private theorem fact671 : ¬(T1Space (sp6)) :=
  have _h1378 : Nonempty (sp16) := condition670
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp16)))
private theorem fact672 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h1381 : Nonempty (sp16) := condition670
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp16)))
private theorem fact673 : ¬(T2Space (sp6)) :=
  have _h1384 : Nonempty (sp16) := condition670
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp16)))
private theorem fact674 : TopologyByExample.DSpace (sp6) :=
  propLogic26 _ _ fact538 («conditional_rule.open-extension-d-space» (X := (sp16)))
private theorem fact675 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic23 _ _ fact539 («conditional_rule.open-extension-well-filtered» (X := (sp16)))
private theorem fact676 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic23 _ _ fact540 («conditional_rule.open-extension-sober» (X := (sp16)))
private theorem fact677 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic23 _ _ fact541 («conditional_rule.open-extension-alexandrov» (X := (sp16)))
private theorem fact678 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic23 _ _ fact542 («conditional_rule.open-extension-scott» (X := (sp16)))
private theorem fact679 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic23 _ _ fact543 («conditional_rule.open-extension-b-space» (X := (sp16)))
private theorem fact680 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic23 _ _ fact544 («conditional_rule.open-extension-c-space» (X := (sp16)))
private theorem fact681 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic23 _ _ fact548 («conditional_rule.open-extension-core-compact» (X := (sp16)))
private theorem fact682 : CompactSpace (sp6) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp16)))
private theorem fact683 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic23 _ _ fact552 («conditional_rule.open-extension-locally-compact» (X := (sp16)))
private theorem fact684 : ¬(PrespectralSpace (sp6)) :=
  propLogic23 _ _ fact554 («conditional_rule.open-extension-compact-open-basis» (X := (sp16)))
private theorem fact685 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic23 _ _ fact556 («conditional_rule.open-extension-coherent» (X := (sp16)))
private theorem fact686 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic23 _ _ fact558 («conditional_rule.open-extension-noetherian» (X := (sp16)))
private theorem fact687 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h1413 : Nonempty (sp16) := condition670
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact688 : ¬(Finite (sp6)) :=
  propLogic23 _ _ fact560 («conditional_rule.open-extension-finite» (X := (sp16)))
private theorem fact689 : ¬(Countable (sp6)) :=
  propLogic23 _ _ fact562 («conditional_rule.open-extension-countable» (X := (sp16)))
private theorem fact690 : FirstCountableTopology (sp6) :=
  propLogic26 _ _ fact564 («conditional_rule.open-extension-first-countable» (X := (sp16)))
private theorem fact691 : ¬(SecondCountableTopology (sp6)) :=
  propLogic23 _ _ fact566 («conditional_rule.open-extension-second-countable» (X := (sp16)))
private theorem fact692 : ¬(BaireSpace (sp6)) :=
  propLogic23 _ _ fact567 («conditional_rule.open-extension-baire» (X := (sp16)))
private theorem fact693 : T0Space (sp6) :=
  propLogic26 _ _ fact569 («conditional_rule.open-extension-t0» (X := (sp16)))
private theorem fact694 : TopologyByExample.TDSpace (sp28) :=
  propLogic26 _ _ fact594 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition695 : Nonempty (sp52) := by
  have h1431 : Nonempty TopologyByExample.HalfDisc := condition545
  let : Nonempty TopologyByExample.HalfDisc := h1431
  have h1430 : Nonempty (sp52) := inferInstance
  exact h1430
private theorem fact696 : ¬(T1Space (sp28)) :=
  have _h1432 : Nonempty (sp52) := condition695
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact697 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h1435 : Nonempty (sp52) := condition695
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact698 : ¬(T2Space (sp28)) :=
  have _h1438 : Nonempty (sp52) := condition695
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact699 : TopologyByExample.DSpace (sp28) :=
  propLogic26 _ _ fact598 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact700 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic23 _ _ fact599 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact701 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic23 _ _ fact600 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact702 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic23 _ _ fact601 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact703 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic23 _ _ fact602 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact704 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic23 _ _ fact603 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact705 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic23 _ _ fact604 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact706 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic23 _ _ fact605 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact707 : CompactSpace (sp28) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact708 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic23 _ _ fact607 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact709 : ¬(PrespectralSpace (sp28)) :=
  propLogic23 _ _ fact608 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact710 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic23 _ _ fact609 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact711 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic23 _ _ fact610 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact712 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h1467 : Nonempty (sp52) := condition695
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact713 : ¬(Finite (sp28)) :=
  propLogic23 _ _ fact612 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact714 : ¬(Countable (sp28)) :=
  propLogic23 _ _ fact613 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact715 : FirstCountableTopology (sp28) :=
  propLogic26 _ _ fact614 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact716 : ¬(SecondCountableTopology (sp28)) :=
  propLogic23 _ _ fact615 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact717 : ¬(BaireSpace (sp28)) :=
  propLogic23 _ _ fact616 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact718 : T0Space (sp28) :=
  propLogic26 _ _ fact617 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact719 : ¬(TopologyByExample.TDSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact986 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact720 : ¬(T1Space (sp68)) :=
  propLogic31 _ _ _ Shared03.fact989 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact721 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic31 _ _ _ Shared00.fact1122 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact722 : ¬(T2Space (sp68)) :=
  propLogic31 _ _ _ Shared00.fact1126 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact723 : ¬(TopologyByExample.DSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact975 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact724 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact983 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact725 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact984 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact726 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic20 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact727 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic20 _ _ _ fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact728 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic20 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact729 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic20 _ _ _ fact473 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact730 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic20 _ _ _ fact481 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact731 : ¬(CompactSpace (sp68)) :=
  propLogic20 _ _ _ fact484 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact732 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic20 _ _ _ fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact733 : ¬(PrespectralSpace (sp68)) :=
  propLogic20 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact734 : TopologyByExample.CoherentSpace TopologyByExample.HalfDisc :=
  propLogic7 _ _ fact465 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact735 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic58 _ _ _ fact734 Shared02.fact1368 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact736 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic20 _ _ _ fact489 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact737 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic20 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact738 : ¬(Finite (sp68)) :=
  propLogic20 _ _ _ fact492 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact739 : ¬(Countable (sp68)) :=
  propLogic20 _ _ _ fact496 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact740 : FirstCountableTopology (sp68) :=
  propLogic58 _ _ _ fact498 Shared03.fact978 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact741 : ¬(SecondCountableTopology (sp68)) :=
  propLogic20 _ _ _ fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact742 : ¬(BaireSpace (sp68)) :=
  propLogic31 _ _ _ Shared03.fact967 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact743 : T0Space (sp68) :=
  propLogic58 _ _ _ fact506 Shared03.fact982 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact744 : TopologyByExample.TDSpace (sp69) :=
  propLogic58 _ _ _ fact461 Shared03.fact809 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact745 : ¬(T1Space (sp69)) :=
  propLogic31 _ _ _ Shared03.fact812 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact746 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic31 _ _ _ Shared03.fact1025 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact747 : ¬(T2Space (sp69)) :=
  propLogic31 _ _ _ Shared03.fact1041 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact748 : ¬(TopologyByExample.DSpace (sp69)) :=
  propLogic31 _ _ _ Shared03.fact796 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact749 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic31 _ _ _ Shared03.fact1034 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact750 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic31 _ _ _ Shared03.fact1035 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact751 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic20 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact752 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic20 _ _ _ fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact753 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic20 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact754 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic20 _ _ _ fact473 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact755 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic20 _ _ _ fact481 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact756 : ¬(CompactSpace (sp69)) :=
  propLogic20 _ _ _ fact484 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact757 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic20 _ _ _ fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact758 : ¬(PrespectralSpace (sp69)) :=
  propLogic20 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact759 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic58 _ _ _ fact734 Shared03.fact1240 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact760 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic20 _ _ _ fact489 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact761 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic20 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact762 : ¬(Finite (sp69)) :=
  propLogic20 _ _ _ fact492 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact763 : ¬(Countable (sp69)) :=
  propLogic20 _ _ _ fact496 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact764 : FirstCountableTopology (sp69) :=
  propLogic58 _ _ _ fact498 Shared03.fact1023 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact765 : ¬(SecondCountableTopology (sp69)) :=
  propLogic20 _ _ _ fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact766 : ¬(BaireSpace (sp69)) :=
  propLogic31 _ _ _ Shared03.fact777 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact767 : T0Space (sp69) :=
  propLogic58 _ _ _ fact506 Shared03.fact808 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact768 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic62 _ _ _ Shared03.fact1456 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact769 : ¬(T1Space (sp56)) :=
  propLogic62 _ _ _ Shared00.fact830 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact770 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic62 _ _ _ Shared00.fact823 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact771 : ¬(T2Space (sp56)) :=
  propLogic62 _ _ _ Shared00.fact832 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact772 : TopologyByExample.DSpace (sp56) :=
  propLogic63 _ _ _ fact536 Shared03.fact1443 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact773 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic62 _ _ _ Shared03.fact1460 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact774 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic62 _ _ _ Shared03.fact1454 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact775 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic82 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact776 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic82 _ _ _ fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact777 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic82 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact778 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic82 _ _ _ fact473 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact779 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic82 _ _ _ fact481 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact780 : ¬(CompactSpace (sp56)) :=
  propLogic82 _ _ _ fact484 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact781 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic82 _ _ _ fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : ¬(PrespectralSpace (sp56)) :=
  propLogic82 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact783 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic63 _ _ _ fact734 Shared03.fact1436 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic82 _ _ _ fact489 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact785 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic82 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact786 : ¬(Finite (sp56)) :=
  propLogic82 _ _ _ fact492 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact787 : ¬(Countable (sp56)) :=
  propLogic82 _ _ _ fact496 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact788 : FirstCountableTopology (sp56) :=
  propLogic63 _ _ _ fact498 Shared03.fact1446 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact789 : ¬(SecondCountableTopology (sp56)) :=
  propLogic82 _ _ _ fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact790 : ¬(BaireSpace (sp56)) :=
  propLogic62 _ _ _ Shared00.fact810 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact791 : T0Space (sp56) :=
  propLogic63 _ _ _ fact506 Shared03.fact1458 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact792 : TopologyByExample.TDSpace (sp59) :=
  propLogic58 _ _ _ fact461 Shared00.fact574 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact793 : ¬(T1Space (sp59)) :=
  propLogic31 _ _ _ Shared00.fact577 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact794 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic31 _ _ _ Shared00.fact567 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact795 : ¬(T2Space (sp59)) :=
  propLogic31 _ _ _ Shared00.fact578 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact796 : TopologyByExample.DSpace (sp59) :=
  propLogic58 _ _ _ fact536 Shared00.fact559 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact797 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic31 _ _ _ Shared00.fact579 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact798 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic31 _ _ _ Shared00.fact573 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact799 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic20 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact800 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic20 _ _ _ fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact801 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic20 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact802 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic20 _ _ _ fact473 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact803 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic20 _ _ _ fact481 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact804 : ¬(CompactSpace (sp59)) :=
  propLogic20 _ _ _ fact484 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact805 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic20 _ _ _ fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact806 : ¬(PrespectralSpace (sp59)) :=
  propLogic20 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact807 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic58 _ _ _ fact734 Shared00.fact552 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact808 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic20 _ _ _ fact489 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact809 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic20 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact810 : ¬(Finite (sp59)) :=
  propLogic20 _ _ _ fact492 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact811 : ¬(Countable (sp59)) :=
  propLogic20 _ _ _ fact496 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact812 : FirstCountableTopology (sp59) :=
  propLogic58 _ _ _ fact498 Shared00.fact566 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact813 : ¬(SecondCountableTopology (sp59)) :=
  propLogic20 _ _ _ fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact814 : ¬(BaireSpace (sp59)) :=
  propLogic31 _ _ _ Shared00.fact548 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact815 : T0Space (sp59) :=
  propLogic58 _ _ _ fact506 Shared00.fact576 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact816 : TopologyByExample.TDSpace (sp73) :=
  propLogic25 _ _ _ fact461 Shared03.fact724 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact817 : T1Space (sp73) :=
  propLogic25 _ _ _ fact460 Shared03.fact686 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact818 : ¬(TopologyByExample.KCSpace (sp73)) :=
  propLogic21 _ _ _ Shared03.fact754 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact819 : ¬(T2Space (sp73)) :=
  propLogic21 _ _ _ Shared03.fact765 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact820 : TopologyByExample.DSpace (sp73) :=
  propLogic25 _ _ _ fact536 Shared03.fact704 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact821 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  propLogic21 _ _ _ Shared03.fact721 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact822 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic21 _ _ _ Shared03.fact722 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact823 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic21 _ _ _ Shared03.fact736 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact824 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic21 _ _ _ Shared03.fact758 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact825 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic21 _ _ _ Shared03.fact740 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact826 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic21 _ _ _ Shared03.fact739 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact827 : ¬(TopologyByExample.CoreCompactSpace (sp73)) :=
  propLogic28 _ _ _ fact481 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact828 : ¬(CompactSpace (sp73)) :=
  propLogic28 _ _ _ fact484 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact829 : ¬(LocallyCompactSpace (sp73)) :=
  propLogic28 _ _ _ fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact830 : ¬(PrespectralSpace (sp73)) :=
  propLogic28 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact831 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic25 _ _ _ fact734 Shared03.fact1192 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact832 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic28 _ _ _ fact489 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact833 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic21 _ _ _ Shared03.fact769 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact834 : ¬(Finite (sp73)) :=
  propLogic21 _ _ _ Shared03.fact751 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact835 : ¬(Countable (sp73)) :=
  propLogic28 _ _ _ fact496 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact836 : FirstCountableTopology (sp73) :=
  propLogic25 _ _ _ fact498 Shared03.fact709 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact837 : ¬(SecondCountableTopology (sp73)) :=
  propLogic28 _ _ _ fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact838 : ¬(BaireSpace (sp73)) :=
  propLogic21 _ _ _ Shared03.fact689 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact839 : T0Space (sp73) :=
  propLogic25 _ _ _ fact506 Shared03.fact726 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact840 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic23 _ _ fact719 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition841 : Nonempty (sp68) := by
  have h1727 : Nonempty TopologyByExample.HalfDisc := condition545
  let : Nonempty TopologyByExample.HalfDisc := h1727
  have h1726 : Nonempty (sp68) := inferInstance
  exact h1726
private theorem fact842 : ¬(T1Space (sp48)) :=
  have _h1728 : Nonempty (sp68) := condition841
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact843 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h1731 : Nonempty (sp68) := condition841
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact844 : ¬(T2Space (sp48)) :=
  have _h1734 : Nonempty (sp68) := condition841
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact845 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic23 _ _ fact723 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact846 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic23 _ _ fact724 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact847 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic23 _ _ fact725 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact848 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic23 _ _ fact726 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact849 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic23 _ _ fact727 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact850 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic23 _ _ fact728 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact851 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic23 _ _ fact729 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact852 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic23 _ _ fact730 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact853 : CompactSpace (sp48) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact854 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic23 _ _ fact732 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact855 : ¬(PrespectralSpace (sp48)) :=
  propLogic23 _ _ fact733 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact856 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic26 _ _ fact735 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact857 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic23 _ _ fact736 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact858 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1763 : Nonempty (sp68) := condition841
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact859 : ¬(Finite (sp48)) :=
  propLogic23 _ _ fact738 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact860 : ¬(Countable (sp48)) :=
  propLogic23 _ _ fact739 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact861 : FirstCountableTopology (sp48) :=
  propLogic26 _ _ fact740 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact862 : ¬(SecondCountableTopology (sp48)) :=
  propLogic23 _ _ fact741 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact863 : ¬(BaireSpace (sp48)) :=
  propLogic23 _ _ fact742 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact864 : T0Space (sp48) :=
  propLogic26 _ _ fact743 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact865 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic23 _ _ fact768 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition866 : Nonempty (sp56) := by
  have h1781 : Nonempty TopologyByExample.HalfDisc := condition545
  let : Nonempty TopologyByExample.HalfDisc := h1781
  have h1780 : Nonempty (sp56) := inferInstance
  exact h1780
private theorem fact867 : ¬(T1Space (sp33)) :=
  have _h1782 : Nonempty (sp56) := condition866
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact868 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1785 : Nonempty (sp56) := condition866
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact869 : ¬(T2Space (sp33)) :=
  have _h1788 : Nonempty (sp56) := condition866
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact870 : TopologyByExample.DSpace (sp33) :=
  propLogic26 _ _ fact772 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact871 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic23 _ _ fact773 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact872 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic23 _ _ fact774 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact873 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic23 _ _ fact775 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact874 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic23 _ _ fact776 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact875 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic23 _ _ fact777 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact876 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic23 _ _ fact778 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact877 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic23 _ _ fact779 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact878 : CompactSpace (sp33) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact879 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic23 _ _ fact781 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact880 : ¬(PrespectralSpace (sp33)) :=
  propLogic23 _ _ fact782 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact881 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic26 _ _ fact783 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact882 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic23 _ _ fact784 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact883 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h1817 : Nonempty (sp56) := condition866
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact884 : ¬(Finite (sp33)) :=
  propLogic23 _ _ fact786 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact885 : ¬(Countable (sp33)) :=
  propLogic23 _ _ fact787 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact886 : FirstCountableTopology (sp33) :=
  propLogic26 _ _ fact788 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact887 : ¬(SecondCountableTopology (sp33)) :=
  propLogic23 _ _ fact789 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact888 : ¬(BaireSpace (sp33)) :=
  propLogic23 _ _ fact790 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact889 : T0Space (sp33) :=
  propLogic26 _ _ fact791 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact890 : TopologyByExample.TDSpace (sp60) :=
  propLogic26 _ _ fact816 («conditional_rule.open-extension-t-d» (X := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition891 : Nonempty (sp73) := by
  have h1835 : Nonempty TopologyByExample.HalfDisc := condition545
  let : Nonempty TopologyByExample.HalfDisc := h1835
  have h1834 : Nonempty (sp73) := inferInstance
  exact h1834
private theorem fact892 : ¬(T1Space (sp60)) :=
  have _h1836 : Nonempty (sp73) := condition891
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp73)))
private theorem fact893 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1839 : Nonempty (sp73) := condition891
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp73)))
private theorem fact894 : ¬(T2Space (sp60)) :=
  have _h1842 : Nonempty (sp73) := condition891
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp73)))
private theorem fact895 : TopologyByExample.DSpace (sp60) :=
  propLogic26 _ _ fact820 («conditional_rule.open-extension-d-space» (X := (sp73)))
private theorem fact896 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic23 _ _ fact821 («conditional_rule.open-extension-well-filtered» (X := (sp73)))
private theorem fact897 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic23 _ _ fact822 («conditional_rule.open-extension-sober» (X := (sp73)))
private theorem fact898 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic23 _ _ fact823 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact899 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic23 _ _ fact824 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact900 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic23 _ _ fact825 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact901 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic23 _ _ fact826 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact902 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic23 _ _ fact827 («conditional_rule.open-extension-core-compact» (X := (sp73)))
private theorem fact903 : CompactSpace (sp60) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact904 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic23 _ _ fact829 («conditional_rule.open-extension-locally-compact» (X := (sp73)))
private theorem fact905 : ¬(PrespectralSpace (sp60)) :=
  propLogic23 _ _ fact830 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact906 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic26 _ _ fact831 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact907 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic23 _ _ fact832 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact908 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1871 : Nonempty (sp73) := condition891
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact909 : ¬(Finite (sp60)) :=
  propLogic23 _ _ fact834 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact910 : ¬(Countable (sp60)) :=
  propLogic23 _ _ fact835 («conditional_rule.open-extension-countable» (X := (sp73)))
private theorem fact911 : FirstCountableTopology (sp60) :=
  propLogic26 _ _ fact836 («conditional_rule.open-extension-first-countable» (X := (sp73)))
private theorem fact912 : ¬(SecondCountableTopology (sp60)) :=
  propLogic23 _ _ fact837 («conditional_rule.open-extension-second-countable» (X := (sp73)))
private theorem fact913 : ¬(BaireSpace (sp60)) :=
  propLogic23 _ _ fact838 («conditional_rule.open-extension-baire» (X := (sp73)))
private theorem fact914 : T0Space (sp60) :=
  propLogic26 _ _ fact839 («conditional_rule.open-extension-t0» (X := (sp73)))
private theorem fact915 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact916 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic7 _ _ fact915 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact917 : TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic7 _ _ fact916 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact918 : TopologyByExample.TDSpace (sp57) :=
  propLogic24 _ _ _ fact917 Shared03.fact367 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition919 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h1892 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h1892
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition920 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1894 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1894
private theorem fact921 : ¬(T1Space (sp57)) :=
  have _h1893 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  have _h1895 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic31 _ _ _ Shared03.fact368 («conditional_rule.product-t1» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact922 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h1898 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  have _h1899 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic74 _ _ _ Shared03.fact362 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact923 : ¬(T2Space (sp57)) :=
  have _h1902 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  have _h1903 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic31 _ _ _ Shared03.fact369 («conditional_rule.product-t2» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact924 : TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic7 _ _ fact916 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact925 : TopologyByExample.DSpace (sp57) :=
  propLogic24 _ _ _ fact924 Shared03.fact359 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact926 : TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic7 _ _ fact915 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact927 : TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ fact926 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact928 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic24 _ _ _ fact927 Shared03.fact371 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact929 : TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic7 _ _ fact915 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact930 : TopologyByExample.SoberSpace (sp57) :=
  propLogic24 _ _ _ fact929 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact931 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
private theorem fact932 : ¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact931 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact933 : ¬(AlexandrovDiscrete (sp57)) :=
  have _h1922 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  have _h1923 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact932 («conditional_rule.product-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact934 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic38 _ _ _ fact917 fact932 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact935 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have _h1928 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  have _h1929 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic34 _ _ _ _ _ fact934 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact936 : ¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic38 _ _ _ fact917 fact932 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact937 : ¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact936 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact938 : ¬(TopologyByExample.BSpace (sp57)) :=
  have _h1936 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  have _h1937 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact937 («conditional_rule.product-b-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact939 : ¬(TopologyByExample.CSpace (sp57)) :=
  have _h1940 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  have _h1941 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact936 («conditional_rule.product-c-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact940 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact941 : TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic7 _ _ fact940 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact942 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic24 _ _ _ fact941 Shared03.fact357 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact943 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
private theorem fact944 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact943 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact945 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact944 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact946 : ¬(CompactSpace (sp57)) :=
  have _h1952 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  have _h1953 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact945 («conditional_rule.product-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact947 : LocallyCompactSpace (sp57) :=
  propLogic24 _ _ _ fact940 Shared03.fact356 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact948 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact949 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
private theorem fact950 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact949 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact951 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic36 _ _ _ fact948 fact950 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact952 : ¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic4 _ _ _ fact926 fact951 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact953 : ¬(PrespectralSpace (sp57)) :=
  have _h1964 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  have _h1965 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact952 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact954 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  have _h1968 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  have _h1969 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic70 _ _ _ _ _ Shared03.fact353 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact955 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact945 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact956 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  have _h1974 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  have _h1975 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact955 («conditional_rule.product-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact957 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h1978 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  have _h1979 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact951 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact958 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact931 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact959 : ¬(Finite TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact958 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact960 : ¬(Finite (sp57)) :=
  have _h1986 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  have _h1987 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact959 («conditional_rule.product-finite» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact961 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
private theorem fact962 : ¬(Countable TopologyByExample.GillmanJerisonLambda) :=
  propLogic42 _ _ _ fact916 fact961 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact963 : ¬(Countable (sp57)) :=
  have _h1992 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  have _h1993 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact962 («conditional_rule.product-countable» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact964 : ¬(FirstCountableTopology (sp57)) :=
  have _h1996 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic17 _ _ fact931 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact965 : ¬(SecondCountableTopology (sp57)) :=
  have _h1999 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic17 _ _ fact958 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact966 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic6 _ _ fact940 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact967 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic24 _ _ _ fact915 fact966 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact968 : BaireSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic24 _ _ _ fact967 fact966 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact969 : BaireSpace (sp57) :=
  have _h2008 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  have _h2009 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic64 _ _ _ _ _ _ _ fact968 Shared03.fact356 Shared03.fact371 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact970 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic7 _ _ fact916 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact971 : T0Space (sp57) :=
  propLogic24 _ _ _ fact970 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact972 : TopologyByExample.TDSpace (sp64) :=
  propLogic2 _ _ fact917 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact973 : ¬(T1Space (sp64)) :=
  have _h2018 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact974 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2021 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact975 : ¬(T2Space (sp64)) :=
  have _h2024 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact976 : TopologyByExample.DSpace (sp64) :=
  propLogic2 _ _ fact924 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact977 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic2 _ _ fact927 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact978 : TopologyByExample.SoberSpace (sp64) :=
  propLogic2 _ _ fact929 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact979 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic17 _ _ fact932 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact980 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic111 _ _ _ fact934 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact981 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic12 _ _ fact937 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact982 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic12 _ _ fact936 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact983 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic2 _ _ fact941 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact984 : ¬(CompactSpace (sp64)) :=
  propLogic12 _ _ fact945 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact985 : LocallyCompactSpace (sp64) :=
  propLogic2 _ _ fact940 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact986 : ¬(PrespectralSpace (sp64)) :=
  propLogic12 _ _ fact952 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact987 : TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic7 _ _ fact926 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact988 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic2 _ _ fact987 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact989 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic12 _ _ fact955 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact990 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2055 : Nonempty TopologyByExample.GillmanJerisonLambda := condition919
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact991 : ¬(Finite (sp64)) :=
  propLogic12 _ _ fact959 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact992 : ¬(Countable (sp64)) :=
  propLogic12 _ _ fact962 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact993 : ¬(FirstCountableTopology (sp64)) :=
  propLogic12 _ _ fact931 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact994 : ¬(SecondCountableTopology (sp64)) :=
  propLogic12 _ _ fact958 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact995 : BaireSpace (sp64) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact996 : T0Space (sp64) :=
  propLogic2 _ _ fact970 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact997 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic23 _ _ fact245 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact998 : ¬(T1Space (sp3)) :=
  have _h2072 : Nonempty (sp15) := condition321
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact999 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2075 : Nonempty (sp15) := condition321
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1000 : ¬(T2Space (sp3)) :=
  have _h2078 : Nonempty (sp15) := condition321
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1001 : TopologyByExample.DSpace (sp3) :=
  propLogic26 _ _ fact249 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1002 : TopologyByExample.WellFilteredSpace (sp3) :=
  propLogic26 _ _ fact250 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1003 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic23 _ _ fact251 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1004 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic22 _ _ fact252 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1005 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic29 _ _ _ fact253 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1006 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic23 _ _ fact254 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1007 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic23 _ _ fact255 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1008 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic23 _ _ fact256 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1009 : ¬(CompactSpace (sp3)) :=
  propLogic23 _ _ fact257 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1010 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic23 _ _ fact258 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1011 : ¬(PrespectralSpace (sp3)) :=
  propLogic23 _ _ fact259 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1012 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic23 _ _ fact260 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1013 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic23 _ _ fact261 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1014 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2107 : Nonempty (sp15) := condition321
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1015 : ¬(Finite (sp3)) :=
  propLogic23 _ _ fact263 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1016 : Countable (sp3) :=
  propLogic26 _ _ fact264 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1017 : ¬(FirstCountableTopology (sp3)) :=
  propLogic23 _ _ fact265 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1018 : ¬(SecondCountableTopology (sp3)) :=
  propLogic23 _ _ fact266 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1019 : BaireSpace (sp3) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1020 : T0Space (sp3) :=
  propLogic26 _ _ fact268 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1021 : TopologyByExample.TDSpace (sp22) :=
  propLogic26 _ _ fact269 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1022 : ¬(T1Space (sp22)) :=
  have _h2124 : Nonempty (sp50) := condition346
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1023 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2127 : Nonempty (sp50) := condition346
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1024 : ¬(T2Space (sp22)) :=
  have _h2130 : Nonempty (sp50) := condition346
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1025 : TopologyByExample.DSpace (sp22) :=
  propLogic26 _ _ fact273 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1026 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic26 _ _ fact274 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1027 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic23 _ _ fact275 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1028 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic22 _ _ fact276 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1029 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic29 _ _ _ fact277 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1030 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic23 _ _ fact278 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1031 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic23 _ _ fact279 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1032 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic23 _ _ fact280 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1033 : ¬(CompactSpace (sp22)) :=
  propLogic23 _ _ fact281 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1034 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic23 _ _ fact282 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1035 : ¬(PrespectralSpace (sp22)) :=
  propLogic23 _ _ fact283 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1036 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic23 _ _ fact284 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1037 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic23 _ _ fact285 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1038 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2159 : Nonempty (sp50) := condition346
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1039 : ¬(Finite (sp22)) :=
  propLogic23 _ _ fact287 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1040 : Countable (sp22) :=
  propLogic26 _ _ fact288 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1041 : ¬(FirstCountableTopology (sp22)) :=
  propLogic23 _ _ fact289 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1042 : ¬(SecondCountableTopology (sp22)) :=
  propLogic23 _ _ fact290 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1043 : BaireSpace (sp22) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1044 : T0Space (sp22) :=
  propLogic26 _ _ fact292 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1045 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic12 _ _ fact317 («conditional_rule.closed-extension-t-d» (X := (sp5)))
private theorem fact1046 : ¬(T1Space (sp0)) :=
  propLogic3 _ _ fact1045 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1047 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic12 _ _ fact336 («conditional_rule.closed-extension-coherent» (X := (sp5)))
private theorem fact1048 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic3 _ _ fact1047 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1049 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp5)))
private theorem fact1050 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h2186 : Nonempty (sp15) := condition321
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp15)))
private theorem fact1051 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic17 _ _ fact1050 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp5)))
private theorem fact1052 : ¬(T2Space (sp0)) :=
  propLogic41 _ _ _ fact1049 fact1051 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1053 : TopologyByExample.DSpace (sp0) :=
  propLogic2 _ _ fact325 («conditional_rule.closed-extension-d-space» (X := (sp5)))
private theorem fact1054 : TopologyByExample.WellFilteredSpace (sp0) :=
  propLogic2 _ _ fact326 («conditional_rule.closed-extension-well-filtered» (X := (sp5)))
private theorem fact1055 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic12 _ _ fact327 («conditional_rule.closed-extension-sober» (X := (sp5)))
private theorem fact1056 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic17 _ _ fact328 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp5)))
private theorem fact1057 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic111 _ _ _ fact329 («conditional_rule.closed-extension-scott» (X := (sp5)))
private theorem fact1058 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic12 _ _ fact330 («conditional_rule.closed-extension-b-space» (X := (sp5)))
private theorem fact1059 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic12 _ _ fact331 («conditional_rule.closed-extension-c-space» (X := (sp5)))
private theorem fact1060 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic12 _ _ fact332 («conditional_rule.closed-extension-core-compact» (X := (sp5)))
private theorem fact1061 : CompactSpace (sp0) :=
  propLogic2 _ _ fact333 («conditional_rule.closed-extension-compact» (X := (sp5)))
private theorem fact1062 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic12 _ _ fact334 («conditional_rule.closed-extension-locally-compact» (X := (sp5)))
private theorem fact1063 : ¬(PrespectralSpace (sp0)) :=
  propLogic12 _ _ fact335 («conditional_rule.closed-extension-compact-open-basis» (X := (sp5)))
private theorem fact1064 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic12 _ _ fact337 («conditional_rule.closed-extension-noetherian» (X := (sp5)))
private theorem fact1065 : LocallyPathConnectedSpace (sp0) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp5)))
private theorem fact1066 : LocallyConnectedSpace (sp0) :=
  propLogic7 _ _ fact1065 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact1067 : CountablyCompactSpace (sp5) :=
  propLogic5 _ («conditional_rule.open-extension-countably-compact» (X := (sp15)))
private theorem fact1068 : CountablyCompactSpace (sp0) :=
  propLogic2 _ _ fact1067 («conditional_rule.closed-extension-countably-compact» (X := (sp5)))
private theorem fact1069 : ¬(FirstCountableTopology (sp0)) :=
  propLogic12 _ _ fact341 («conditional_rule.closed-extension-first-countable» (X := (sp5)))
private theorem fact1070 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic36 _ _ _ fact1068 fact1069 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp0)))
private theorem fact1071 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic36 _ _ _ fact1066 fact1070 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp0)))
private theorem fact1072 : ¬(Finite (sp0)) :=
  propLogic12 _ _ fact339 («conditional_rule.closed-extension-finite» (X := (sp5)))
private theorem fact1073 : Countable (sp0) :=
  propLogic2 _ _ fact340 («conditional_rule.closed-extension-countable» (X := (sp5)))
private theorem fact1074 : ¬(SecondCountableTopology (sp0)) :=
  propLogic12 _ _ fact342 («conditional_rule.closed-extension-second-countable» (X := (sp5)))
private theorem fact1075 : BaireSpace (sp0) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp5)))
private theorem fact1076 : T0Space (sp0) :=
  propLogic2 _ _ fact344 («conditional_rule.closed-extension-t0» (X := (sp5)))
private theorem fact1077 : TopologyByExample.TDSpace (sp8) :=
  propLogic2 _ _ fact345 («conditional_rule.closed-extension-t-d» (X := (sp26)))
private theorem fact1078 : Countable (sp8) :=
  propLogic2 _ _ fact365 («conditional_rule.closed-extension-countable» (X := (sp26)))
private theorem fact1079 : TopologyByExample.UltraconnectedSpace (sp26) :=
  propLogic5 _ («conditional_rule.open-extension-ultraconnected» (X := (sp50)))
private theorem fact1080 : TopologyByExample.UltraconnectedSpace (sp8) :=
  propLogic2 _ _ fact1079 («conditional_rule.closed-extension-ultraconnected» (X := (sp26)))
private theorem fact1081 : NormalSpace (sp8) :=
  propLogic7 _ _ fact1080 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp8)))
private theorem fact1082 : CountablyCompactSpace (sp26) :=
  propLogic5 _ («conditional_rule.open-extension-countably-compact» (X := (sp50)))
private theorem fact1083 : CountablyCompactSpace (sp8) :=
  propLogic2 _ _ fact1082 («conditional_rule.closed-extension-countably-compact» (X := (sp26)))
private theorem fact1084 : ¬(FirstCountableTopology (sp8)) :=
  propLogic12 _ _ fact366 («conditional_rule.closed-extension-first-countable» (X := (sp26)))
private theorem fact1085 : ¬(PerfectlyNormalSpace (sp8)) :=
  propLogic36 _ _ _ fact1083 fact1084 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp8)))
private theorem fact1086 : ¬(T1Space (sp8)) :=
  propLogic11 _ _ _ _ fact1078 fact1081 fact1085 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp8)))
private theorem fact1087 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic12 _ _ fact361 («conditional_rule.closed-extension-coherent» (X := (sp26)))
private theorem fact1088 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic3 _ _ fact1087 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp8)))
private theorem fact1089 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp26)))
private theorem fact1090 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp26)) :=
  have _h2267 : Nonempty (sp50) := condition346
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp50)))
private theorem fact1091 : ¬(TopologyByExample.ArcConnectedSpace (sp8)) :=
  propLogic17 _ _ fact1090 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp26)))
private theorem fact1092 : ¬(T2Space (sp8)) :=
  propLogic41 _ _ _ fact1089 fact1091 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp8)))
private theorem fact1093 : TopologyByExample.DSpace (sp8) :=
  propLogic2 _ _ fact350 («conditional_rule.closed-extension-d-space» (X := (sp26)))
private theorem fact1094 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic2 _ _ fact351 («conditional_rule.closed-extension-well-filtered» (X := (sp26)))
private theorem fact1095 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic12 _ _ fact352 («conditional_rule.closed-extension-sober» (X := (sp26)))
private theorem fact1096 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic17 _ _ fact353 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp26)))
private theorem fact1097 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic111 _ _ _ fact354 («conditional_rule.closed-extension-scott» (X := (sp26)))
private theorem fact1098 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic12 _ _ fact355 («conditional_rule.closed-extension-b-space» (X := (sp26)))
private theorem fact1099 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic12 _ _ fact356 («conditional_rule.closed-extension-c-space» (X := (sp26)))
private theorem fact1100 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic12 _ _ fact357 («conditional_rule.closed-extension-core-compact» (X := (sp26)))
private theorem fact1101 : CompactSpace (sp8) :=
  propLogic2 _ _ fact358 («conditional_rule.closed-extension-compact» (X := (sp26)))
private theorem fact1102 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic12 _ _ fact359 («conditional_rule.closed-extension-locally-compact» (X := (sp26)))
private theorem fact1103 : ¬(PrespectralSpace (sp8)) :=
  propLogic12 _ _ fact360 («conditional_rule.closed-extension-compact-open-basis» (X := (sp26)))
private theorem fact1104 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic12 _ _ fact362 («conditional_rule.closed-extension-noetherian» (X := (sp26)))
private theorem fact1105 : LocallyPathConnectedSpace (sp8) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp26)))
private theorem fact1106 : LocallyConnectedSpace (sp8) :=
  propLogic7 _ _ fact1105 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp8)))
private theorem fact1107 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic36 _ _ _ fact1106 fact1085 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp8)))
private theorem fact1108 : ¬(Finite (sp8)) :=
  propLogic12 _ _ fact364 («conditional_rule.closed-extension-finite» (X := (sp26)))
private theorem fact1109 : ¬(SecondCountableTopology (sp8)) :=
  propLogic12 _ _ fact367 («conditional_rule.closed-extension-second-countable» (X := (sp26)))
private theorem fact1110 : BaireSpace (sp8) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp26)))
private theorem fact1111 : T0Space (sp8) :=
  propLogic2 _ _ fact369 («conditional_rule.closed-extension-t0» (X := (sp26)))
private theorem fact1112 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic23 _ _ fact370 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1113 : ¬(T1Space (sp17)) :=
  have _h2312 : Nonempty (sp44) := condition419
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1114 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2315 : Nonempty (sp44) := condition419
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1115 : ¬(T2Space (sp17)) :=
  have _h2318 : Nonempty (sp44) := condition419
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1116 : TopologyByExample.DSpace (sp17) :=
  propLogic26 _ _ fact374 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1117 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic26 _ _ fact375 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1118 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic23 _ _ fact376 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1119 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic22 _ _ fact377 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1120 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic29 _ _ _ fact378 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1121 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic23 _ _ fact379 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1122 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic23 _ _ fact380 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1123 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic23 _ _ fact381 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1124 : ¬(CompactSpace (sp17)) :=
  propLogic23 _ _ fact382 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1125 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic23 _ _ fact383 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1126 : ¬(PrespectralSpace (sp17)) :=
  propLogic23 _ _ fact384 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1127 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic26 _ _ fact385 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1128 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic23 _ _ fact386 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1129 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2347 : Nonempty (sp44) := condition419
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1130 : ¬(Finite (sp17)) :=
  propLogic23 _ _ fact388 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1131 : Countable (sp17) :=
  propLogic26 _ _ fact389 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1132 : ¬(FirstCountableTopology (sp17)) :=
  propLogic23 _ _ fact390 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1133 : ¬(SecondCountableTopology (sp17)) :=
  propLogic23 _ _ fact391 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1134 : BaireSpace (sp17) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1135 : T0Space (sp17) :=
  propLogic26 _ _ fact393 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1136 : TopologyByExample.TDSpace (sp53) :=
  propLogic2 _ _ Shared00.fact399 («conditional_rule.closed-extension-t-d» (X := (sp72)))
private theorem fact1137 : TopologyByExample.PathPreconnectedSpace (sp53) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp72)))
private theorem fact1138 : PreconnectedSpace (sp53) :=
  propLogic7 _ _ fact1137 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp53)))
private theorem fact1139 : TopologyByExample.HasIsolatedPoint (sp53) :=
  propLogic5 _ («conditional_rule.closed-extension-isolated-point» (X := (sp72)))
private theorem fact1140 : 3 ≤ Cardinal.mk (sp53) :=
  propLogic129 _ _ _ _ Shared00.fact379 («conditional_rule.closed-extension-small-cardinalities» (X := (sp72)))
private theorem fact1141 : ¬(Subsingleton (sp53)) :=
  propLogic93 _ _ fact1140 (fun h1 ↦ «conditional_rule.at-least-three-points-implies-nontrivial» (X := (sp53)) (h1 := h1))
private theorem fact1142 : ¬(T1Space (sp53)) :=
  propLogic11 _ _ _ _ fact1138 fact1139 fact1141 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp53)))
private theorem fact1143 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp53)) :=
  propLogic3 _ _ fact1142 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp53)))
private theorem fact1144 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic1 _ _ fact1143 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp53)))
private theorem fact1145 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic12 _ _ Shared00.fact402 («conditional_rule.closed-extension-sober» (X := (sp72)))
private theorem fact1146 : ¬(T2Space (sp53)) :=
  propLogic3 _ _ fact1145 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (sp53)))
private theorem fact1147 : TopologyByExample.DSpace (sp53) :=
  propLogic2 _ _ Shared00.fact393 («conditional_rule.closed-extension-d-space» (X := (sp72)))
private theorem fact1148 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic2 _ _ Shared00.fact391 («conditional_rule.closed-extension-well-filtered» (X := (sp72)))
private theorem fact1149 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic17 _ _ Shared00.fact370 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp72)))
private theorem fact1150 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic111 _ _ _ Shared00.fact400 («conditional_rule.closed-extension-scott» (X := (sp72)))
private theorem fact1151 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic12 _ _ Shared00.fact374 («conditional_rule.closed-extension-b-space» (X := (sp72)))
private theorem fact1152 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic12 _ _ Shared00.fact373 («conditional_rule.closed-extension-c-space» (X := (sp72)))
private theorem fact1153 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic12 _ _ Shared00.fact392 («conditional_rule.closed-extension-core-compact» (X := (sp72)))
private theorem fact1154 : ¬(CompactSpace (sp53)) :=
  propLogic12 _ _ Shared00.fact384 («conditional_rule.closed-extension-compact» (X := (sp72)))
private theorem fact1155 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic12 _ _ Shared00.fact372 («conditional_rule.closed-extension-locally-compact» (X := (sp72)))
private theorem fact1156 : ¬(PrespectralSpace (sp53)) :=
  propLogic12 _ _ Shared00.fact385 («conditional_rule.closed-extension-compact-open-basis» (X := (sp72)))
private theorem fact1157 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic2 _ _ Shared00.fact383 («conditional_rule.closed-extension-coherent» (X := (sp72)))
private theorem fact1158 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic12 _ _ Shared00.fact398 («conditional_rule.closed-extension-noetherian» (X := (sp72)))
private theorem fact1159 : ¬(SecondCountableTopology (sp53)) :=
  propLogic12 _ _ Shared00.fact401 («conditional_rule.closed-extension-second-countable» (X := (sp72)))
private theorem fact1160 : ¬(IndiscreteTopology (sp53)) :=
  propLogic1 _ _ fact1159 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp53)))
private theorem fact1161 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic36 _ _ _ fact1138 fact1160 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp53)))
private theorem fact1162 : ¬(Finite (sp53)) :=
  propLogic12 _ _ Shared00.fact394 («conditional_rule.closed-extension-finite» (X := (sp72)))
private theorem fact1163 : Countable (sp53) :=
  propLogic2 _ _ Shared00.fact376 («conditional_rule.closed-extension-countable» (X := (sp72)))
private theorem fact1164 : ¬(FirstCountableTopology (sp53)) :=
  propLogic12 _ _ Shared00.fact397 («conditional_rule.closed-extension-first-countable» (X := (sp72)))
private theorem fact1165 : BaireSpace (sp53) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp72)))
private theorem fact1166 : T0Space (sp53) :=
  propLogic2 _ _ Shared00.fact403 («conditional_rule.closed-extension-t0» (X := (sp72)))
private theorem fact1167 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic12 _ _ fact418 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1168 : ¬(T1Space (sp7)) :=
  propLogic3 _ _ fact1167 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp7)))
private theorem fact1169 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp7)) :=
  propLogic3 _ _ fact1168 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp7)))
private theorem fact1170 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic1 _ _ fact1169 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp7)))
private theorem fact1171 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact1172 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h2436 : Nonempty (sp44) := condition419
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp44)))
private theorem fact1173 : ¬(TopologyByExample.ArcConnectedSpace (sp7)) :=
  propLogic17 _ _ fact1172 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact1174 : ¬(T2Space (sp7)) :=
  propLogic41 _ _ _ fact1171 fact1173 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp7)))
private theorem fact1175 : TopologyByExample.DSpace (sp7) :=
  propLogic2 _ _ fact423 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1176 : TopologyByExample.WellFilteredSpace (sp7) :=
  propLogic2 _ _ fact424 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1177 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic12 _ _ fact425 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1178 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic17 _ _ fact426 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1179 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic111 _ _ _ fact427 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1180 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic12 _ _ fact428 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1181 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic12 _ _ fact429 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1182 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic12 _ _ fact430 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1183 : CompactSpace (sp7) :=
  propLogic2 _ _ fact431 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1184 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic12 _ _ fact432 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1185 : ¬(PrespectralSpace (sp7)) :=
  propLogic12 _ _ fact433 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1186 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic2 _ _ fact434 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1187 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic12 _ _ fact435 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1188 : LocallyPathConnectedSpace (sp7) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp21)))
private theorem fact1189 : LocallyConnectedSpace (sp7) :=
  propLogic7 _ _ fact1188 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp7)))
private theorem fact1190 : CountablyCompactSpace (sp21) :=
  propLogic5 _ («conditional_rule.open-extension-countably-compact» (X := (sp44)))
private theorem fact1191 : CountablyCompactSpace (sp7) :=
  propLogic2 _ _ fact1190 («conditional_rule.closed-extension-countably-compact» (X := (sp21)))
private theorem fact1192 : ¬(FirstCountableTopology (sp7)) :=
  propLogic12 _ _ fact439 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1193 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic36 _ _ _ fact1191 fact1192 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp7)))
private theorem fact1194 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic36 _ _ _ fact1189 fact1193 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp7)))
private theorem fact1195 : ¬(Finite (sp7)) :=
  propLogic12 _ _ fact437 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1196 : Countable (sp7) :=
  propLogic2 _ _ fact438 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1197 : ¬(SecondCountableTopology (sp7)) :=
  propLogic12 _ _ fact440 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1198 : BaireSpace (sp7) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1199 : T0Space (sp7) :=
  propLogic2 _ _ fact442 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1200 : TopologyByExample.TDSpace (sp29) :=
  propLogic2 _ _ Shared00.fact592 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1201 : Countable (sp29) :=
  propLogic2 _ _ Shared00.fact584 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1202 : TopologyByExample.UltraconnectedSpace (sp55) :=
  propLogic5 _ («conditional_rule.open-extension-ultraconnected» (X := (sp72)))
private theorem fact1203 : TopologyByExample.UltraconnectedSpace (sp29) :=
  propLogic2 _ _ fact1202 («conditional_rule.closed-extension-ultraconnected» (X := (sp55)))
private theorem fact1204 : NormalSpace (sp29) :=
  propLogic7 _ _ fact1203 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp29)))
private theorem fact1205 : CountablyCompactSpace (sp55) :=
  propLogic5 _ («conditional_rule.open-extension-countably-compact» (X := (sp72)))
private theorem fact1206 : CountablyCompactSpace (sp29) :=
  propLogic2 _ _ fact1205 («conditional_rule.closed-extension-countably-compact» (X := (sp55)))
private theorem fact1207 : ¬(FirstCountableTopology (sp29)) :=
  propLogic12 _ _ Shared00.fact586 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1208 : ¬(PerfectlyNormalSpace (sp29)) :=
  propLogic36 _ _ _ fact1206 fact1207 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp29)))
private theorem fact1209 : ¬(T1Space (sp29)) :=
  propLogic11 _ _ _ _ fact1201 fact1204 fact1208 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp29)))
private theorem fact1210 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp29)) :=
  propLogic3 _ _ fact1209 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp29)))
private theorem fact1211 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic1 _ _ fact1210 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp29)))
private theorem fact1212 : TopologyByExample.PathPreconnectedSpace (sp29) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp55)))
private theorem fact1213 : TopologyByExample.PathPreconnectedSpace (sp55) :=
  propLogic5 _ («conditional_rule.open-extension-path-connected» (X := (sp72)))
private theorem fact1214 : 3 ≤ Cardinal.mk (sp55) :=
  propLogic129 _ _ _ _ Shared00.fact379 («conditional_rule.open-extension-small-cardinalities» (X := (sp72)))
private theorem fact1215 : ¬(Subsingleton (sp55)) :=
  propLogic93 _ _ fact1214 (fun h1 ↦ «conditional_rule.at-least-three-points-implies-nontrivial» (X := (sp55)) (h1 := h1))
private theorem fact1216 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp55)) :=
  propLogic13 _ _ _ fact1213 fact1215 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (sp55)))
private theorem fact1217 : ¬(TopologyByExample.ArcConnectedSpace (sp29)) :=
  propLogic17 _ _ fact1216 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp55)))
private theorem fact1218 : ¬(T2Space (sp29)) :=
  propLogic41 _ _ _ fact1212 fact1217 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp29)))
private theorem fact1219 : TopologyByExample.DSpace (sp29) :=
  propLogic2 _ _ Shared00.fact585 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1220 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic2 _ _ Shared00.fact595 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1221 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic12 _ _ Shared00.fact591 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1222 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic17 _ _ fact138 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1223 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic111 _ _ _ fact140 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1224 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic12 _ _ fact142 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1225 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic12 _ _ fact144 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1226 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic12 _ _ Shared00.fact583 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1227 : CompactSpace (sp29) :=
  propLogic2 _ _ fact130 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1228 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic12 _ _ Shared00.fact587 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1229 : ¬(PrespectralSpace (sp29)) :=
  propLogic12 _ _ fact149 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1230 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic2 _ _ fact151 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1231 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic12 _ _ fact153 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1232 : LocallyPathConnectedSpace (sp29) :=
  propLogic5 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp55)))
private theorem fact1233 : LocallyConnectedSpace (sp29) :=
  propLogic7 _ _ fact1232 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp29)))
private theorem fact1234 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic36 _ _ _ fact1233 fact1208 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp29)))
private theorem fact1235 : ¬(Finite (sp29)) :=
  propLogic12 _ _ fact162 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1236 : ¬(SecondCountableTopology (sp29)) :=
  propLogic12 _ _ Shared00.fact590 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1237 : BaireSpace (sp29) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1238 : T0Space (sp29) :=
  propLogic2 _ _ Shared00.fact593 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1239 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic23 _ _ fact443 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact1240 : ¬(T1Space (sp13)) :=
  have _h2571 : Nonempty (sp36) := condition619
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1241 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2574 : Nonempty (sp36) := condition619
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1242 : ¬(T2Space (sp13)) :=
  have _h2577 : Nonempty (sp36) := condition619
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1243 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic23 _ _ fact447 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1244 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic23 _ _ fact448 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1245 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic23 _ _ fact449 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1246 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic22 _ _ fact456 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1247 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic29 _ _ _ fact463 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1248 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic23 _ _ fact472 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1249 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic23 _ _ fact474 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1250 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic23 _ _ fact482 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1251 : ¬(CompactSpace (sp13)) :=
  propLogic23 _ _ fact485 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1252 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic23 _ _ fact486 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1253 : ¬(PrespectralSpace (sp13)) :=
  propLogic23 _ _ fact487 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1254 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic23 _ _ fact488 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1255 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic23 _ _ fact490 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1256 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2606 : Nonempty (sp36) := condition619
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1257 : ¬(Finite (sp13)) :=
  propLogic23 _ _ fact493 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1258 : ¬(Countable (sp13)) :=
  propLogic23 _ _ fact497 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1259 : FirstCountableTopology (sp13) :=
  propLogic26 _ _ fact499 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1260 : ¬(SecondCountableTopology (sp13)) :=
  propLogic23 _ _ fact504 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1261 : BaireSpace (sp13) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1262 : T0Space (sp13) :=
  propLogic26 _ _ fact507 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1263 : TopologyByExample.TDSpace (sp32) :=
  propLogic63 _ _ _ fact461 Shared02.fact714 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1264 : ¬(T1Space (sp32)) :=
  propLogic62 _ _ _ Shared02.fact717 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1265 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic62 _ _ _ Shared02.fact702 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1266 : ¬(T2Space (sp32)) :=
  propLogic62 _ _ _ Shared02.fact718 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1267 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic62 _ _ _ Shared02.fact698 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1268 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic62 _ _ _ Shared02.fact719 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1269 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic62 _ _ _ Shared02.fact712 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1270 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic82 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1271 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic82 _ _ _ fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1272 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic82 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1273 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic82 _ _ _ fact473 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1274 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic82 _ _ _ fact481 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1275 : ¬(CompactSpace (sp32)) :=
  propLogic82 _ _ _ fact484 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1276 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic82 _ _ _ fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1277 : ¬(PrespectralSpace (sp32)) :=
  propLogic82 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1278 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic62 _ _ _ Shared02.fact686 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1279 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic82 _ _ _ fact489 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1280 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic82 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1281 : ¬(Finite (sp32)) :=
  propLogic82 _ _ _ fact492 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1282 : ¬(Countable (sp32)) :=
  propLogic82 _ _ _ fact496 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1283 : FirstCountableTopology (sp32) :=
  propLogic63 _ _ _ fact498 Shared02.fact701 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1284 : ¬(SecondCountableTopology (sp32)) :=
  propLogic82 _ _ _ fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1285 : BaireSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.baireSpace
private theorem fact1286 : BaireSpace (sp32) :=
  propLogic63 _ _ _ fact1285 Shared02.fact684 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1287 : T0Space (sp32) :=
  propLogic63 _ _ _ fact506 Shared02.fact715 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1288 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic23 _ _ fact532 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1289 : ¬(T1Space (sp4)) :=
  have _h2671 : Nonempty (sp16) := condition670
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp16)))
private theorem fact1290 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2674 : Nonempty (sp16) := condition670
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp16)))
private theorem fact1291 : ¬(T2Space (sp4)) :=
  have _h2677 : Nonempty (sp16) := condition670
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp16)))
private theorem fact1292 : TopologyByExample.DSpace (sp4) :=
  propLogic26 _ _ fact538 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1293 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic23 _ _ fact539 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1294 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic23 _ _ fact540 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1295 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic22 _ _ fact541 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1296 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic29 _ _ _ fact542 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1297 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic23 _ _ fact543 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1298 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic23 _ _ fact544 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1299 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic23 _ _ fact548 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1300 : ¬(CompactSpace (sp4)) :=
  propLogic23 _ _ fact550 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1301 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic23 _ _ fact552 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1302 : ¬(PrespectralSpace (sp4)) :=
  propLogic23 _ _ fact554 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1303 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic23 _ _ fact556 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1304 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic23 _ _ fact558 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1305 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2706 : Nonempty (sp16) := condition670
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact1306 : ¬(Finite (sp4)) :=
  propLogic23 _ _ fact560 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1307 : ¬(Countable (sp4)) :=
  propLogic23 _ _ fact562 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1308 : FirstCountableTopology (sp4) :=
  propLogic26 _ _ fact564 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1309 : ¬(SecondCountableTopology (sp4)) :=
  propLogic23 _ _ fact566 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1310 : BaireSpace (sp4) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1311 : T0Space (sp4) :=
  propLogic26 _ _ fact569 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1312 : TopologyByExample.TDSpace (sp23) :=
  propLogic26 _ _ fact594 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1313 : ¬(T1Space (sp23)) :=
  have _h2723 : Nonempty (sp52) := condition695
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1314 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h2726 : Nonempty (sp52) := condition695
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1315 : ¬(T2Space (sp23)) :=
  have _h2729 : Nonempty (sp52) := condition695
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1316 : TopologyByExample.DSpace (sp23) :=
  propLogic26 _ _ fact598 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1317 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic23 _ _ fact599 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1318 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic23 _ _ fact600 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1319 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic22 _ _ fact601 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1320 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic29 _ _ _ fact602 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1321 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic23 _ _ fact603 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1322 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic23 _ _ fact604 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1323 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic23 _ _ fact605 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1324 : ¬(CompactSpace (sp23)) :=
  propLogic23 _ _ fact606 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1325 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic23 _ _ fact607 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1326 : ¬(PrespectralSpace (sp23)) :=
  propLogic23 _ _ fact608 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1327 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic23 _ _ fact609 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1328 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic23 _ _ fact610 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1329 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h2758 : Nonempty (sp52) := condition695
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1330 : ¬(Finite (sp23)) :=
  propLogic23 _ _ fact612 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1331 : ¬(Countable (sp23)) :=
  propLogic23 _ _ fact613 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1332 : FirstCountableTopology (sp23) :=
  propLogic26 _ _ fact614 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1333 : ¬(SecondCountableTopology (sp23)) :=
  propLogic23 _ _ fact615 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1334 : BaireSpace (sp23) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1335 : T0Space (sp23) :=
  propLogic26 _ _ fact617 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1336 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic21 _ _ _ Shared00.fact1067 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1337 : ¬(T1Space (sp43)) :=
  propLogic21 _ _ _ Shared00.fact1070 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1338 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic21 _ _ _ Shared00.fact1058 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1339 : ¬(T2Space (sp43)) :=
  propLogic21 _ _ _ Shared00.fact1071 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1340 : TopologyByExample.DSpace (sp43) :=
  propLogic25 _ _ _ fact536 Shared00.fact1053 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1341 : TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc :=
  propLogic6 _ _ fact465 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1342 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic25 _ _ _ fact1341 Shared00.fact1073 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1343 : TopologyByExample.SoberSpace (sp43) :=
  propLogic25 _ _ _ fact478 Shared00.fact1066 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1344 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic28 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1345 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic28 _ _ _ fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1346 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic28 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1347 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic28 _ _ _ fact473 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1348 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic28 _ _ _ fact481 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1349 : ¬(CompactSpace (sp43)) :=
  propLogic28 _ _ _ fact484 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1350 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic28 _ _ _ fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1351 : ¬(PrespectralSpace (sp43)) :=
  propLogic28 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1352 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic21 _ _ _ Shared00.fact1040 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1353 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic28 _ _ _ fact489 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1354 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic28 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1355 : ¬(Finite (sp43)) :=
  propLogic28 _ _ _ fact492 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1356 : ¬(Countable (sp43)) :=
  propLogic28 _ _ _ fact496 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1357 : FirstCountableTopology (sp43) :=
  propLogic25 _ _ _ fact498 Shared00.fact1057 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1358 : ¬(SecondCountableTopology (sp43)) :=
  propLogic28 _ _ _ fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1359 : BaireSpace (sp43) :=
  propLogic25 _ _ _ fact1285 Shared00.fact1033 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1360 : T0Space (sp43) :=
  propLogic25 _ _ _ fact506 Shared00.fact1069 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1361 : TopologyByExample.TDSpace (sp62) :=
  propLogic24 _ _ _ fact461 Shared03.fact367 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1362 : ¬(T1Space (sp62)) :=
  have _h2825 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2826 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic31 _ _ _ Shared03.fact368 («conditional_rule.product-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1363 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h2829 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2830 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic74 _ _ _ Shared03.fact362 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1364 : ¬(T2Space (sp62)) :=
  have _h2833 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2834 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic31 _ _ _ Shared03.fact369 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1365 : TopologyByExample.DSpace (sp62) :=
  propLogic24 _ _ _ fact536 Shared03.fact359 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1366 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic24 _ _ _ fact1341 Shared03.fact371 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1367 : TopologyByExample.SoberSpace (sp62) :=
  propLogic24 _ _ _ fact478 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1368 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h2843 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2844 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact455 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1369 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h2847 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2848 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic34 _ _ _ _ _ fact462 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1370 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h2851 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2852 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact471 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1371 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h2855 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2856 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact473 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1372 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  have _h2859 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2860 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact481 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1373 : ¬(CompactSpace (sp62)) :=
  have _h2863 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2864 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact484 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1374 : ¬(LocallyCompactSpace (sp62)) :=
  have _h2867 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2868 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic66 _ _ _ fact480 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1375 : ¬(PrespectralSpace (sp62)) :=
  have _h2871 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2872 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact470 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1376 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h2875 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2876 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic70 _ _ _ _ _ Shared03.fact353 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1377 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h2879 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2880 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact489 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1378 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2883 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2884 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact469 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1379 : ¬(Finite (sp62)) :=
  have _h2887 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2888 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact492 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1380 : ¬(Countable (sp62)) :=
  have _h2891 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2892 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic20 _ _ _ fact496 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1381 : FirstCountableTopology (sp62) :=
  propLogic24 _ _ _ fact498 Shared03.fact361 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1382 : ¬(SecondCountableTopology (sp62)) :=
  have _h2897 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic17 _ _ fact503 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1383 : BaireSpace (sp62) :=
  have _h2900 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2901 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition920
  propLogic64 _ _ _ _ _ _ _ fact1285 Shared03.fact356 Shared03.fact371 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1384 : T0Space (sp62) :=
  propLogic24 _ _ _ fact506 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1385 : TopologyByExample.TDSpace (sp65) :=
  propLogic33 _ _ _ fact461 Shared03.fact124 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1386 : T1Space (sp65) :=
  propLogic33 _ _ _ fact460 Shared03.fact89 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1387 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h2910 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2911 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic77 _ _ _ Shared03.fact713 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1388 : ¬(T2Space (sp65)) :=
  have _h2914 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2915 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic21 _ _ _ Shared03.fact729 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1389 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic33 _ _ _ fact1341 Shared03.fact888 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1390 : TopologyByExample.SoberSpace (sp65) :=
  propLogic33 _ _ _ fact478 Shared03.fact887 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1391 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h2922 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2923 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic21 _ _ _ Shared03.fact679 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1392 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h2926 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2927 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic83 _ _ _ _ _ Shared03.fact718 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1393 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h2930 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2931 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic21 _ _ _ Shared03.fact683 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1394 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h2934 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2935 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic21 _ _ _ Shared03.fact682 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1395 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h2938 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2939 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic21 _ _ _ Shared03.fact677 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1396 : ¬(Finite (sp65)) :=
  have _h2942 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2943 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic21 _ _ _ Shared03.fact706 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1397 : BaireSpace (sp65) :=
  have _h2946 : Nonempty TopologyByExample.HalfDisc := condition545
  have _h2947 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic76 _ _ _ _ _ _ _ fact1285 Shared03.fact75 Shared03.fact888 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1398 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic12 _ _ fact618 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1399 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic12 _ _ fact623 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1400 : ¬(T1Space (sp2)) :=
  propLogic3 _ _ fact1399 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact1401 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic12 _ _ fact634 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1402 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic3 _ _ fact1401 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1403 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1404 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2964 : Nonempty (sp36) := condition619
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp36)))
private theorem fact1405 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic17 _ _ fact1404 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1406 : ¬(T2Space (sp2)) :=
  propLogic41 _ _ _ fact1403 fact1405 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1407 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic12 _ _ fact624 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1408 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic12 _ _ fact625 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1409 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic17 _ _ fact626 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1410 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic111 _ _ _ fact627 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1411 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic12 _ _ fact628 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1412 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic12 _ _ fact629 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1413 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic12 _ _ fact630 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1414 : CompactSpace (sp2) :=
  propLogic2 _ _ fact631 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1415 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic12 _ _ fact632 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1416 : ¬(PrespectralSpace (sp2)) :=
  propLogic12 _ _ fact633 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1417 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic12 _ _ fact635 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1418 : PreconnectedSpace (sp2) :=
  propLogic7 _ _ fact1403 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1419 : ¬(SecondCountableTopology (sp2)) :=
  propLogic12 _ _ fact640 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1420 : ¬(IndiscreteTopology (sp2)) :=
  propLogic1 _ _ fact1419 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp2)))
private theorem fact1421 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic36 _ _ _ fact1418 fact1420 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1422 : ¬(Finite (sp2)) :=
  propLogic12 _ _ fact637 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1423 : ¬(Countable (sp2)) :=
  propLogic12 _ _ fact638 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1424 : FirstCountableTopology (sp2) :=
  propLogic2 _ _ fact639 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1425 : BaireSpace (sp2) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1426 : T0Space (sp2) :=
  propLogic2 _ _ fact642 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1427 : TopologyByExample.TDSpace (sp12) :=
  propLogic26 _ _ fact1263 («conditional_rule.open-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1428 : Nonempty (sp32) := by
  have h3012 : Nonempty TopologyByExample.HalfDisc := condition545
  let : Nonempty TopologyByExample.HalfDisc := h3012
  have h3011 : Nonempty (sp32) := inferInstance
  exact h3011
private theorem fact1429 : ¬(T1Space (sp12)) :=
  have _h3013 : Nonempty (sp32) := condition1428
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact1430 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h3016 : Nonempty (sp32) := condition1428
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact1431 : ¬(T2Space (sp12)) :=
  have _h3019 : Nonempty (sp32) := condition1428
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact1432 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic23 _ _ fact1267 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact1433 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic23 _ _ fact1268 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact1434 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic23 _ _ fact1269 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact1435 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic23 _ _ fact1270 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact1436 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic23 _ _ fact1271 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact1437 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic23 _ _ fact1272 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact1438 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic23 _ _ fact1273 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact1439 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic23 _ _ fact1274 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact1440 : CompactSpace (sp12) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact1441 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic23 _ _ fact1276 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact1442 : ¬(PrespectralSpace (sp12)) :=
  propLogic23 _ _ fact1277 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact1443 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic23 _ _ fact1278 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact1444 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic23 _ _ fact1279 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact1445 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h3048 : Nonempty (sp32) := condition1428
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1446 : ¬(Finite (sp12)) :=
  propLogic23 _ _ fact1281 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact1447 : ¬(Countable (sp12)) :=
  propLogic23 _ _ fact1282 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact1448 : FirstCountableTopology (sp12) :=
  propLogic26 _ _ fact1283 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact1449 : ¬(SecondCountableTopology (sp12)) :=
  propLogic23 _ _ fact1284 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact1450 : BaireSpace (sp12) :=
  propLogic26 _ _ fact1286 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact1451 : T0Space (sp12) :=
  propLogic26 _ _ fact1287 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact1452 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic12 _ _ fact668 («conditional_rule.closed-extension-t-d» (X := (sp6)))
private theorem fact1453 : ¬(T1Space (sp1)) :=
  propLogic3 _ _ fact1452 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1454 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic12 _ _ fact685 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1455 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic3 _ _ fact1454 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1456 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp6)))
private theorem fact1457 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h3075 : Nonempty (sp16) := condition670
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp16)))
private theorem fact1458 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic17 _ _ fact1457 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp6)))
private theorem fact1459 : ¬(T2Space (sp1)) :=
  propLogic41 _ _ _ fact1456 fact1458 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1460 : TopologyByExample.DSpace (sp1) :=
  propLogic2 _ _ fact674 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1461 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic12 _ _ fact675 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1462 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic12 _ _ fact676 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1463 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic17 _ _ fact677 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1464 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic111 _ _ _ fact678 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1465 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic12 _ _ fact679 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1466 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic12 _ _ fact680 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1467 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic12 _ _ fact681 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1468 : CompactSpace (sp1) :=
  propLogic2 _ _ fact682 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1469 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic12 _ _ fact683 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1470 : ¬(PrespectralSpace (sp1)) :=
  propLogic12 _ _ fact684 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1471 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic12 _ _ fact686 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1472 : PreconnectedSpace (sp1) :=
  propLogic7 _ _ fact1456 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact1473 : ¬(SecondCountableTopology (sp1)) :=
  propLogic12 _ _ fact691 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1474 : ¬(IndiscreteTopology (sp1)) :=
  propLogic1 _ _ fact1473 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp1)))
private theorem fact1475 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic36 _ _ _ fact1472 fact1474 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp1)))
private theorem fact1476 : ¬(Finite (sp1)) :=
  propLogic12 _ _ fact688 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1477 : ¬(Countable (sp1)) :=
  propLogic12 _ _ fact689 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1478 : FirstCountableTopology (sp1) :=
  propLogic2 _ _ fact690 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1479 : BaireSpace (sp1) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1480 : T0Space (sp1) :=
  propLogic2 _ _ fact693 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1481 : TopologyByExample.TDSpace (sp9) :=
  propLogic2 _ _ fact694 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1482 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp28)))
private theorem fact1483 : PreconnectedSpace (sp9) :=
  propLogic7 _ _ fact1482 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp9)))
private theorem fact1484 : TopologyByExample.HasIsolatedPoint (sp9) :=
  propLogic5 _ («conditional_rule.closed-extension-isolated-point» (X := (sp28)))
private theorem fact1485 : PreconnectedSpace (sp28) :=
  propLogic5 _ («conditional_rule.open-extension-connected» (X := (sp52)))
private theorem fact1486 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact1487 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact1486 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1488 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic36 _ _ _ fact451 fact1487 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
private theorem fact1489 : ¬(TotallyDisconnectedSpace (sp52)) :=
  propLogic82 _ _ _ fact1488 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1490 : ¬(TopologyByExample.HasDispersionPoint (sp28)) :=
  propLogic130 _ _ fact1489 («conditional_rule.open-extension-dispersion-point» (X := (sp52)))
private theorem fact1491 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
private theorem fact1492 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic131 _ _ _ fact1491 fact500 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
private theorem fact1493 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact1492 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
private theorem fact1494 : ¬(CompletelyNormalSpace (sp52)) :=
  propLogic82 _ _ _ fact1493 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1495 : ¬(CompletelyNormalSpace (sp28)) :=
  propLogic23 _ _ fact1494 («conditional_rule.open-extension-completely-normal» (X := (sp52)))
private theorem fact1496 : ¬(TopologyByExample.BiconnectedSpace (sp28)) :=
  propLogic132 _ _ _ _ fact696 fact1490 fact1495 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp28)) (h1 := h1) (h3 := h3))
private theorem fact1497 : ¬(TopologyByExample.BiconnectedSpace (sp9)) :=
  propLogic133 _ _ _ fact1485 fact1496 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp28)))
private theorem fact1498 : ¬(Subsingleton (sp9)) :=
  propLogic3 _ _ fact1497 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp9)))
private theorem fact1499 : ¬(T1Space (sp9)) :=
  propLogic11 _ _ _ _ fact1483 fact1484 fact1498 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp9)))
private theorem fact1500 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic12 _ _ fact710 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1501 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic3 _ _ fact1500 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp9)))
private theorem fact1502 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp28)) :=
  have _h3164 : Nonempty (sp52) := condition695
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp52)))
private theorem fact1503 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic17 _ _ fact1502 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp28)))
private theorem fact1504 : ¬(T2Space (sp9)) :=
  propLogic41 _ _ _ fact1482 fact1503 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1505 : TopologyByExample.DSpace (sp9) :=
  propLogic2 _ _ fact699 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1506 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic12 _ _ fact700 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1507 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic12 _ _ fact701 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1508 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic17 _ _ fact702 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1509 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic111 _ _ _ fact703 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1510 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic12 _ _ fact704 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1511 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic12 _ _ fact705 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1512 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic12 _ _ fact706 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1513 : CompactSpace (sp9) :=
  propLogic2 _ _ fact707 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1514 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic12 _ _ fact708 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1515 : ¬(PrespectralSpace (sp9)) :=
  propLogic12 _ _ fact709 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1516 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic12 _ _ fact711 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1517 : ¬(SecondCountableTopology (sp9)) :=
  propLogic12 _ _ fact716 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1518 : ¬(IndiscreteTopology (sp9)) :=
  propLogic1 _ _ fact1517 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp9)))
private theorem fact1519 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic36 _ _ _ fact1483 fact1518 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp9)))
private theorem fact1520 : ¬(Finite (sp9)) :=
  propLogic12 _ _ fact713 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1521 : ¬(Countable (sp9)) :=
  propLogic12 _ _ fact714 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1522 : FirstCountableTopology (sp9) :=
  propLogic2 _ _ fact715 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1523 : BaireSpace (sp9) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1524 : T0Space (sp9) :=
  propLogic2 _ _ fact718 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1525 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic23 _ _ fact1336 («conditional_rule.open-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1526 : Nonempty (sp43) := by
  have h3212 : Nonempty TopologyByExample.HalfDisc := condition545
  let : Nonempty TopologyByExample.HalfDisc := h3212
  have h3211 : Nonempty (sp43) := inferInstance
  exact h3211
private theorem fact1527 : ¬(T1Space (sp20)) :=
  have _h3213 : Nonempty (sp43) := condition1526
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact1528 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3216 : Nonempty (sp43) := condition1526
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact1529 : ¬(T2Space (sp20)) :=
  have _h3219 : Nonempty (sp43) := condition1526
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact1530 : TopologyByExample.DSpace (sp20) :=
  propLogic26 _ _ fact1340 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact1531 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic26 _ _ fact1342 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact1532 : TopologyByExample.SoberSpace (sp20) :=
  propLogic26 _ _ fact1343 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact1533 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic23 _ _ fact1344 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact1534 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic23 _ _ fact1345 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact1535 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic23 _ _ fact1346 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact1536 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic23 _ _ fact1347 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact1537 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic23 _ _ fact1348 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact1538 : CompactSpace (sp20) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact1539 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic23 _ _ fact1350 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact1540 : ¬(PrespectralSpace (sp20)) :=
  propLogic23 _ _ fact1351 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact1541 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic23 _ _ fact1352 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact1542 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic23 _ _ fact1353 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact1543 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3248 : Nonempty (sp43) := condition1526
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact1544 : ¬(Finite (sp20)) :=
  propLogic23 _ _ fact1355 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact1545 : ¬(Countable (sp20)) :=
  propLogic23 _ _ fact1356 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact1546 : FirstCountableTopology (sp20) :=
  propLogic26 _ _ fact1357 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact1547 : ¬(SecondCountableTopology (sp20)) :=
  propLogic23 _ _ fact1358 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact1548 : BaireSpace (sp20) :=
  propLogic26 _ _ fact1359 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact1549 : T0Space (sp20) :=
  propLogic26 _ _ fact1360 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact1550 : TopologyByExample.TDSpace (sp39) :=
  propLogic26 _ _ fact1385 («conditional_rule.open-extension-t-d» (X := (sp65)))
private theorem fact1551 : ¬(T1Space (sp39)) :=
  have _h3265 : Nonempty (sp65) := condition669
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact1552 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h3268 : Nonempty (sp65) := condition669
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact1553 : ¬(T2Space (sp39)) :=
  have _h3271 : Nonempty (sp65) := condition669
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact1554 : TopologyByExample.DSpace (sp39) :=
  propLogic26 _ _ fact537 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact1555 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic26 _ _ fact1389 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact1556 : TopologyByExample.SoberSpace (sp39) :=
  propLogic26 _ _ fact1390 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact1557 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic23 _ _ fact1391 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact1558 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic23 _ _ fact1392 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact1559 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic23 _ _ fact1393 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact1560 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic23 _ _ fact1394 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact1561 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic23 _ _ fact547 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact1562 : CompactSpace (sp39) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact1563 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic23 _ _ fact551 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact1564 : ¬(PrespectralSpace (sp39)) :=
  propLogic23 _ _ fact553 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact1565 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic23 _ _ fact555 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact1566 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic23 _ _ fact557 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact1567 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h3300 : Nonempty (sp65) := condition669
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1568 : ¬(Finite (sp39)) :=
  propLogic23 _ _ fact1396 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact1569 : ¬(Countable (sp39)) :=
  propLogic23 _ _ fact561 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact1570 : FirstCountableTopology (sp39) :=
  propLogic26 _ _ fact563 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact1571 : ¬(SecondCountableTopology (sp39)) :=
  propLogic23 _ _ fact565 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact1572 : BaireSpace (sp39) :=
  propLogic26 _ _ fact1397 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact1573 : T0Space (sp39) :=
  propLogic26 _ _ fact568 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact1574 : TopologyByExample.TDSpace (sp18) :=
  propLogic26 _ _ Shared03.fact1185 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1575 : Nonempty TopologyByExample.Helly.Space := by
  have h3318 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h3318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1576 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := by
  have h3319 : Nonempty TopologyByExample.Helly.Space := condition1575
  let : Nonempty TopologyByExample.Helly.Space := h3319
  have h3317 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := inferInstance
  exact h3317
private theorem fact1577 : ¬(T1Space (sp18)) :=
  have _h3320 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition1576
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1578 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h3323 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition1576
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1579 : ¬(T2Space (sp18)) :=
  have _h3326 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition1576
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1580 : TopologyByExample.DSpace (sp18) :=
  propLogic26 _ _ Shared03.fact1173 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1581 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic23 _ _ Shared03.fact1187 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1582 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic23 _ _ Shared03.fact1184 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1583 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic22 _ _ Shared03.fact1162 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1584 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic29 _ _ _ Shared03.fact1182 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1585 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic23 _ _ Shared03.fact1166 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1586 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic23 _ _ Shared03.fact1167 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1587 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic26 _ _ Shared03.fact1171 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1588 : CompactSpace (sp18) :=
  propLogic26 _ _ Shared03.fact1169 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1589 : LocallyCompactSpace (sp18) :=
  propLogic26 _ _ Shared03.fact1177 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1590 : ¬(PrespectralSpace (sp18)) :=
  propLogic23 _ _ Shared03.fact1170 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1591 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic23 _ _ Shared03.fact1168 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1592 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic23 _ _ Shared03.fact1180 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1593 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h3355 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition1576
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1594 : ¬(Finite (sp18)) :=
  propLogic23 _ _ Shared03.fact1175 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1595 : ¬(Countable (sp18)) :=
  propLogic23 _ _ Shared03.fact1172 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1596 : FirstCountableTopology (sp18) :=
  propLogic26 _ _ Shared03.fact1176 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1597 : ¬(SecondCountableTopology (sp18)) :=
  propLogic23 _ _ Shared03.fact1183 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1598 : BaireSpace (sp18) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1599 : T0Space (sp18) :=
  propLogic26 _ _ Shared03.fact1186 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1600 : TopologyByExample.TDSpace (sp63) :=
  propLogic33 _ _ _ Shared03.fact1163 Shared03.fact124 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1601 : T1Space (sp63) :=
  propLogic33 _ _ _ Shared03.fact840 Shared03.fact89 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1602 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h3374 : Nonempty TopologyByExample.Helly.Space := condition1575
  have _h3375 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic77 _ _ _ Shared03.fact713 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1603 : ¬(T2Space (sp63)) :=
  have _h3378 : Nonempty TopologyByExample.Helly.Space := condition1575
  have _h3379 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic21 _ _ _ Shared03.fact729 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1604 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic33 _ _ _ Shared02.fact372 Shared03.fact888 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1605 : TopologyByExample.SoberSpace (sp63) :=
  propLogic33 _ _ _ Shared02.fact370 Shared03.fact887 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1606 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h3386 : Nonempty TopologyByExample.Helly.Space := condition1575
  have _h3387 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic21 _ _ _ Shared03.fact679 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1607 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h3390 : Nonempty TopologyByExample.Helly.Space := condition1575
  have _h3391 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic83 _ _ _ _ _ Shared03.fact718 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1608 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h3394 : Nonempty TopologyByExample.Helly.Space := condition1575
  have _h3395 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic21 _ _ _ Shared03.fact683 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1609 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h3398 : Nonempty TopologyByExample.Helly.Space := condition1575
  have _h3399 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic21 _ _ _ Shared03.fact682 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1610 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h3402 : Nonempty TopologyByExample.Helly.Space := condition1575
  have _h3403 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic21 _ _ _ Shared03.fact677 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1611 : ¬(Finite (sp63)) :=
  have _h3406 : Nonempty TopologyByExample.Helly.Space := condition1575
  have _h3407 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic21 _ _ _ Shared03.fact706 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1612 : BaireSpace (sp63) :=
  have _h3410 : Nonempty TopologyByExample.Helly.Space := condition1575
  have _h3411 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition546
  propLogic76 _ _ _ _ _ _ _ Shared02.fact351 Shared03.fact75 Shared03.fact888 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1613 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic23 _ _ fact719 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1614 : ¬(T1Space (sp46)) :=
  have _h3416 : Nonempty (sp68) := condition841
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1615 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h3419 : Nonempty (sp68) := condition841
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1616 : ¬(T2Space (sp46)) :=
  have _h3422 : Nonempty (sp68) := condition841
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1617 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic23 _ _ fact723 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1618 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic23 _ _ fact724 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1619 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic23 _ _ fact725 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1620 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic22 _ _ fact726 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1621 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic29 _ _ _ fact727 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1622 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic23 _ _ fact728 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1623 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic23 _ _ fact729 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1624 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic23 _ _ fact730 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1625 : ¬(CompactSpace (sp46)) :=
  propLogic23 _ _ fact731 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1626 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic23 _ _ fact732 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1627 : ¬(PrespectralSpace (sp46)) :=
  propLogic23 _ _ fact733 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1628 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic26 _ _ fact735 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1629 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic23 _ _ fact736 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1630 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h3451 : Nonempty (sp68) := condition841
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1631 : ¬(Finite (sp46)) :=
  propLogic23 _ _ fact738 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1632 : ¬(Countable (sp46)) :=
  propLogic23 _ _ fact739 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1633 : FirstCountableTopology (sp46) :=
  propLogic26 _ _ fact740 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1634 : ¬(SecondCountableTopology (sp46)) :=
  propLogic23 _ _ fact741 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1635 : BaireSpace (sp46) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1636 : T0Space (sp46) :=
  propLogic26 _ _ fact743 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1637 : TopologyByExample.TDSpace (sp61) :=
  propLogic25 _ _ _ fact461 Shared02.fact713 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1638 : ¬(T1Space (sp61)) :=
  propLogic21 _ _ _ Shared03.fact633 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1639 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact623 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1640 : ¬(T2Space (sp61)) :=
  propLogic21 _ _ _ Shared03.fact635 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1641 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact611 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1642 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact622 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1643 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact629 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1644 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic28 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1645 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact613 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1646 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic28 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1647 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic28 _ _ _ fact473 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1648 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic28 _ _ _ fact481 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1649 : ¬(CompactSpace (sp61)) :=
  propLogic28 _ _ _ fact484 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1650 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic28 _ _ _ fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1651 : ¬(PrespectralSpace (sp61)) :=
  propLogic28 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1652 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic25 _ _ _ fact734 Shared00.fact278 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1653 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic28 _ _ _ fact489 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1654 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact643 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1655 : ¬(Finite (sp61)) :=
  propLogic21 _ _ _ Shared03.fact614 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1656 : ¬(Countable (sp61)) :=
  propLogic21 _ _ _ Shared03.fact609 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1657 : FirstCountableTopology (sp61) :=
  propLogic25 _ _ _ fact498 Shared03.fact616 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1658 : ¬(SecondCountableTopology (sp61)) :=
  propLogic21 _ _ _ Shared03.fact627 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1659 : BaireSpace (sp61) :=
  propLogic25 _ _ _ fact1285 Shared03.fact585 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1660 : T0Space (sp61) :=
  propLogic25 _ _ _ fact506 Shared03.fact621 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1661 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic23 _ _ fact768 («conditional_rule.closed-extension-t-d» (X := (sp56)))
private theorem fact1662 : ¬(T1Space (sp30)) :=
  have _h3516 : Nonempty (sp56) := condition866
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact1663 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3519 : Nonempty (sp56) := condition866
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact1664 : ¬(T2Space (sp30)) :=
  have _h3522 : Nonempty (sp56) := condition866
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact1665 : TopologyByExample.DSpace (sp30) :=
  propLogic26 _ _ fact772 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact1666 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic23 _ _ fact773 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact1667 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic23 _ _ fact774 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact1668 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic22 _ _ fact775 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact1669 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic29 _ _ _ fact776 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact1670 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic23 _ _ fact777 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact1671 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic23 _ _ fact778 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact1672 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic23 _ _ fact779 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact1673 : ¬(CompactSpace (sp30)) :=
  propLogic23 _ _ fact780 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact1674 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic23 _ _ fact781 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact1675 : ¬(PrespectralSpace (sp30)) :=
  propLogic23 _ _ fact782 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact1676 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic26 _ _ fact783 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact1677 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic23 _ _ fact784 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact1678 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3551 : Nonempty (sp56) := condition866
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1679 : ¬(Finite (sp30)) :=
  propLogic23 _ _ fact786 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact1680 : ¬(Countable (sp30)) :=
  propLogic23 _ _ fact787 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact1681 : FirstCountableTopology (sp30) :=
  propLogic26 _ _ fact788 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact1682 : ¬(SecondCountableTopology (sp30)) :=
  propLogic23 _ _ fact789 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact1683 : BaireSpace (sp30) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact1684 : T0Space (sp30) :=
  propLogic26 _ _ fact791 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact1685 : TopologyByExample.TDSpace (sp58) :=
  propLogic26 _ _ fact816 («conditional_rule.closed-extension-t-d» (X := (sp73)))
private theorem fact1686 : ¬(T1Space (sp58)) :=
  have _h3568 : Nonempty (sp73) := condition891
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp73)))
private theorem fact1687 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h3571 : Nonempty (sp73) := condition891
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp73)))
private theorem fact1688 : ¬(T2Space (sp58)) :=
  have _h3574 : Nonempty (sp73) := condition891
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp73)))
private theorem fact1689 : TopologyByExample.DSpace (sp58) :=
  propLogic26 _ _ fact820 («conditional_rule.closed-extension-d-space» (X := (sp73)))
private theorem fact1690 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic23 _ _ fact821 («conditional_rule.closed-extension-well-filtered» (X := (sp73)))
private theorem fact1691 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic23 _ _ fact822 («conditional_rule.closed-extension-sober» (X := (sp73)))
private theorem fact1692 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic22 _ _ fact823 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp73)))
private theorem fact1693 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic29 _ _ _ fact824 («conditional_rule.closed-extension-scott» (X := (sp73)))
private theorem fact1694 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic23 _ _ fact825 («conditional_rule.closed-extension-b-space» (X := (sp73)))
private theorem fact1695 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic23 _ _ fact826 («conditional_rule.closed-extension-c-space» (X := (sp73)))
private theorem fact1696 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic23 _ _ fact827 («conditional_rule.closed-extension-core-compact» (X := (sp73)))
private theorem fact1697 : ¬(CompactSpace (sp58)) :=
  propLogic23 _ _ fact828 («conditional_rule.closed-extension-compact» (X := (sp73)))
private theorem fact1698 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic23 _ _ fact829 («conditional_rule.closed-extension-locally-compact» (X := (sp73)))
private theorem fact1699 : ¬(PrespectralSpace (sp58)) :=
  propLogic23 _ _ fact830 («conditional_rule.closed-extension-compact-open-basis» (X := (sp73)))
private theorem fact1700 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic26 _ _ fact831 («conditional_rule.closed-extension-coherent» (X := (sp73)))
private theorem fact1701 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic23 _ _ fact832 («conditional_rule.closed-extension-noetherian» (X := (sp73)))
private theorem fact1702 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h3603 : Nonempty (sp73) := condition891
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact1703 : ¬(Finite (sp58)) :=
  propLogic23 _ _ fact834 («conditional_rule.closed-extension-finite» (X := (sp73)))
private theorem fact1704 : ¬(Countable (sp58)) :=
  propLogic23 _ _ fact835 («conditional_rule.closed-extension-countable» (X := (sp73)))
private theorem fact1705 : FirstCountableTopology (sp58) :=
  propLogic26 _ _ fact836 («conditional_rule.closed-extension-first-countable» (X := (sp73)))
private theorem fact1706 : ¬(SecondCountableTopology (sp58)) :=
  propLogic23 _ _ fact837 («conditional_rule.closed-extension-second-countable» (X := (sp73)))
private theorem fact1707 : BaireSpace (sp58) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp73)))
private theorem fact1708 : T0Space (sp58) :=
  propLogic26 _ _ fact839 («conditional_rule.closed-extension-t0» (X := (sp73)))
private theorem fact1709 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic31 _ _ _ Shared03.fact576 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1710 : ¬(T1Space (sp67)) :=
  propLogic31 _ _ _ Shared03.fact933 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1711 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic31 _ _ _ Shared03.fact924 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1712 : ¬(T2Space (sp67)) :=
  propLogic31 _ _ _ Shared03.fact935 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1713 : TopologyByExample.DSpace (sp67) :=
  propLogic58 _ _ _ fact536 Shared03.fact588 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1714 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic58 _ _ _ fact1341 Shared03.fact590 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1715 : TopologyByExample.SoberSpace (sp67) :=
  propLogic58 _ _ _ fact478 Shared03.fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1716 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic20 _ _ _ fact455 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1717 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic20 _ _ _ fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1718 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic20 _ _ _ fact471 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1719 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic20 _ _ _ fact473 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1720 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic20 _ _ _ fact481 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1721 : ¬(CompactSpace (sp67)) :=
  propLogic20 _ _ _ fact484 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1722 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic20 _ _ _ fact480 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1723 : ¬(PrespectralSpace (sp67)) :=
  propLogic20 _ _ _ fact470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1724 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic58 _ _ _ fact734 Shared03.fact1239 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1725 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic20 _ _ _ fact489 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1726 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic20 _ _ _ fact469 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1727 : ¬(Finite (sp67)) :=
  propLogic20 _ _ _ fact492 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1728 : ¬(Countable (sp67)) :=
  propLogic20 _ _ _ fact496 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1729 : FirstCountableTopology (sp67) :=
  propLogic58 _ _ _ fact498 Shared03.fact619 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1730 : ¬(SecondCountableTopology (sp67)) :=
  propLogic20 _ _ _ fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1731 : BaireSpace (sp67) :=
  propLogic58 _ _ _ fact1285 Shared00.fact465 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1732 : T0Space (sp67) :=
  propLogic58 _ _ _ fact506 Shared03.fact575 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1733 : TopologyByExample.TDSpace (sp70) :=
  propLogic2 _ _ fact461 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1734 : ¬(T1Space (sp70)) :=
  have _h3668 : Nonempty TopologyByExample.HalfDisc := condition545
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1735 : ¬(TopologyByExample.KCSpace (sp70)) :=
  have _h3671 : Nonempty TopologyByExample.HalfDisc := condition545
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1736 : ¬(T2Space (sp70)) :=
  have _h3674 : Nonempty TopologyByExample.HalfDisc := condition545
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1737 : TopologyByExample.DSpace (sp70) :=
  propLogic2 _ _ fact536 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1738 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic2 _ _ fact1341 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1739 : TopologyByExample.SoberSpace (sp70) :=
  propLogic2 _ _ fact478 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1740 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic17 _ _ fact455 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HalfDisc)))
private theorem fact1741 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic111 _ _ _ fact462 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1742 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic12 _ _ fact471 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1743 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic12 _ _ fact473 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1744 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic12 _ _ fact481 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1745 : ¬(CompactSpace (sp70)) :=
  propLogic12 _ _ fact484 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1746 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic12 _ _ fact480 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1747 : ¬(PrespectralSpace (sp70)) :=
  propLogic12 _ _ fact470 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1748 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic2 _ _ fact734 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1749 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic12 _ _ fact489 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1750 : ¬(ZeroDimensionalSpace (sp70)) :=
  have _h3703 : Nonempty TopologyByExample.HalfDisc := condition545
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1751 : ¬(Finite (sp70)) :=
  propLogic12 _ _ fact492 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1752 : ¬(Countable (sp70)) :=
  propLogic12 _ _ fact496 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1753 : FirstCountableTopology (sp70) :=
  propLogic2 _ _ fact498 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1754 : ¬(SecondCountableTopology (sp70)) :=
  propLogic12 _ _ fact503 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1755 : BaireSpace (sp70) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1756 : T0Space (sp70) :=
  propLogic2 _ _ fact506 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1757 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic12 _ _ fact840 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1758 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic12 _ _ fact845 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1759 : ¬(T1Space (sp19)) :=
  propLogic3 _ _ fact1758 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp19)))
private theorem fact1760 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic12 _ _ fact846 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1761 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic1 _ _ fact1760 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp19)))
private theorem fact1762 : TopologyByExample.PathPreconnectedSpace (sp19) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp48)))
private theorem fact1763 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp48)) :=
  have _h3732 : Nonempty (sp68) := condition841
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1764 : ¬(TopologyByExample.ArcConnectedSpace (sp19)) :=
  propLogic17 _ _ fact1763 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp48)))
private theorem fact1765 : ¬(T2Space (sp19)) :=
  propLogic41 _ _ _ fact1762 fact1764 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp19)))
private theorem fact1766 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic12 _ _ fact847 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1767 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic17 _ _ fact848 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1768 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic111 _ _ _ fact849 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1769 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic12 _ _ fact850 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1770 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic12 _ _ fact851 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1771 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic12 _ _ fact852 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1772 : CompactSpace (sp19) :=
  propLogic2 _ _ fact853 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1773 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic12 _ _ fact854 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1774 : ¬(PrespectralSpace (sp19)) :=
  propLogic12 _ _ fact855 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1775 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic2 _ _ fact856 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1776 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic12 _ _ fact857 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1777 : PreconnectedSpace (sp19) :=
  propLogic7 _ _ fact1762 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp19)))
private theorem fact1778 : ¬(SecondCountableTopology (sp19)) :=
  propLogic12 _ _ fact862 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1779 : ¬(IndiscreteTopology (sp19)) :=
  propLogic1 _ _ fact1778 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp19)))
private theorem fact1780 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic36 _ _ _ fact1777 fact1779 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp19)))
private theorem fact1781 : ¬(Finite (sp19)) :=
  propLogic12 _ _ fact859 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1782 : ¬(Countable (sp19)) :=
  propLogic12 _ _ fact860 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1783 : FirstCountableTopology (sp19) :=
  propLogic2 _ _ fact861 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1784 : BaireSpace (sp19) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1785 : T0Space (sp19) :=
  propLogic2 _ _ fact864 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1786 : TopologyByExample.TDSpace (sp35) :=
  propLogic26 _ _ fact1637 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1787 : Nonempty (sp61) := by
  have h3780 : Nonempty TopologyByExample.HalfDisc := condition545
  let : Nonempty TopologyByExample.HalfDisc := h3780
  have h3779 : Nonempty (sp61) := inferInstance
  exact h3779
private theorem fact1788 : ¬(T1Space (sp35)) :=
  have _h3781 : Nonempty (sp61) := condition1787
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact1789 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h3784 : Nonempty (sp61) := condition1787
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact1790 : ¬(T2Space (sp35)) :=
  have _h3787 : Nonempty (sp61) := condition1787
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact1791 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic23 _ _ fact1641 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact1792 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic23 _ _ fact1642 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact1793 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic23 _ _ fact1643 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact1794 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic23 _ _ fact1644 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact1795 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic23 _ _ fact1645 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact1796 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic23 _ _ fact1646 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact1797 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic23 _ _ fact1647 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact1798 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic23 _ _ fact1648 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact1799 : CompactSpace (sp35) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact1800 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic23 _ _ fact1650 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact1801 : ¬(PrespectralSpace (sp35)) :=
  propLogic23 _ _ fact1651 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact1802 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic26 _ _ fact1652 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact1803 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic23 _ _ fact1653 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact1804 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h3816 : Nonempty (sp61) := condition1787
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1805 : ¬(Finite (sp35)) :=
  propLogic23 _ _ fact1655 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact1806 : ¬(Countable (sp35)) :=
  propLogic23 _ _ fact1656 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact1807 : FirstCountableTopology (sp35) :=
  propLogic26 _ _ fact1657 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact1808 : ¬(SecondCountableTopology (sp35)) :=
  propLogic23 _ _ fact1658 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact1809 : BaireSpace (sp35) :=
  propLogic26 _ _ fact1659 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact1810 : T0Space (sp35) :=
  propLogic26 _ _ fact1660 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact1811 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic12 _ _ fact865 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1812 : ¬(T1Space (sp11)) :=
  propLogic3 _ _ fact1811 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp11)))
private theorem fact1813 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic12 _ _ fact871 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1814 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic1 _ _ fact1813 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp11)))
private theorem fact1815 : TopologyByExample.PathPreconnectedSpace (sp11) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp33)))
private theorem fact1816 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp33)) :=
  have _h3843 : Nonempty (sp56) := condition866
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp56)))
private theorem fact1817 : ¬(TopologyByExample.ArcConnectedSpace (sp11)) :=
  propLogic17 _ _ fact1816 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp33)))
private theorem fact1818 : ¬(T2Space (sp11)) :=
  propLogic41 _ _ _ fact1815 fact1817 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp11)))
private theorem fact1819 : TopologyByExample.DSpace (sp11) :=
  propLogic2 _ _ fact870 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1820 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic12 _ _ fact872 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1821 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic17 _ _ fact873 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1822 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic111 _ _ _ fact874 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1823 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic12 _ _ fact875 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1824 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic12 _ _ fact876 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1825 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic12 _ _ fact877 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1826 : CompactSpace (sp11) :=
  propLogic2 _ _ fact878 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1827 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic12 _ _ fact879 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1828 : ¬(PrespectralSpace (sp11)) :=
  propLogic12 _ _ fact880 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1829 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic2 _ _ fact881 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1830 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic12 _ _ fact882 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1831 : PreconnectedSpace (sp11) :=
  propLogic7 _ _ fact1815 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp11)))
private theorem fact1832 : ¬(SecondCountableTopology (sp11)) :=
  propLogic12 _ _ fact887 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1833 : ¬(IndiscreteTopology (sp11)) :=
  propLogic1 _ _ fact1832 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp11)))
private theorem fact1834 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic36 _ _ _ fact1831 fact1833 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp11)))
private theorem fact1835 : ¬(Finite (sp11)) :=
  propLogic12 _ _ fact884 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1836 : ¬(Countable (sp11)) :=
  propLogic12 _ _ fact885 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1837 : FirstCountableTopology (sp11) :=
  propLogic2 _ _ fact886 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1838 : BaireSpace (sp11) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1839 : T0Space (sp11) :=
  propLogic2 _ _ fact889 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1840 : TopologyByExample.TDSpace (sp34) :=
  propLogic2 _ _ fact890 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact1841 : TopologyByExample.PathPreconnectedSpace (sp34) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp60)))
private theorem fact1842 : PreconnectedSpace (sp34) :=
  propLogic7 _ _ fact1841 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp34)))
private theorem fact1843 : TopologyByExample.HasIsolatedPoint (sp34) :=
  propLogic5 _ («conditional_rule.closed-extension-isolated-point» (X := (sp60)))
private theorem fact1844 : PreconnectedSpace (sp60) :=
  propLogic5 _ («conditional_rule.open-extension-connected» (X := (sp73)))
private theorem fact1845 : ¬(TotallyDisconnectedSpace (sp73)) :=
  propLogic21 _ _ _ Shared01.fact520 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1846 : ¬(TopologyByExample.HasDispersionPoint (sp60)) :=
  propLogic130 _ _ fact1845 («conditional_rule.open-extension-dispersion-point» (X := (sp73)))
private theorem fact1847 : ¬(CompletelyNormalSpace (sp73)) :=
  propLogic21 _ _ _ Shared01.fact505 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1848 : ¬(CompletelyNormalSpace (sp60)) :=
  propLogic23 _ _ fact1847 («conditional_rule.open-extension-completely-normal» (X := (sp73)))
private theorem fact1849 : ¬(TopologyByExample.BiconnectedSpace (sp60)) :=
  propLogic132 _ _ _ _ fact892 fact1846 fact1848 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp60)) (h1 := h1) (h3 := h3))
private theorem fact1850 : ¬(TopologyByExample.BiconnectedSpace (sp34)) :=
  propLogic133 _ _ _ fact1844 fact1849 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp60)))
private theorem fact1851 : ¬(Subsingleton (sp34)) :=
  propLogic3 _ _ fact1850 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp34)))
private theorem fact1852 : ¬(T1Space (sp34)) :=
  propLogic11 _ _ _ _ fact1842 fact1843 fact1851 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp34)))
private theorem fact1853 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic12 _ _ fact896 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1854 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic1 _ _ fact1853 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp34)))
private theorem fact1855 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp60)) :=
  have _h3922 : Nonempty (sp73) := condition891
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp73)))
private theorem fact1856 : ¬(TopologyByExample.ArcConnectedSpace (sp34)) :=
  propLogic17 _ _ fact1855 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp60)))
private theorem fact1857 : ¬(T2Space (sp34)) :=
  propLogic41 _ _ _ fact1841 fact1856 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp34)))
private theorem fact1858 : TopologyByExample.DSpace (sp34) :=
  propLogic2 _ _ fact895 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1859 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic12 _ _ fact897 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1860 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic17 _ _ fact898 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1861 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic111 _ _ _ fact899 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1862 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic12 _ _ fact900 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1863 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic12 _ _ fact901 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1864 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic12 _ _ fact902 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1865 : CompactSpace (sp34) :=
  propLogic2 _ _ fact903 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1866 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic12 _ _ fact904 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1867 : ¬(PrespectralSpace (sp34)) :=
  propLogic12 _ _ fact905 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1868 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic2 _ _ fact906 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1869 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic12 _ _ fact907 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1870 : ¬(SecondCountableTopology (sp34)) :=
  propLogic12 _ _ fact912 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1871 : ¬(IndiscreteTopology (sp34)) :=
  propLogic1 _ _ fact1870 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp34)))
private theorem fact1872 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic36 _ _ _ fact1842 fact1871 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp34)))
private theorem fact1873 : ¬(Finite (sp34)) :=
  propLogic12 _ _ fact909 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1874 : ¬(Countable (sp34)) :=
  propLogic12 _ _ fact910 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1875 : FirstCountableTopology (sp34) :=
  propLogic2 _ _ fact911 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1876 : BaireSpace (sp34) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1877 : T0Space (sp34) :=
  propLogic2 _ _ fact914 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1878 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic23 _ _ fact1709 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1879 : Nonempty (sp67) := by
  have h3970 : Nonempty TopologyByExample.HalfDisc := condition545
  let : Nonempty TopologyByExample.HalfDisc := h3970
  have h3969 : Nonempty (sp67) := inferInstance
  exact h3969
private theorem fact1880 : ¬(T1Space (sp47)) :=
  have _h3971 : Nonempty (sp67) := condition1879
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact1881 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h3974 : Nonempty (sp67) := condition1879
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact1882 : ¬(T2Space (sp47)) :=
  have _h3977 : Nonempty (sp67) := condition1879
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact1883 : TopologyByExample.DSpace (sp47) :=
  propLogic26 _ _ fact1713 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact1884 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic26 _ _ fact1714 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact1885 : TopologyByExample.SoberSpace (sp47) :=
  propLogic26 _ _ fact1715 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact1886 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic23 _ _ fact1716 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact1887 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic23 _ _ fact1717 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact1888 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic23 _ _ fact1718 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact1889 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic23 _ _ fact1719 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact1890 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic23 _ _ fact1720 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact1891 : CompactSpace (sp47) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact1892 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic23 _ _ fact1722 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact1893 : ¬(PrespectralSpace (sp47)) :=
  propLogic23 _ _ fact1723 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact1894 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic26 _ _ fact1724 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact1895 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic23 _ _ fact1725 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact1896 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h4006 : Nonempty (sp67) := condition1879
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1897 : ¬(Finite (sp47)) :=
  propLogic23 _ _ fact1727 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact1898 : ¬(Countable (sp47)) :=
  propLogic23 _ _ fact1728 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact1899 : FirstCountableTopology (sp47) :=
  propLogic26 _ _ fact1729 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact1900 : ¬(SecondCountableTopology (sp47)) :=
  propLogic23 _ _ fact1730 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact1901 : BaireSpace (sp47) :=
  propLogic26 _ _ fact1731 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact1902 : T0Space (sp47) :=
  propLogic26 _ _ fact1732 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact1903 : TopologyByExample.TDSpace (sp71) :=
  propLogic26 _ _ fact461 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1904 : ¬(T1Space (sp71)) :=
  have _h4023 : Nonempty TopologyByExample.HalfDisc := condition545
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1905 : ¬(TopologyByExample.KCSpace (sp71)) :=
  have _h4026 : Nonempty TopologyByExample.HalfDisc := condition545
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1906 : ¬(T2Space (sp71)) :=
  have _h4029 : Nonempty TopologyByExample.HalfDisc := condition545
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1907 : TopologyByExample.DSpace (sp71) :=
  propLogic26 _ _ fact536 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1908 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic26 _ _ fact1341 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1909 : TopologyByExample.SoberSpace (sp71) :=
  propLogic26 _ _ fact478 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1910 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic23 _ _ fact455 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact1911 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic23 _ _ fact462 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1912 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic23 _ _ fact471 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1913 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic23 _ _ fact473 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1914 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic23 _ _ fact481 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1915 : CompactSpace (sp71) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1916 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic23 _ _ fact480 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1917 : ¬(PrespectralSpace (sp71)) :=
  propLogic23 _ _ fact470 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1918 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic26 _ _ fact734 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1919 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic23 _ _ fact489 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1920 : ¬(ZeroDimensionalSpace (sp71)) :=
  have _h4058 : Nonempty TopologyByExample.HalfDisc := condition545
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1921 : ¬(Finite (sp71)) :=
  propLogic23 _ _ fact492 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1922 : ¬(Countable (sp71)) :=
  propLogic23 _ _ fact496 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1923 : FirstCountableTopology (sp71) :=
  propLogic26 _ _ fact498 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1924 : ¬(SecondCountableTopology (sp71)) :=
  propLogic23 _ _ fact503 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1925 : BaireSpace (sp71) :=
  propLogic26 _ _ fact1285 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1926 : T0Space (sp71) :=
  propLogic26 _ _ fact506 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HalfDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1927 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h4075 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h4076 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h4075
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h4076
  have h4074 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h4075
    let h_nonempty := h4076
    exact (inferInstance))
  exact h4074
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1928 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h4078 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h4078
private theorem fact1929 : ¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4077 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1927
  have _h4079 : Nonempty TopologyByExample.TwoLimitSequence := condition1928
  propLogic20 _ _ _ Shared03.fact571 («conditional_rule.product-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1930 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := by
  have h4082 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1927
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h4082
  have h4083 : Nonempty TopologyByExample.TwoLimitSequence := condition1928
  let : Nonempty TopologyByExample.TwoLimitSequence := h4083
  have h4081 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := inferInstance
  exact h4081
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1931 : Nonempty TopologyByExample.Gao.Space := by
  have h4085 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h4085
private theorem fact1932 : ¬(TopologyByExample.TDSpace (sp37)) :=
  have _h4084 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4086 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic20 _ _ _ fact1929 («conditional_rule.product-t-d» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1933 : Countable TopologyByExample.Gao.Space := inferInstance
private theorem fact1934 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
private theorem fact1935 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1934 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1936 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic36 _ _ _ fact1933 fact1935 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1937 : ¬(T1Space (sp37)) :=
  have _h4093 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4094 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic31 _ _ _ fact1936 («conditional_rule.product-t1» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1938 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1939 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
private theorem fact1940 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h4100 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic1 _ _ fact1939 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
private theorem fact1941 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Gao.Space) :=
  propLogic30 _ _ _ fact1938 fact1940 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem fact1942 : ¬(TopologyByExample.KCSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1941 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1943 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h4104 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4105 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic74 _ _ _ fact1942 («conditional_rule.product-kc-space-factors» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1944 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic6 _ _ fact1933 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1945 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic30 _ _ _ fact1944 fact1935 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1946 : ¬(T2Space (sp37)) :=
  have _h4112 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4113 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic31 _ _ _ fact1945 («conditional_rule.product-t2» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1947 : ¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4117 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1927
  have _h4118 : Nonempty TopologyByExample.TwoLimitSequence := condition1928
  propLogic20 _ _ _ Shared03.fact567 («conditional_rule.product-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1948 : ¬(TopologyByExample.DSpace (sp37)) :=
  have _h4120 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4121 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic20 _ _ _ fact1947 («conditional_rule.product-d-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1949 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  have _h4124 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4125 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic67 _ _ _ _ _ fact1941 («conditional_rule.product-well-filtered-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1950 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1951 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
private theorem fact1952 : ¬(TopologyByExample.HasGenericPoint TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1951 (fun _ ↦ «conditional_rule.has-generic-point-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1953 : ¬(QuasiSober TopologyByExample.Gao.Space) :=
  have _h4132 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic41 _ _ _ fact1950 fact1952 (fun _ _ ↦ «conditional_rule.quasi-sober-hyperconnected-implies-has-generic-point» (X := (TopologyByExample.Gao.Space)))
private theorem fact1954 : ¬(TopologyByExample.SoberSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1953 (fun _ ↦ «conditional_rule.sober-implies-quasi-sober» (X := (TopologyByExample.Gao.Space)))
private theorem fact1955 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  have _h4135 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4136 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic31 _ _ _ fact1954 («conditional_rule.product-sober» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1956 : ¬(AlexandrovDiscrete TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1951 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1957 : ¬(AlexandrovDiscrete (sp37)) :=
  have _h4141 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4142 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic31 _ _ _ fact1956 («conditional_rule.product-alexandrov» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1958 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4146 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1927
  have _h4147 : Nonempty TopologyByExample.TwoLimitSequence := condition1928
  propLogic67 _ _ _ _ _ Shared03.fact1030 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1959 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  have _h4149 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4150 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic34 _ _ _ _ _ fact1958 («conditional_rule.product-scott-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1960 : ¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4154 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1927
  have _h4155 : Nonempty TopologyByExample.TwoLimitSequence := condition1928
  propLogic20 _ _ _ Shared03.fact566 («conditional_rule.product-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1961 : ¬(TopologyByExample.BSpace (sp37)) :=
  have _h4157 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4158 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic20 _ _ _ fact1960 («conditional_rule.product-b-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1962 : ¬(TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4162 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1927
  have _h4163 : Nonempty TopologyByExample.TwoLimitSequence := condition1928
  propLogic31 _ _ _ Shared03.fact1000 («conditional_rule.product-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1963 : ¬(TopologyByExample.CSpace (sp37)) :=
  have _h4165 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4166 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic20 _ _ _ fact1962 («conditional_rule.product-c-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1964 : TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic24 _ _ _ Shared03.fact561 Shared03.fact1012 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1965 : TopologyByExample.CoreCompactSpace TopologyByExample.Gao.Space :=
  propLogic7 _ _ fact1938 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1966 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic24 _ _ _ fact1964 fact1965 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1967 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1934 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1968 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1967 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1969 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1968 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1970 : ¬(CompactSpace (sp37)) :=
  have _h4181 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4182 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic31 _ _ _ fact1969 («conditional_rule.product-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1971 : LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic24 _ _ _ Shared03.fact560 Shared03.fact1011 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1972 : LocallyCompactSpace (sp37) :=
  propLogic24 _ _ _ fact1971 fact1938 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1973 : ¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4190 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1927
  have _h4191 : Nonempty TopologyByExample.TwoLimitSequence := condition1928
  propLogic20 _ _ _ Shared03.fact565 («conditional_rule.product-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1974 : ¬(PrespectralSpace (sp37)) :=
  have _h4193 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4194 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic20 _ _ _ fact1973 («conditional_rule.product-compact-open-basis» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1975 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4198 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1927
  have _h4199 : Nonempty TopologyByExample.TwoLimitSequence := condition1928
  propLogic70 _ _ _ _ _ Shared03.fact1005 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1976 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  have _h4201 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4202 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic61 _ _ _ _ _ fact1975 («conditional_rule.product-coherent-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1977 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1969 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1978 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  have _h4207 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4208 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic31 _ _ _ fact1977 («conditional_rule.product-noetherian» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1979 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic6 _ _ fact1950 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1980 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic36 _ _ _ fact1979 fact1951 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1981 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h4215 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4216 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic31 _ _ _ fact1980 («conditional_rule.product-zero-dimensional» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1982 : ¬(Finite TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1956 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Gao.Space)))
private theorem fact1983 : ¬(Finite (sp37)) :=
  have _h4221 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4222 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic31 _ _ _ fact1982 («conditional_rule.product-finite» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1984 : Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic24 _ _ _ Shared03.fact563 Shared03.fact1016 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1985 : Countable (sp37) :=
  propLogic24 _ _ _ fact1984 fact1933 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1986 : FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic24 _ _ _ Shared03.fact1485 Shared03.fact1022 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1987 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
private theorem fact1988 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic7 _ _ fact1987 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
private theorem fact1989 : FirstCountableTopology (sp37) :=
  propLogic24 _ _ _ fact1986 fact1988 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1990 : SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic24 _ _ _ Shared03.fact1484 Shared03.fact1014 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1991 : SecondCountableTopology (sp37) :=
  propLogic24 _ _ _ fact1990 fact1987 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1992 : ¬(BaireSpace (sp37)) :=
  have _h4239 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1930
  have _h4240 : Nonempty TopologyByExample.Gao.Space := condition1931
  propLogic65 _ _ _ _ _ _ _ fact1940 («conditional_rule.product-baire-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1993 : T0Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic24 _ _ _ Shared03.fact573 Shared03.fact1038 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1994 : T0Space TopologyByExample.Gao.Space := inferInstance
private theorem fact1995 : T0Space (sp37) :=
  propLogic24 _ _ _ fact1993 fact1994 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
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
-- 00001100000000010000000: sum(spec-reals, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32816 : Nat).testBit i.val) :=
  Core.mk_realises 32816 (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact124, realises64⟩
-- 10001100000000010000000: sum(plane, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact125, fact126, fact129, fact134, fact135, fact136, fact137, fact139, fact141, fact143, fact145, fact146, fact147, fact148, fact150, fact152, fact154, fact161, fact163, fact164, fact165, fact166, fact167⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32817 : Nat).testBit i.val) :=
  Core.mk_realises 32817 (dec_true fact125) (dec_false fact126) (dec_false fact129) (dec_false fact134) (dec_true fact135) (dec_true fact136) (dec_false fact137) (dec_false fact139) (dec_false fact141) (dec_false fact143) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact150) (dec_true fact152) (dec_false fact154) (dec_false fact161) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32817 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact168, realises65⟩
-- 11101100000000010000000: sum(plane, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32823 : Nat).testBit i.val) :=
  Core.mk_realises 32823 (dec_true fact169) (dec_true fact170) (dec_true fact171) (dec_false fact172) (dec_true fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_true fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32823 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact192, realises67⟩
-- 00001100000010010000000: open-extension(sum(spec-reals, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact193, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36912 : Nat).testBit i.val) :=
  Core.mk_realises 36912 (dec_false fact193) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_false fact207) (dec_false fact208) (dec_true fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact217, realises81⟩
-- 10001100000010010000000: open-extension(sum(plane, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact218, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36913 : Nat).testBit i.val) :=
  Core.mk_realises 36913 (dec_true fact218) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_true fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact244, realises82⟩
-- 00001100000000000001000: sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524336 : Nat).testBit i.val) :=
  Core.mk_realises 524336 (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_true fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact268, realises136⟩
-- 10001100000000000001000: sum(poset-two-zeros, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524337 : Nat).testBit i.val) :=
  Core.mk_realises 524337 (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_true fact273) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact292, realises137⟩
-- 11001100000000000001000: sum(two-limit-sequence, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524339 : Nat).testBit i.val) :=
  Core.mk_realises 524339 (dec_true fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_true fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524339 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact316, realises138⟩
-- 00001100000010000001000: open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact317, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (528432 : Nat).testBit i.val) :=
  Core.mk_realises 528432 (dec_false fact317) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact344, realises149⟩
-- 10001100000010000001000: open-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact345, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (528433 : Nat).testBit i.val) :=
  Core.mk_realises 528433 (dec_true fact345) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_true fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact369, realises150⟩
-- 00001100000000010001000: sum(nat-top-scott, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557104 : Nat).testBit i.val) :=
  Core.mk_realises 557104 (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_true fact374) (dec_true fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_true fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_true fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557104 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact393, realises171⟩
-- 10001100000000010001000: sum(rationals, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (557105 : Nat).testBit i.val) :=
  Core.mk_realises 557105 (dec_true fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact398) (dec_true fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_true fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557105 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact417, realises172⟩
-- 11101100000000010001000: free-ultrafilter-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness174 : (TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) ∧ (¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨Shared00.fact399, Shared00.fact367, Shared00.fact382, Shared00.fact404, Shared00.fact393, Shared00.fact391, Shared00.fact402, Shared00.fact370, Shared00.fact400, Shared00.fact374, Shared00.fact373, Shared00.fact392, Shared00.fact384, Shared00.fact372, Shared00.fact385, Shared00.fact383, Shared00.fact398, Shared00.fact406, Shared00.fact394, Shared00.fact376, Shared00.fact397, Shared00.fact401, Shared00.fact380⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises174 : Core.studyRow (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) = (fun i ↦ (557111 : Nat).testBit i.val) :=
  Core.mk_realises 557111 (dec_true Shared00.fact399) (dec_true Shared00.fact367) (dec_true Shared00.fact382) (dec_false Shared00.fact404) (dec_true Shared00.fact393) (dec_true Shared00.fact391) (dec_false Shared00.fact402) (dec_false Shared00.fact370) (dec_false Shared00.fact400) (dec_false Shared00.fact374) (dec_false Shared00.fact373) (dec_false Shared00.fact392) (dec_false Shared00.fact384) (dec_false Shared00.fact372) (dec_false Shared00.fact385) (dec_true Shared00.fact383) (dec_false Shared00.fact398) (dec_false Shared00.fact406) (dec_false Shared00.fact394) (dec_true Shared00.fact376) (dec_false Shared00.fact397) (dec_false Shared00.fact401) (dec_false Shared00.fact380)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow174 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)), inferInstance, Shared00.fact403, realises174⟩
-- 00001100000010010001000: open-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact418, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (561200 : Nat).testBit i.val) :=
  Core.mk_realises 561200 (dec_false fact418) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_true fact423) (dec_true fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_true fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact442, realises187⟩
-- 10001100000010010001000: open-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness188 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared00.fact592, Shared00.fact594, fact128, fact133, Shared00.fact585, Shared00.fact595, Shared00.fact591, fact138, fact140, fact142, fact144, Shared00.fact583, fact130, Shared00.fact587, fact149, fact151, fact153, fact160, fact162, Shared00.fact584, Shared00.fact586, Shared00.fact590, Shared00.fact581⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises188 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (561201 : Nat).testBit i.val) :=
  Core.mk_realises 561201 (dec_true Shared00.fact592) (dec_false Shared00.fact594) (dec_false fact128) (dec_false fact133) (dec_true Shared00.fact585) (dec_true Shared00.fact595) (dec_false Shared00.fact591) (dec_false fact138) (dec_false fact140) (dec_false fact142) (dec_false fact144) (dec_false Shared00.fact583) (dec_true fact130) (dec_false Shared00.fact587) (dec_false fact149) (dec_true fact151) (dec_false fact153) (dec_false fact160) (dec_false fact162) (dec_true Shared00.fact584) (dec_false Shared00.fact586) (dec_false Shared00.fact590) (dec_false Shared00.fact581)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow188 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared00.fact593, realises188⟩
-- 00000000000000000000100: sum(half-disc, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact456, fact463, fact472, fact474, fact482, fact485, fact486, fact487, fact488, fact490, fact491, fact493, fact497, fact499, fact504, fact505⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  Core.mk_realises 1048576 (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact456) (dec_false fact463) (dec_false fact472) (dec_false fact474) (dec_false fact482) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact490) (dec_false fact491) (dec_false fact493) (dec_false fact497) (dec_true fact499) (dec_false fact504) (dec_false fact505)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact507, realises211⟩
-- 10000000000000000000100: sum(half-disc, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  Core.mk_realises 1048577 (dec_true fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_true fact528) (dec_false fact529) (dec_false fact530)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact531, realises212⟩
-- 00001000000000000000100: sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact532, fact533, fact534, fact535, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact548, fact550, fact552, fact554, fact556, fact558, fact559, fact560, fact562, fact564, fact566, fact567⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  Core.mk_realises 1048592 (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_true fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact548) (dec_false fact550) (dec_false fact552) (dec_false fact554) (dec_false fact556) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact562) (dec_true fact564) (dec_false fact566) (dec_false fact567)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact569, realises213⟩
-- 10001000000000000000100: sum(half-disc, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  Core.mk_realises 1048593 (dec_true fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_true fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_true fact590) (dec_false fact591) (dec_false fact592)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact593, realises214⟩
-- 11001000000000000000100: sum(half-disc, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  Core.mk_realises 1048595 (dec_true fact594) (dec_true fact595) (dec_false fact596) (dec_false fact597) (dec_true fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_true fact614) (dec_false fact615) (dec_false fact616)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact617, realises215⟩
-- 00000000000010000000100: open-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact618, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  Core.mk_realises 1052672 (dec_false fact618) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_true fact639) (dec_false fact640) (dec_false fact641)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact642, realises220⟩
-- 10000000000010000000100: open-extension(sum(half-disc, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact643, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  Core.mk_realises 1052673 (dec_true fact643) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_true fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact667, realises221⟩
-- 00001000000010000000100: open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact668, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  Core.mk_realises 1052688 (dec_false fact668) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_true fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_true fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_true fact690) (dec_false fact691) (dec_false fact692)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact693, realises222⟩
-- 10001000000010000000100: open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact694, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  Core.mk_realises 1052689 (dec_true fact694) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_true fact715) (dec_false fact716) (dec_false fact717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact718, realises223⟩
-- 00000000000000010000100: sum(half-disc, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness263 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises263 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  Core.mk_realises 1081344 (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_true fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_true fact740) (dec_false fact741) (dec_false fact742)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact743, realises263⟩
-- 10000000000000010000100: sum(half-disc, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness264 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises264 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  Core.mk_realises 1081345 (dec_true fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_true fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_true fact764) (dec_false fact765) (dec_false fact766)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact767, realises264⟩
-- 00001000000000010000100: sum(half-disc, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness265 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises265 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  Core.mk_realises 1081360 (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_true fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact791, realises265⟩
-- 10001000000000010000100: sum(half-disc, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness266 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises266 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  Core.mk_realises 1081361 (dec_true fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_true fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_false fact813) (dec_false fact814)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact815, realises266⟩
-- 11001000000000010000100: sum(half-disc, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness267 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises267 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  Core.mk_realises 1081363 (dec_true fact816) (dec_true fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_true fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_true fact836) (dec_false fact837) (dec_false fact838)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, fact839, realises267⟩
-- 00000000000010010000100: open-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness272 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact840, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises272 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  Core.mk_realises 1085440 (dec_false fact840) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact861) (dec_false fact862) (dec_false fact863)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact864, realises272⟩
-- 00001000000010010000100: open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness274 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact865, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises274 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  Core.mk_realises 1085456 (dec_false fact865) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_true fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_true fact878) (dec_false fact879) (dec_false fact880) (dec_true fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_true fact886) (dec_false fact887) (dec_false fact888)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact889, realises274⟩
-- 10001000000010010000100: open-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness275 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact890, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises275 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  Core.mk_realises 1085457 (dec_true fact890) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_true fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_true fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_true fact911) (dec_false fact912) (dec_false fact913)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact914, realises275⟩
-- 10001110000101000000001: product(gillman-jerison-lambda, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness532 : (TopologyByExample.TDSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact918, fact921, fact922, fact923, fact925, fact928, fact930, fact933, fact935, fact938, fact939, fact942, fact946, fact947, fact953, fact954, fact956, fact957, fact960, fact963, fact964, fact965, fact969⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises532 : Core.studyRow ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  Core.mk_realises 4204657 (dec_true fact918) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_true fact925) (dec_true fact928) (dec_true fact930) (dec_false fact933) (dec_false fact935) (dec_false fact938) (dec_false fact939) (dec_true fact942) (dec_false fact946) (dec_true fact947) (dec_false fact953) (dec_false fact954) (dec_false fact956) (dec_false fact957) (dec_false fact960) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_true fact969)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow532 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact971, realises532⟩
-- 10001110000101010000001: closed-extension(gillman-jerison-lambda)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness615 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) := ⟨fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises615 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)) = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  Core.mk_realises 4237425 (dec_true fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_true fact976) (dec_true fact977) (dec_true fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_true fact983) (dec_false fact984) (dec_true fact985) (dec_false fact986) (dec_true fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_true fact995)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow615 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)), inferInstance, fact996, realises615⟩
-- 11111110000101010000001: gillman-jerison-lambda
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness616 : (TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda) ∧ (T1Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda) ∧ (T2Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(CompactSpace TopologyByExample.GillmanJerisonLambda)) ∧ (LocallyCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Finite TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Countable TopologyByExample.GillmanJerisonLambda)) ∧ (¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (BaireSpace TopologyByExample.GillmanJerisonLambda) := ⟨fact917, fact916, fact926, fact915, fact924, fact927, fact929, fact932, fact934, fact937, fact936, fact941, fact945, fact940, fact952, fact987, fact955, fact951, fact959, fact962, fact931, fact958, fact968⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises616 : Core.studyRow (TopologyByExample.GillmanJerisonLambda) = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  Core.mk_realises 4237439 (dec_true fact917) (dec_true fact916) (dec_true fact926) (dec_true fact915) (dec_true fact924) (dec_true fact927) (dec_true fact929) (dec_false fact932) (dec_false fact934) (dec_false fact937) (dec_false fact936) (dec_true fact941) (dec_false fact945) (dec_true fact940) (dec_false fact952) (dec_true fact987) (dec_false fact955) (dec_false fact951) (dec_false fact959) (dec_false fact962) (dec_false fact931) (dec_false fact958) (dec_true fact968)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow616 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.GillmanJerisonLambda), inferInstance, fact970, realises616⟩
-- 00001100000000000001001: closed-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness677 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises677 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  Core.mk_realises 4718640 (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_true fact1001) (dec_true fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_true fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow677 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1020, realises677⟩
-- 10001100000000000001001: closed-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness678 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises678 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  Core.mk_realises 4718641 (dec_true fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_true fact1025) (dec_true fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_true fact1040) (dec_false fact1041) (dec_false fact1042) (dec_true fact1043)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow678 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1044, realises678⟩
-- 00001100000010000001001: closed-extension(open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness688 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1045, fact1046, fact1048, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1047, fact1064, fact1071, fact1072, fact1073, fact1069, fact1074, fact1075⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises688 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  Core.mk_realises 4722736 (dec_false fact1045) (dec_false fact1046) (dec_false fact1048) (dec_false fact1052) (dec_true fact1053) (dec_true fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_true fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1047) (dec_false fact1064) (dec_false fact1071) (dec_false fact1072) (dec_true fact1073) (dec_false fact1069) (dec_false fact1074) (dec_true fact1075)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow688 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1076, realises688⟩
-- 10001100000010000001001: closed-extension(open-extension(sum(poset-two-zeros, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness689 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1077, fact1086, fact1088, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1087, fact1104, fact1107, fact1108, fact1078, fact1084, fact1109, fact1110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises689 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  Core.mk_realises 4722737 (dec_true fact1077) (dec_false fact1086) (dec_false fact1088) (dec_false fact1092) (dec_true fact1093) (dec_true fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_true fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1087) (dec_false fact1104) (dec_false fact1107) (dec_false fact1108) (dec_true fact1078) (dec_false fact1084) (dec_false fact1109) (dec_true fact1110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow689 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1111, realises689⟩
-- 00001100000000010001001: closed-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness707 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises707 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  Core.mk_realises 4751408 (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_true fact1116) (dec_true fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow707 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751408 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1135, realises707⟩
-- 10001100000000010001001: closed-extension(free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness708 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) := ⟨fact1136, fact1142, fact1144, fact1146, fact1147, fact1148, fact1145, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1161, fact1162, fact1163, fact1164, fact1159, fact1165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises708 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  Core.mk_realises 4751409 (dec_true fact1136) (dec_false fact1142) (dec_false fact1144) (dec_false fact1146) (dec_true fact1147) (dec_true fact1148) (dec_false fact1145) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_false fact1158) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163) (dec_false fact1164) (dec_false fact1159) (dec_true fact1165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow708 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact1166, realises708⟩
-- 00001100000010010001001: closed-extension(open-extension(sum(nat-top-scott, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness720 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact1167, fact1168, fact1170, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1194, fact1195, fact1196, fact1192, fact1197, fact1198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises720 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  Core.mk_realises 4755504 (dec_false fact1167) (dec_false fact1168) (dec_false fact1170) (dec_false fact1174) (dec_true fact1175) (dec_true fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_true fact1183) (dec_false fact1184) (dec_false fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1194) (dec_false fact1195) (dec_true fact1196) (dec_false fact1192) (dec_false fact1197) (dec_true fact1198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow720 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755504 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1199, realises720⟩
-- 10001100000010010001001: closed-extension(open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness721 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact1200, fact1209, fact1211, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1234, fact1235, fact1201, fact1207, fact1236, fact1237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises721 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  Core.mk_realises 4755505 (dec_true fact1200) (dec_false fact1209) (dec_false fact1211) (dec_false fact1218) (dec_true fact1219) (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_false fact1231) (dec_false fact1234) (dec_false fact1235) (dec_true fact1201) (dec_false fact1207) (dec_false fact1236) (dec_true fact1237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow721 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755505 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact1238, realises721⟩
-- 00000000000000000000101: closed-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness741 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises741 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  Core.mk_realises 5242880 (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_false fact1260) (dec_true fact1261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow741 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1262, realises741⟩
-- 10000000000000000000101: sum(half-disc, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness742 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises742 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  Core.mk_realises 5242881 (dec_true fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_true fact1283) (dec_false fact1284) (dec_true fact1286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow742 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1287, realises742⟩
-- 00001000000000000000101: closed-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness743 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises743 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  Core.mk_realises 5242896 (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_true fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_true fact1308) (dec_false fact1309) (dec_true fact1310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow743 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1311, realises743⟩
-- 10001000000000000000101: closed-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness744 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises744 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  Core.mk_realises 5242897 (dec_true fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_true fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_false fact1333) (dec_true fact1334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow744 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1335, realises744⟩
-- 00001110000000000000101: sum(half-disc, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness745 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1336, fact1337, fact1338, fact1339, fact1340, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises745 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  Core.mk_realises 5242992 (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_true fact1342) (dec_true fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_true fact1357) (dec_false fact1358) (dec_true fact1359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow745 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1360, realises745⟩
-- 10001110000000000000101: product(half-disc, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness746 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises746 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  Core.mk_realises 5242993 (dec_true fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_true fact1366) (dec_true fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_false fact1382) (dec_true fact1383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow746 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1384, realises746⟩
-- 11001110000000000000101: product(half-disc, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness747 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1385, fact1386, fact1387, fact1388, fact537, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact547, fact549, fact551, fact553, fact555, fact557, fact1395, fact1396, fact561, fact563, fact565, fact1397⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises747 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  Core.mk_realises 5242995 (dec_true fact1385) (dec_true fact1386) (dec_false fact1387) (dec_false fact1388) (dec_true fact537) (dec_true fact1389) (dec_true fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact547) (dec_false fact549) (dec_false fact551) (dec_false fact553) (dec_false fact555) (dec_false fact557) (dec_false fact1395) (dec_false fact1396) (dec_false fact561) (dec_true fact563) (dec_false fact565) (dec_true fact1397)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow747 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact568, realises747⟩
-- 00000000000010000000101: closed-extension(open-extension(sum(half-disc, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness749 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1398, fact1400, fact1402, fact1406, fact1399, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1401, fact1417, fact1421, fact1422, fact1423, fact1424, fact1419, fact1425⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises749 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  Core.mk_realises 5246976 (dec_false fact1398) (dec_false fact1400) (dec_false fact1402) (dec_false fact1406) (dec_false fact1399) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1401) (dec_false fact1417) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_true fact1424) (dec_false fact1419) (dec_true fact1425)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow749 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1426, realises749⟩
-- 10000000000010000000101: open-extension(sum(half-disc, product(closed-ray-omega-one, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness750 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1427, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises750 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  Core.mk_realises 5246977 (dec_true fact1427) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_false fact1449) (dec_true fact1450)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow750 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1451, realises750⟩
-- 00001000000010000000101: closed-extension(open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness751 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1452, fact1453, fact1455, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1454, fact1471, fact1475, fact1476, fact1477, fact1478, fact1473, fact1479⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises751 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  Core.mk_realises 5246992 (dec_false fact1452) (dec_false fact1453) (dec_false fact1455) (dec_false fact1459) (dec_true fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_true fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1454) (dec_false fact1471) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_true fact1478) (dec_false fact1473) (dec_true fact1479)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow751 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1480, realises751⟩
-- 10001000000010000000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness752 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1481, fact1499, fact1501, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1500, fact1516, fact1519, fact1520, fact1521, fact1522, fact1517, fact1523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises752 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  Core.mk_realises 5246993 (dec_true fact1481) (dec_false fact1499) (dec_false fact1501) (dec_false fact1504) (dec_true fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1500) (dec_false fact1516) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_true fact1522) (dec_false fact1517) (dec_true fact1523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow752 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1524, realises752⟩
-- 00001110000010000000101: open-extension(sum(half-disc, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness753 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1525, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises753 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  Core.mk_realises 5247088 (dec_false fact1525) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_true fact1530) (dec_true fact1531) (dec_true fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_false fact1547) (dec_true fact1548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow753 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1549, realises753⟩
-- 10001110000010000000101: open-extension(product(half-disc, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness754 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises754 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  Core.mk_realises 5247089 (dec_true fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_true fact1554) (dec_true fact1555) (dec_true fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_true fact1570) (dec_false fact1571) (dec_true fact1572)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow754 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1573, realises754⟩
-- 10001000000111000000101: closed-extension(sum(helly-space, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness771 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1574, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises771 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  Core.mk_realises 5257233 (dec_true fact1574) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_true fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_true fact1596) (dec_false fact1597) (dec_true fact1598)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow771 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1599, realises771⟩
-- 11001110000111000000101: product(helly-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness774 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1600, fact1601, fact1602, fact1603, Shared03.fact842, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, Shared03.fact838, Shared03.fact823, Shared03.fact845, Shared03.fact833, Shared03.fact821, Shared03.fact846, fact1610, fact1611, Shared03.fact839, Shared03.fact844, Shared03.fact849, fact1612⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises774 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  Core.mk_realises 5257331 (dec_true fact1600) (dec_true fact1601) (dec_false fact1602) (dec_false fact1603) (dec_true Shared03.fact842) (dec_true fact1604) (dec_true fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_true Shared03.fact838) (dec_true Shared03.fact823) (dec_true Shared03.fact845) (dec_false Shared03.fact833) (dec_false Shared03.fact821) (dec_false Shared03.fact846) (dec_false fact1610) (dec_false fact1611) (dec_false Shared03.fact839) (dec_true Shared03.fact844) (dec_false Shared03.fact849) (dec_true fact1612)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow774 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared03.fact851, realises774⟩
-- 00000000000000010000101: closed-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness810 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises810 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  Core.mk_realises 5275648 (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_true fact1633) (dec_false fact1634) (dec_true fact1635)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow810 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1636, realises810⟩
-- 10000000000000010000101: sum(half-disc, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness811 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises811 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  Core.mk_realises 5275649 (dec_true fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_true fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_true fact1657) (dec_false fact1658) (dec_true fact1659)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow811 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1660, realises811⟩
-- 00001000000000010000101: closed-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness812 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises812 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  Core.mk_realises 5275664 (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_true fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_true fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_true fact1681) (dec_false fact1682) (dec_true fact1683)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow812 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1684, realises812⟩
-- 10001000000000010000101: closed-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness813 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises813 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  Core.mk_realises 5275665 (dec_true fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_true fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_true fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_true fact1705) (dec_false fact1706) (dec_true fact1707)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow813 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1708, realises813⟩
-- 00001110000000010000101: sum(half-disc, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness814 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises814 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  Core.mk_realises 5275760 (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_true fact1713) (dec_true fact1714) (dec_true fact1715) (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_true fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_true fact1729) (dec_false fact1730) (dec_true fact1731)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow814 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1732, realises814⟩
-- 10001110000000010000101: closed-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness815 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) := ⟨fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises815 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  Core.mk_realises 5275761 (dec_true fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_true fact1737) (dec_true fact1738) (dec_true fact1739) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_true fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_true fact1753) (dec_false fact1754) (dec_true fact1755)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow815 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)), inferInstance, fact1756, realises815⟩
-- 11111110000000010000101: half-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness816 : (TopologyByExample.TDSpace TopologyByExample.HalfDisc) ∧ (T1Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSpace TopologyByExample.HalfDisc) ∧ (T2Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.DSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.SoberSpace TopologyByExample.HalfDisc) ∧ (¬(AlexandrovDiscrete TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(CompactSpace TopologyByExample.HalfDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(PrespectralSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HalfDisc) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HalfDisc)) ∧ (¬(Finite TopologyByExample.HalfDisc)) ∧ (¬(Countable TopologyByExample.HalfDisc)) ∧ (FirstCountableTopology TopologyByExample.HalfDisc) ∧ (¬(SecondCountableTopology TopologyByExample.HalfDisc)) ∧ (BaireSpace TopologyByExample.HalfDisc) := ⟨fact461, fact460, fact465, fact477, fact536, fact1341, fact478, fact455, fact462, fact471, fact473, fact481, fact484, fact480, fact470, fact734, fact489, fact469, fact492, fact496, fact498, fact503, fact1285⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises816 : Core.studyRow (TopologyByExample.HalfDisc) = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  Core.mk_realises 5275775 (dec_true fact461) (dec_true fact460) (dec_true fact465) (dec_true fact477) (dec_true fact536) (dec_true fact1341) (dec_true fact478) (dec_false fact455) (dec_false fact462) (dec_false fact471) (dec_false fact473) (dec_false fact481) (dec_false fact484) (dec_false fact480) (dec_false fact470) (dec_true fact734) (dec_false fact489) (dec_false fact469) (dec_false fact492) (dec_false fact496) (dec_true fact498) (dec_false fact503) (dec_true fact1285)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow816 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HalfDisc), inferInstance, fact506, realises816⟩
-- 00000000000010010000101: closed-extension(open-extension(sum(half-disc, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness818 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1757, fact1759, fact1761, fact1765, fact1758, fact1760, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1780, fact1781, fact1782, fact1783, fact1778, fact1784⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises818 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  Core.mk_realises 5279744 (dec_false fact1757) (dec_false fact1759) (dec_false fact1761) (dec_false fact1765) (dec_false fact1758) (dec_false fact1760) (dec_false fact1766) (dec_false fact1767) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_true fact1772) (dec_false fact1773) (dec_false fact1774) (dec_true fact1775) (dec_false fact1776) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782) (dec_true fact1783) (dec_false fact1778) (dec_true fact1784)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow818 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1785, realises818⟩
-- 10000000000010010000101: open-extension(sum(half-disc, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness819 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1786, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises819 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  Core.mk_realises 5279745 (dec_true fact1786) (dec_false fact1788) (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_false fact1798) (dec_true fact1799) (dec_false fact1800) (dec_false fact1801) (dec_true fact1802) (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_true fact1807) (dec_false fact1808) (dec_true fact1809)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow819 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1810, realises819⟩
-- 00001000000010010000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness820 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1811, fact1812, fact1814, fact1818, fact1819, fact1813, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1834, fact1835, fact1836, fact1837, fact1832, fact1838⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises820 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  Core.mk_realises 5279760 (dec_false fact1811) (dec_false fact1812) (dec_false fact1814) (dec_false fact1818) (dec_true fact1819) (dec_false fact1813) (dec_false fact1820) (dec_false fact1821) (dec_false fact1822) (dec_false fact1823) (dec_false fact1824) (dec_false fact1825) (dec_true fact1826) (dec_false fact1827) (dec_false fact1828) (dec_true fact1829) (dec_false fact1830) (dec_false fact1834) (dec_false fact1835) (dec_false fact1836) (dec_true fact1837) (dec_false fact1832) (dec_true fact1838)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow820 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1839, realises820⟩
-- 10001000000010010000101: closed-extension(open-extension(sum(half-disc, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness821 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1840, fact1852, fact1854, fact1857, fact1858, fact1853, fact1859, fact1860, fact1861, fact1862, fact1863, fact1864, fact1865, fact1866, fact1867, fact1868, fact1869, fact1872, fact1873, fact1874, fact1875, fact1870, fact1876⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises821 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  Core.mk_realises 5279761 (dec_true fact1840) (dec_false fact1852) (dec_false fact1854) (dec_false fact1857) (dec_true fact1858) (dec_false fact1853) (dec_false fact1859) (dec_false fact1860) (dec_false fact1861) (dec_false fact1862) (dec_false fact1863) (dec_false fact1864) (dec_true fact1865) (dec_false fact1866) (dec_false fact1867) (dec_true fact1868) (dec_false fact1869) (dec_false fact1872) (dec_false fact1873) (dec_false fact1874) (dec_true fact1875) (dec_false fact1870) (dec_true fact1876)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow821 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1877, realises821⟩
-- 00001110000010010000101: open-extension(sum(half-disc, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness822 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1878, fact1880, fact1881, fact1882, fact1883, fact1884, fact1885, fact1886, fact1887, fact1888, fact1889, fact1890, fact1891, fact1892, fact1893, fact1894, fact1895, fact1896, fact1897, fact1898, fact1899, fact1900, fact1901⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises822 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  Core.mk_realises 5279856 (dec_false fact1878) (dec_false fact1880) (dec_false fact1881) (dec_false fact1882) (dec_true fact1883) (dec_true fact1884) (dec_true fact1885) (dec_false fact1886) (dec_false fact1887) (dec_false fact1888) (dec_false fact1889) (dec_false fact1890) (dec_true fact1891) (dec_false fact1892) (dec_false fact1893) (dec_true fact1894) (dec_false fact1895) (dec_false fact1896) (dec_false fact1897) (dec_false fact1898) (dec_true fact1899) (dec_false fact1900) (dec_true fact1901)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow822 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1902, realises822⟩
-- 10001110000010010000101: open-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness823 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) := ⟨fact1903, fact1904, fact1905, fact1906, fact1907, fact1908, fact1909, fact1910, fact1911, fact1912, fact1913, fact1914, fact1915, fact1916, fact1917, fact1918, fact1919, fact1920, fact1921, fact1922, fact1923, fact1924, fact1925⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises823 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  Core.mk_realises 5279857 (dec_true fact1903) (dec_false fact1904) (dec_false fact1905) (dec_false fact1906) (dec_true fact1907) (dec_true fact1908) (dec_true fact1909) (dec_false fact1910) (dec_false fact1911) (dec_false fact1912) (dec_false fact1913) (dec_false fact1914) (dec_true fact1915) (dec_false fact1916) (dec_false fact1917) (dec_true fact1918) (dec_false fact1919) (dec_false fact1920) (dec_false fact1921) (dec_false fact1922) (dec_true fact1923) (dec_false fact1924) (dec_true fact1925)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow823 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)), inferInstance, fact1926, realises823⟩
-- 11111110000111010000101: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness843 : (TopologyByExample.TDSpace TopologyByExample.Helly.Space) ∧ (T1Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.Helly.Space) ∧ (T2Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.DSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.Helly.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace TopologyByExample.Helly.Space) ∧ (LocallyCompactSpace TopologyByExample.Helly.Space) ∧ (¬(PrespectralSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (¬(SecondCountableTopology TopologyByExample.Helly.Space)) ∧ (BaireSpace TopologyByExample.Helly.Space) := ⟨Shared03.fact1163, Shared03.fact840, Shared03.fact825, Shared03.fact824, Shared03.fact841, Shared02.fact372, Shared02.fact370, Shared03.fact1161, Shared03.fact1181, Shared03.fact1165, Shared03.fact1164, Shared03.fact837, Shared03.fact822, Shared03.fact836, Shared03.fact832, Shared02.fact353, Shared03.fact1179, Shared03.fact831, Shared03.fact1174, Shared03.fact1159, Shared03.fact843, Shared03.fact848, Shared02.fact351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises843 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  Core.mk_realises 5290111 (dec_true Shared03.fact1163) (dec_true Shared03.fact840) (dec_true Shared03.fact825) (dec_true Shared03.fact824) (dec_true Shared03.fact841) (dec_true Shared02.fact372) (dec_true Shared02.fact370) (dec_false Shared03.fact1161) (dec_false Shared03.fact1181) (dec_false Shared03.fact1165) (dec_false Shared03.fact1164) (dec_true Shared03.fact837) (dec_true Shared03.fact822) (dec_true Shared03.fact836) (dec_false Shared03.fact832) (dec_true Shared02.fact353) (dec_false Shared03.fact1179) (dec_false Shared03.fact831) (dec_false Shared03.fact1174) (dec_false Shared03.fact1159) (dec_true Shared03.fact843) (dec_false Shared03.fact848) (dec_true Shared02.fact351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow843 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, Shared03.fact850, realises843⟩
-- 00000000000101000001110: product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1123 : (¬(TopologyByExample.TDSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T1Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T2Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(CompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (LocallyCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(PrespectralSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(Finite (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (Countable (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (FirstCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (SecondCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(BaireSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) := ⟨fact1932, fact1937, fact1943, fact1946, fact1948, fact1949, fact1955, fact1957, fact1959, fact1961, fact1963, fact1966, fact1970, fact1972, fact1974, fact1976, fact1978, fact1981, fact1983, fact1985, fact1989, fact1991, fact1992⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1123 : Core.studyRow (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  Core.mk_realises 3680256 (dec_false fact1932) (dec_false fact1937) (dec_false fact1943) (dec_false fact1946) (dec_false fact1948) (dec_false fact1949) (dec_false fact1955) (dec_false fact1957) (dec_false fact1959) (dec_false fact1961) (dec_false fact1963) (dec_true fact1966) (dec_false fact1970) (dec_true fact1972) (dec_false fact1974) (dec_false fact1976) (dec_false fact1978) (dec_false fact1981) (dec_false fact1983) (dec_true fact1985) (dec_true fact1989) (dec_true fact1991) (dec_false fact1992)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)), inferInstance, fact1995, realises1123⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
