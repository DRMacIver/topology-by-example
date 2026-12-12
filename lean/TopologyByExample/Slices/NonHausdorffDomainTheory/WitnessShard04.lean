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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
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
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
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
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.CompactHausdorffProperties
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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp4 := TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp11 := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp12 := ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp16 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp18 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp24 := (TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp28 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp29 := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp32 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp33 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp34 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp36 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp37 := (TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp39 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp40 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp41 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp42 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp43 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp44 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp45 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp46 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp47 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp48 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp49 := (TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp50 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp51 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp52 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp53 := (TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp54 := (TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp55 := (TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp56 := (TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp57 := TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)
private noncomputable abbrev sp58 := (TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp59 := TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp60 := (TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp61 := TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp62 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp63 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp64 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp65 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp66 := TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp67 := TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp68 := (TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp69 := (TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic50 _ _ _ Shared01.fact988 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp18)) :=
  propLogic50 _ _ _ Shared01.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic50 _ _ _ Shared01.fact986 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp18)) :=
  propLogic51 _ _ _ Shared00.fact393 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp18) :=
  propLogic53 _ _ _ Shared01.fact476 Shared01.fact983 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic53 _ _ _ Shared01.fact471 Shared01.fact993 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact487 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1211 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1232 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1214 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1213 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact473 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact12 : ¬(CompactSpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact457 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact472 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1221 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic50 _ _ _ Shared01.fact980 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1230 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic51 _ _ _ Shared00.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact18 : ¬(Finite (sp18)) :=
  propLogic51 _ _ _ Shared01.fact1226 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact19 : ¬(Countable (sp18)) :=
  propLogic50 _ _ _ Shared01.fact982 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp18)) :=
  propLogic51 _ _ _ Shared01.fact480 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp18)) :=
  propLogic51 _ _ _ Shared01.fact485 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : ¬(BaireSpace (sp18)) :=
  propLogic51 _ _ _ Shared01.fact462 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact23 : T0Space (sp18) :=
  propLogic53 _ _ _ Shared01.fact491 Shared01.fact989 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp46) :=
  propLogic52 _ _ _ Shared02.fact860 Shared01.fact489 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact25 : T1Space (sp46) :=
  propLogic52 _ _ _ Shared02.fact859 Shared01.fact452 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic26 _ _ _ Shared01.fact1291 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact27 : ¬(T2Space (sp46)) :=
  propLogic35 _ _ _ Shared00.fact393 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact28 : TopologyByExample.DSpace (sp46) :=
  propLogic52 _ _ _ Shared01.fact953 Shared01.fact476 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact29 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic52 _ _ _ Shared01.fact1293 Shared01.fact471 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic35 _ _ _ Shared01.fact487 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic35 _ _ _ Shared01.fact1211 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic35 _ _ _ Shared01.fact1232 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic35 _ _ _ Shared01.fact1214 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic35 _ _ _ Shared01.fact1213 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic35 _ _ _ Shared01.fact473 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact36 : ¬(CompactSpace (sp46)) :=
  propLogic35 _ _ _ Shared01.fact457 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact37 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic35 _ _ _ Shared01.fact472 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact38 : ¬(PrespectralSpace (sp46)) :=
  propLogic35 _ _ _ Shared01.fact1221 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic26 _ _ _ Shared02.fact863 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic35 _ _ _ Shared01.fact1230 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic35 _ _ _ Shared00.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact42 : ¬(Finite (sp46)) :=
  propLogic35 _ _ _ Shared01.fact1226 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact43 : ¬(Countable (sp46)) :=
  propLogic26 _ _ _ Shared02.fact874 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact44 : ¬(FirstCountableTopology (sp46)) :=
  propLogic35 _ _ _ Shared01.fact480 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact45 : ¬(SecondCountableTopology (sp46)) :=
  propLogic35 _ _ _ Shared01.fact485 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact46 : ¬(BaireSpace (sp46)) :=
  propLogic35 _ _ _ Shared01.fact462 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact47 : T0Space (sp46) :=
  propLogic52 _ _ _ Shared02.fact892 Shared01.fact491 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact48 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic29 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp18)))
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
private theorem condition52 : Nonempty (sp18) := by
  have h106 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := condition51
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := h106
  have h100 : Nonempty (sp18) := inferInstance
  exact h100
private theorem fact53 : ¬(T1Space (sp6)) :=
  have _h107 : Nonempty (sp18) := condition52
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp18)))
private theorem fact54 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h110 : Nonempty (sp18) := condition52
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp18)))
private theorem fact55 : ¬(T2Space (sp6)) :=
  have _h113 : Nonempty (sp18) := condition52
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp18)))
private theorem fact56 : TopologyByExample.DSpace (sp6) :=
  propLogic6 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp18)))
private theorem fact57 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic6 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp18)))
private theorem fact58 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic29 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp18)))
private theorem fact59 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic29 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp18)))
private theorem fact60 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic29 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp18)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic29 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp18)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic29 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp18)))
private theorem fact63 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic29 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp18)))
private theorem fact64 : CompactSpace (sp6) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp18)))
private theorem fact65 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic29 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp18)))
private theorem fact66 : ¬(PrespectralSpace (sp6)) :=
  propLogic29 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp18)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic29 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp18)))
private theorem fact68 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic29 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp18)))
private theorem fact69 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h142 : Nonempty (sp18) := condition52
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact70 : ¬(Finite (sp6)) :=
  propLogic29 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp18)))
private theorem fact71 : ¬(Countable (sp6)) :=
  propLogic29 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp18)))
private theorem fact72 : ¬(FirstCountableTopology (sp6)) :=
  propLogic29 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp18)))
private theorem fact73 : ¬(SecondCountableTopology (sp6)) :=
  propLogic29 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp18)))
private theorem fact74 : ¬(BaireSpace (sp6)) :=
  propLogic29 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp18)))
private theorem fact75 : T0Space (sp6) :=
  propLogic6 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp18)))
private theorem fact76 : TopologyByExample.TDSpace (sp23) :=
  propLogic6 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty (sp46) := by
  have h160 : Nonempty TopologyByExample.Telophase := condition49
  let : Nonempty TopologyByExample.Telophase := h160
  have h159 : Nonempty (sp46) := inferInstance
  exact h159
private theorem fact78 : ¬(T1Space (sp23)) :=
  have _h161 : Nonempty (sp46) := condition77
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact79 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h164 : Nonempty (sp46) := condition77
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact80 : ¬(T2Space (sp23)) :=
  have _h167 : Nonempty (sp46) := condition77
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact81 : TopologyByExample.DSpace (sp23) :=
  propLogic6 _ _ fact28 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact82 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic6 _ _ fact29 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact83 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic29 _ _ fact30 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact84 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic29 _ _ fact31 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact85 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic29 _ _ fact32 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact86 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic29 _ _ fact33 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact87 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic29 _ _ fact34 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact88 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic29 _ _ fact35 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact89 : CompactSpace (sp23) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact90 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic29 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact91 : ¬(PrespectralSpace (sp23)) :=
  propLogic29 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact92 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic29 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact93 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic29 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact94 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h196 : Nonempty (sp46) := condition77
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact95 : ¬(Finite (sp23)) :=
  propLogic29 _ _ fact42 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact96 : ¬(Countable (sp23)) :=
  propLogic29 _ _ fact43 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact97 : ¬(FirstCountableTopology (sp23)) :=
  propLogic29 _ _ fact44 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact98 : ¬(SecondCountableTopology (sp23)) :=
  propLogic29 _ _ fact45 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact99 : ¬(BaireSpace (sp23)) :=
  propLogic29 _ _ fact46 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact100 : T0Space (sp23) :=
  propLogic6 _ _ fact47 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact101 : ¬(T1Space (sp43)) :=
  propLogic26 _ _ _ Shared02.fact731 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact102 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic26 _ _ _ Shared02.fact907 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact103 : ¬(T2Space (sp43)) :=
  propLogic35 _ _ _ Shared00.fact393 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact104 : ¬(CompactSpace (sp43)) :=
  propLogic35 _ _ _ Shared01.fact457 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact105 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic35 _ _ _ Shared00.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact106 : TopologyByExample.TDSpace (sp37) :=
  propLogic52 _ _ _ Shared03.fact724 Shared01.fact489 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact107 : T1Space (sp37) :=
  propLogic52 _ _ _ Shared03.fact712 Shared01.fact452 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact108 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic26 _ _ _ Shared02.fact1202 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact109 : ¬(T2Space (sp37)) :=
  propLogic35 _ _ _ Shared00.fact393 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact110 : TopologyByExample.DSpace (sp37) :=
  propLogic52 _ _ _ Shared03.fact713 Shared01.fact476 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact111 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic52 _ _ _ Shared02.fact1209 Shared01.fact471 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact112 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic35 _ _ _ Shared01.fact487 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact113 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic35 _ _ _ Shared01.fact1211 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact114 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic35 _ _ _ Shared01.fact1232 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact115 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic35 _ _ _ Shared01.fact1214 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact116 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic35 _ _ _ Shared01.fact1213 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact117 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic35 _ _ _ Shared01.fact473 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact118 : ¬(CompactSpace (sp37)) :=
  propLogic35 _ _ _ Shared01.fact457 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact119 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic35 _ _ _ Shared01.fact472 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact120 : ¬(PrespectralSpace (sp37)) :=
  propLogic35 _ _ _ Shared01.fact1221 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact121 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic26 _ _ _ Shared03.fact699 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic35 _ _ _ Shared01.fact1230 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic35 _ _ _ Shared00.fact395 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact124 : ¬(Finite (sp37)) :=
  propLogic35 _ _ _ Shared01.fact1226 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact125 : Countable (sp37) :=
  propLogic52 _ _ _ Shared03.fact710 Shared01.fact451 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact126 : ¬(FirstCountableTopology (sp37)) :=
  propLogic35 _ _ _ Shared01.fact480 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact127 : ¬(SecondCountableTopology (sp37)) :=
  propLogic35 _ _ _ Shared01.fact485 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact128 : ¬(BaireSpace (sp37)) :=
  propLogic35 _ _ _ Shared01.fact462 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact129 : T0Space (sp37) :=
  propLogic52 _ _ _ Shared03.fact726 Shared01.fact491 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact130 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic27 _ _ _ Shared03.fact688 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact131 : ¬(T1Space (sp28)) :=
  propLogic27 _ _ _ Shared03.fact691 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact132 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic27 _ _ _ Shared03.fact681 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact133 : ¬(T2Space (sp28)) :=
  propLogic27 _ _ _ Shared03.fact692 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact134 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic27 _ _ _ Shared03.fact677 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact135 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic27 _ _ _ Shared03.fact693 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact136 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic27 _ _ _ Shared03.fact686 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact137 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
private theorem fact138 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact137 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact139 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
private theorem fact140 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact141 : ¬(TopologyByExample.PSpace TopologyByExample.HalfDisc) :=
  propLogic73 _ _ _ fact138 fact140 (fun _ _ ↦ «conditional_rule.p-space-connected-strongly-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact142 : ¬(AlexandrovDiscrete TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact141 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact143 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic32 _ _ _ fact142 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact144 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
private theorem fact145 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact144 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
private theorem fact146 : T25Space TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact145 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
private theorem fact147 : T2Space TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact146 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact148 : T1Space TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact147 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact149 : TopologyByExample.TDSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact148 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact150 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ _ fact149 fact142 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact151 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic32 _ _ _ fact150 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact152 : TopologyByExample.KCSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact147 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.HalfDisc)))
private theorem fact153 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
private theorem fact154 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact153 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
private theorem fact155 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact154 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact156 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact155 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact157 : ¬(PrespectralSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ _ fact152 fact156 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact158 : ¬(TopologyByExample.BSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact157 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact159 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic32 _ _ _ fact158 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact160 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic34 _ _ _ fact147 fact154 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact161 : ¬(LocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact160 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact162 : ¬(TopologyByExample.CSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact163 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic32 _ _ _ fact162 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact164 : TopologyByExample.SoberSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact147 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact165 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc) :=
  propLogic38 _ _ _ fact164 fact161 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact166 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic32 _ _ _ fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact167 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact139 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact168 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact167 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact169 : ¬(CompactSpace (sp28)) :=
  propLogic32 _ _ _ fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact170 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic32 _ _ _ fact161 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact171 : ¬(PrespectralSpace (sp28)) :=
  propLogic32 _ _ _ fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact172 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic27 _ _ _ Shared03.fact671 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact173 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact174 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic32 _ _ _ fact173 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact175 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic32 _ _ _ fact156 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact176 : ¬(Finite TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact177 : ¬(Finite (sp28)) :=
  propLogic32 _ _ _ fact176 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact178 : Cardinal.mk TopologyByExample.HalfDisc = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.halfDisc
private theorem fact179 : ¬(Cardinal.mk TopologyByExample.HalfDisc < Cardinal.continuum) :=
  propLogic39 _ _ fact178 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact180 : ¬(Countable TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)))
private theorem fact181 : ¬(Countable (sp28)) :=
  propLogic32 _ _ _ fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact182 : FirstCountableTopology TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.firstCountableTopology
private theorem fact183 : FirstCountableTopology (sp28) :=
  propLogic30 _ _ _ fact182 Shared03.fact680 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact184 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
private theorem fact185 : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic39 _ _ fact184 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact186 : ¬(LindelofSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.HalfDisc)))
private theorem fact187 : ¬(SecondCountableTopology TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact186 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HalfDisc)))
private theorem fact188 : ¬(SecondCountableTopology (sp28)) :=
  propLogic32 _ _ _ fact187 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact189 : ¬(BaireSpace (sp28)) :=
  propLogic27 _ _ _ Shared03.fact670 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact190 : T0Space TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact148 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact191 : T0Space (sp28) :=
  propLogic30 _ _ _ fact190 Shared03.fact689 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact192 : TopologyByExample.TDSpace (sp42) :=
  propLogic30 _ _ _ fact149 Shared02.fact891 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact193 : ¬(T1Space (sp42)) :=
  propLogic27 _ _ _ Shared02.fact894 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact194 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact883 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact195 : ¬(T2Space (sp42)) :=
  propLogic27 _ _ _ Shared02.fact896 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact196 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact876 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact197 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact897 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact198 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact890 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact199 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic32 _ _ _ fact142 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact200 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic32 _ _ _ fact150 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact201 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic32 _ _ _ fact158 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact202 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic32 _ _ _ fact162 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact203 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic32 _ _ _ fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact204 : ¬(CompactSpace (sp42)) :=
  propLogic32 _ _ _ fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact205 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic32 _ _ _ fact161 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact206 : ¬(PrespectralSpace (sp42)) :=
  propLogic32 _ _ _ fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact207 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact864 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact208 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic32 _ _ _ fact173 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact209 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic32 _ _ _ fact156 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact210 : ¬(Finite (sp42)) :=
  propLogic32 _ _ _ fact176 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact211 : ¬(Countable (sp42)) :=
  propLogic32 _ _ _ fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact212 : FirstCountableTopology (sp42) :=
  propLogic30 _ _ _ fact182 Shared02.fact881 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact213 : ¬(SecondCountableTopology (sp42)) :=
  propLogic32 _ _ _ fact187 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact214 : ¬(BaireSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact858 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact215 : T0Space (sp42) :=
  propLogic30 _ _ _ fact190 Shared02.fact893 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact216 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic27 _ _ _ Shared01.fact805 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact217 : ¬(T1Space (sp12)) :=
  propLogic27 _ _ _ Shared01.fact808 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact218 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic27 _ _ _ Shared01.fact800 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact219 : ¬(T2Space (sp12)) :=
  propLogic27 _ _ _ Shared01.fact809 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact220 : TopologyByExample.DSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact148 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact221 : TopologyByExample.DSpace (sp58) :=
  propLogic10 _ _ _ fact220 Shared03.fact338 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact222 : TopologyByExample.DSpace (sp12) :=
  propLogic30 _ _ _ fact221 Shared01.fact795 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact223 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic27 _ _ _ Shared01.fact810 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact224 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic27 _ _ _ Shared01.fact804 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact225 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic27 _ _ _ Shared01.fact784 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact226 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic27 _ _ _ Shared01.fact802 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic27 _ _ _ Shared01.fact785 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact228 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic27 _ _ _ Shared01.fact787 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition229 : Nonempty TopologyByExample.HalfDisc := by
  have h454 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition230 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h456 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h456
private theorem fact231 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  have _h455 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h457 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic32 _ _ _ fact165 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact232 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic32 _ _ _ fact231 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact233 : ¬(CompactSpace (sp58)) :=
  have _h462 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h463 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic32 _ _ _ fact168 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact234 : ¬(CompactSpace (sp12)) :=
  propLogic32 _ _ _ fact233 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact235 : ¬(LocallyCompactSpace (sp58)) :=
  have _h468 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h469 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic98 _ _ _ fact161 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact236 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic32 _ _ _ fact235 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact237 : ¬(PrespectralSpace (sp58)) :=
  have _h474 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h475 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic32 _ _ _ fact157 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact238 : ¬(PrespectralSpace (sp12)) :=
  propLogic32 _ _ _ fact237 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact239 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  have _h480 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h481 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic65 _ _ _ _ _ Shared03.fact331 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact240 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic32 _ _ _ fact239 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact241 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  have _h486 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h487 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact352 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact242 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic32 _ _ _ fact241 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact243 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic27 _ _ _ Shared01.fact811 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact244 : ¬(Finite (sp12)) :=
  propLogic27 _ _ _ Shared01.fact796 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact245 : ¬(Countable (sp58)) :=
  have _h496 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h497 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact334 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact246 : ¬(Countable (sp12)) :=
  propLogic32 _ _ _ fact245 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact247 : FirstCountableTopology (sp58) :=
  propLogic10 _ _ _ fact182 Shared03.fact347 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact248 : FirstCountableTopology (sp12) :=
  propLogic30 _ _ _ fact247 Shared01.fact799 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact249 : ¬(SecondCountableTopology (sp58)) :=
  have _h506 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic17 _ _ fact187 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact250 : ¬(SecondCountableTopology (sp12)) :=
  propLogic32 _ _ _ fact249 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact251 : ¬(BaireSpace (sp12)) :=
  propLogic27 _ _ _ Shared01.fact786 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact252 : T0Space (sp58) :=
  propLogic10 _ _ _ fact190 Shared03.fact369 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact253 : T0Space (sp12) :=
  propLogic30 _ _ _ fact252 Shared01.fact806 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact254 : TopologyByExample.TDSpace (sp34) :=
  propLogic53 _ _ _ fact149 Shared00.fact718 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact255 : ¬(T1Space (sp34)) :=
  propLogic50 _ _ _ Shared00.fact721 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact256 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic50 _ _ _ Shared00.fact707 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact257 : ¬(T2Space (sp34)) :=
  propLogic50 _ _ _ Shared00.fact723 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact258 : TopologyByExample.DSpace (sp34) :=
  propLogic53 _ _ _ fact220 Shared00.fact699 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact259 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic50 _ _ _ Shared00.fact724 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact260 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic50 _ _ _ Shared00.fact715 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact261 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic51 _ _ _ fact142 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact262 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic51 _ _ _ fact150 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact263 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic51 _ _ _ fact158 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact264 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic51 _ _ _ fact162 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact265 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic51 _ _ _ fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact266 : ¬(CompactSpace (sp34)) :=
  propLogic51 _ _ _ fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact267 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic51 _ _ _ fact161 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact268 : ¬(PrespectralSpace (sp34)) :=
  propLogic51 _ _ _ fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact269 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic50 _ _ _ Shared00.fact689 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact270 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic51 _ _ _ fact173 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact271 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic51 _ _ _ fact156 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact272 : ¬(Finite (sp34)) :=
  propLogic51 _ _ _ fact176 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact273 : ¬(Countable (sp34)) :=
  propLogic51 _ _ _ fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact274 : FirstCountableTopology (sp34) :=
  propLogic53 _ _ _ fact182 Shared00.fact705 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact275 : ¬(SecondCountableTopology (sp34)) :=
  propLogic51 _ _ _ fact187 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact276 : ¬(BaireSpace (sp34)) :=
  propLogic50 _ _ _ Shared00.fact686 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact277 : T0Space (sp34) :=
  propLogic53 _ _ _ fact190 Shared00.fact719 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact278 : TopologyByExample.TDSpace (sp44) :=
  propLogic53 _ _ _ fact149 Shared03.fact366 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact279 : T1Space (sp44) :=
  propLogic53 _ _ _ fact148 Shared00.fact673 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact280 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic50 _ _ _ Shared00.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact281 : ¬(T2Space (sp44)) :=
  propLogic50 _ _ _ Shared00.fact674 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact282 : TopologyByExample.DSpace (sp44) :=
  propLogic53 _ _ _ fact220 Shared03.fact339 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact283 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic50 _ _ _ Shared03.fact374 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact284 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic50 _ _ _ Shared03.fact362 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact285 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic51 _ _ _ fact142 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact286 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic51 _ _ _ fact150 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact287 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic51 _ _ _ fact158 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact288 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic51 _ _ _ fact162 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact289 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic51 _ _ _ fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact290 : ¬(CompactSpace (sp44)) :=
  propLogic51 _ _ _ fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact291 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic51 _ _ _ fact161 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact292 : ¬(PrespectralSpace (sp44)) :=
  propLogic51 _ _ _ fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact293 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic50 _ _ _ Shared03.fact332 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact294 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic51 _ _ _ fact173 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact295 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic51 _ _ _ fact156 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact296 : ¬(Finite (sp44)) :=
  propLogic51 _ _ _ fact176 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact297 : ¬(Countable (sp44)) :=
  propLogic51 _ _ _ fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact298 : FirstCountableTopology (sp44) :=
  propLogic53 _ _ _ fact182 Shared03.fact348 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact299 : ¬(SecondCountableTopology (sp44)) :=
  propLogic51 _ _ _ fact187 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact300 : ¬(BaireSpace (sp44)) :=
  propLogic50 _ _ _ Shared03.fact327 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact301 : T0Space (sp44) :=
  propLogic53 _ _ _ fact190 Shared03.fact370 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact302 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic29 _ _ fact130 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition303 : Nonempty (sp28) := by
  have h615 : Nonempty TopologyByExample.HalfDisc := condition229
  let : Nonempty TopologyByExample.HalfDisc := h615
  have h614 : Nonempty (sp28) := inferInstance
  exact h614
private theorem fact304 : ¬(T1Space (sp10)) :=
  have _h616 : Nonempty (sp28) := condition303
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact305 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h619 : Nonempty (sp28) := condition303
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact306 : ¬(T2Space (sp10)) :=
  have _h622 : Nonempty (sp28) := condition303
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact307 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic29 _ _ fact134 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact308 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic29 _ _ fact135 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact309 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic29 _ _ fact136 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact310 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic29 _ _ fact143 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact311 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic29 _ _ fact151 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact312 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic29 _ _ fact159 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact313 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic29 _ _ fact163 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact314 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic29 _ _ fact166 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact315 : CompactSpace (sp10) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact316 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic29 _ _ fact170 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact317 : ¬(PrespectralSpace (sp10)) :=
  propLogic29 _ _ fact171 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact318 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic29 _ _ fact172 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact319 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic29 _ _ fact174 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact320 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h651 : Nonempty (sp28) := condition303
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact321 : ¬(Finite (sp10)) :=
  propLogic29 _ _ fact177 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact322 : ¬(Countable (sp10)) :=
  propLogic29 _ _ fact181 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact323 : FirstCountableTopology (sp10) :=
  propLogic6 _ _ fact183 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact324 : ¬(SecondCountableTopology (sp10)) :=
  propLogic29 _ _ fact188 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact325 : ¬(BaireSpace (sp10)) :=
  propLogic29 _ _ fact189 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact326 : T0Space (sp10) :=
  propLogic6 _ _ fact191 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact327 : TopologyByExample.TDSpace (sp19) :=
  propLogic6 _ _ fact192 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition328 : Nonempty (sp42) := by
  have h669 : Nonempty TopologyByExample.HalfDisc := condition229
  let : Nonempty TopologyByExample.HalfDisc := h669
  have h668 : Nonempty (sp42) := inferInstance
  exact h668
private theorem fact329 : ¬(T1Space (sp19)) :=
  have _h670 : Nonempty (sp42) := condition328
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact330 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h673 : Nonempty (sp42) := condition328
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact331 : ¬(T2Space (sp19)) :=
  have _h676 : Nonempty (sp42) := condition328
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact332 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic29 _ _ fact196 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact333 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic29 _ _ fact197 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact334 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic29 _ _ fact198 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact335 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic29 _ _ fact199 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact336 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic29 _ _ fact200 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact337 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic29 _ _ fact201 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact338 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic29 _ _ fact202 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact339 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic29 _ _ fact203 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact340 : CompactSpace (sp19) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact341 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic29 _ _ fact205 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact342 : ¬(PrespectralSpace (sp19)) :=
  propLogic29 _ _ fact206 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact343 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic29 _ _ fact207 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact344 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic29 _ _ fact208 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact345 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h705 : Nonempty (sp42) := condition328
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact346 : ¬(Finite (sp19)) :=
  propLogic29 _ _ fact210 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact347 : ¬(Countable (sp19)) :=
  propLogic29 _ _ fact211 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact348 : FirstCountableTopology (sp19) :=
  propLogic6 _ _ fact212 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact349 : ¬(SecondCountableTopology (sp19)) :=
  propLogic29 _ _ fact213 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact350 : ¬(BaireSpace (sp19)) :=
  propLogic29 _ _ fact214 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact351 : T0Space (sp19) :=
  propLogic6 _ _ fact215 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact352 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic29 _ _ fact216 («conditional_rule.open-extension-t-d» (X := (sp12)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition353 : Nonempty (sp58) := by
  have h724 : Nonempty TopologyByExample.HalfDisc := condition229
  let : Nonempty TopologyByExample.HalfDisc := h724
  have h725 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h725
  have h723 : Nonempty (sp58) := inferInstance
  exact h723
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition354 : Nonempty (sp12) := by
  have h726 : Nonempty (sp58) := condition353
  let : Nonempty (sp58) := h726
  have h722 : Nonempty (sp12) := inferInstance
  exact h722
private theorem fact355 : ¬(T1Space (sp4)) :=
  have _h727 : Nonempty (sp12) := condition354
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp12)))
private theorem fact356 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h730 : Nonempty (sp12) := condition354
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp12)))
private theorem fact357 : ¬(T2Space (sp4)) :=
  have _h733 : Nonempty (sp12) := condition354
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp12)))
private theorem fact358 : TopologyByExample.DSpace (sp4) :=
  propLogic6 _ _ fact222 («conditional_rule.open-extension-d-space» (X := (sp12)))
private theorem fact359 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic29 _ _ fact223 («conditional_rule.open-extension-well-filtered» (X := (sp12)))
private theorem fact360 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic29 _ _ fact224 («conditional_rule.open-extension-sober» (X := (sp12)))
private theorem fact361 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic29 _ _ fact225 («conditional_rule.open-extension-alexandrov» (X := (sp12)))
private theorem fact362 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic29 _ _ fact226 («conditional_rule.open-extension-scott» (X := (sp12)))
private theorem fact363 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic29 _ _ fact227 («conditional_rule.open-extension-b-space» (X := (sp12)))
private theorem fact364 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic29 _ _ fact228 («conditional_rule.open-extension-c-space» (X := (sp12)))
private theorem fact365 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic29 _ _ fact232 («conditional_rule.open-extension-core-compact» (X := (sp12)))
private theorem fact366 : CompactSpace (sp4) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp12)))
private theorem fact367 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic29 _ _ fact236 («conditional_rule.open-extension-locally-compact» (X := (sp12)))
private theorem fact368 : ¬(PrespectralSpace (sp4)) :=
  propLogic29 _ _ fact238 («conditional_rule.open-extension-compact-open-basis» (X := (sp12)))
private theorem fact369 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic29 _ _ fact240 («conditional_rule.open-extension-coherent» (X := (sp12)))
private theorem fact370 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic29 _ _ fact242 («conditional_rule.open-extension-noetherian» (X := (sp12)))
private theorem fact371 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h762 : Nonempty (sp12) := condition354
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp12)))
private theorem fact372 : ¬(Finite (sp4)) :=
  propLogic29 _ _ fact244 («conditional_rule.open-extension-finite» (X := (sp12)))
private theorem fact373 : ¬(Countable (sp4)) :=
  propLogic29 _ _ fact246 («conditional_rule.open-extension-countable» (X := (sp12)))
private theorem fact374 : FirstCountableTopology (sp4) :=
  propLogic6 _ _ fact248 («conditional_rule.open-extension-first-countable» (X := (sp12)))
private theorem fact375 : ¬(SecondCountableTopology (sp4)) :=
  propLogic29 _ _ fact250 («conditional_rule.open-extension-second-countable» (X := (sp12)))
private theorem fact376 : ¬(BaireSpace (sp4)) :=
  propLogic29 _ _ fact251 («conditional_rule.open-extension-baire» (X := (sp12)))
private theorem fact377 : T0Space (sp4) :=
  propLogic6 _ _ fact253 («conditional_rule.open-extension-t0» (X := (sp12)))
private theorem fact378 : TopologyByExample.TDSpace (sp21) :=
  propLogic6 _ _ fact278 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition379 : Nonempty (sp44) := by
  have h780 : Nonempty TopologyByExample.HalfDisc := condition229
  let : Nonempty TopologyByExample.HalfDisc := h780
  have h779 : Nonempty (sp44) := inferInstance
  exact h779
private theorem fact380 : ¬(T1Space (sp21)) :=
  have _h781 : Nonempty (sp44) := condition379
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact381 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h784 : Nonempty (sp44) := condition379
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact382 : ¬(T2Space (sp21)) :=
  have _h787 : Nonempty (sp44) := condition379
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact383 : TopologyByExample.DSpace (sp21) :=
  propLogic6 _ _ fact282 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact384 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic29 _ _ fact283 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact385 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic29 _ _ fact284 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact386 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic29 _ _ fact285 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact387 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic29 _ _ fact286 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact388 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic29 _ _ fact287 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact389 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic29 _ _ fact288 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact390 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic29 _ _ fact289 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact391 : CompactSpace (sp21) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact392 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic29 _ _ fact291 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact393 : ¬(PrespectralSpace (sp21)) :=
  propLogic29 _ _ fact292 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact394 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic29 _ _ fact293 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact395 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic29 _ _ fact294 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact396 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h816 : Nonempty (sp44) := condition379
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact397 : ¬(Finite (sp21)) :=
  propLogic29 _ _ fact296 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact398 : ¬(Countable (sp21)) :=
  propLogic29 _ _ fact297 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact399 : FirstCountableTopology (sp21) :=
  propLogic6 _ _ fact298 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact400 : ¬(SecondCountableTopology (sp21)) :=
  propLogic29 _ _ fact299 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact401 : ¬(BaireSpace (sp21)) :=
  propLogic29 _ _ fact300 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact402 : T0Space (sp21) :=
  propLogic6 _ _ fact301 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact403 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic27 _ _ _ Shared01.fact805 («conditional_rule.sum-t-d» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact404 : ¬(T1Space (sp11)) :=
  propLogic27 _ _ _ Shared01.fact808 («conditional_rule.sum-t1» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact405 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic27 _ _ _ Shared01.fact800 («conditional_rule.sum-kc-space» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact406 : ¬(T2Space (sp11)) :=
  propLogic27 _ _ _ Shared01.fact809 («conditional_rule.sum-t2» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact407 : T2Space TopologyByExample.Helly.Space := inferInstance
private theorem fact408 : T1Space TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact407 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
private theorem fact409 : TopologyByExample.DSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact408 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Helly.Space)))
private theorem fact410 : TopologyByExample.DSpace (sp56) :=
  propLogic10 _ _ _ fact409 Shared03.fact338 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact411 : TopologyByExample.DSpace (sp11) :=
  propLogic30 _ _ _ fact410 Shared01.fact795 («conditional_rule.sum-d-space» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact412 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic27 _ _ _ Shared01.fact810 («conditional_rule.sum-well-filtered» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact413 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic27 _ _ _ Shared01.fact804 («conditional_rule.sum-sober» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact414 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic27 _ _ _ Shared01.fact784 («conditional_rule.sum-alexandrov» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact415 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic27 _ _ _ Shared01.fact802 («conditional_rule.sum-scott» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact416 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic27 _ _ _ Shared01.fact785 («conditional_rule.sum-b-space» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact417 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic27 _ _ _ Shared01.fact787 («conditional_rule.sum-c-space» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact418 : CompactSpace TopologyByExample.Helly.Space := inferInstance
private theorem fact419 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact418 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact420 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic9 _ _ _ fact407 fact419 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
private theorem fact421 : LocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic9 _ _ _ fact420 fact419 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact422 : TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact421 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact423 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic10 _ _ _ fact422 Shared03.fact472 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact424 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic30 _ _ _ fact423 Shared01.fact792 («conditional_rule.sum-core-compact» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact425 : CompactSpace (sp56) :=
  propLogic10 _ _ _ fact418 Shared03.fact469 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact426 : CompactSpace (sp11) :=
  propLogic30 _ _ _ fact425 Shared01.fact790 («conditional_rule.sum-compact» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact427 : LocallyCompactSpace (sp56) :=
  propLogic10 _ _ _ fact421 Shared03.fact462 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact428 : LocallyCompactSpace (sp11) :=
  propLogic30 _ _ _ fact427 Shared01.fact801 («conditional_rule.sum-locally-compact» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact429 : TopologyByExample.KCSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact407 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Helly.Space)))
private theorem fact430 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
private theorem fact431 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact430 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
private theorem fact432 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact431 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
private theorem fact433 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
private theorem fact434 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact433 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
private theorem fact435 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic40 _ _ _ fact432 fact434 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
private theorem fact436 : ¬(PrespectralSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ _ fact429 fact435 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition437 : Nonempty TopologyByExample.Helly.Space := by
  have h892 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h892
private theorem fact438 : ¬(PrespectralSpace (sp56)) :=
  have _h893 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h894 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic32 _ _ _ fact436 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact439 : ¬(PrespectralSpace (sp11)) :=
  propLogic32 _ _ _ fact438 («conditional_rule.sum-compact-open-basis» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact440 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  have _h899 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h900 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic65 _ _ _ _ _ Shared03.fact331 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact441 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic32 _ _ _ fact440 («conditional_rule.sum-coherent» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact442 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  have _h905 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h906 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact352 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact443 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic32 _ _ _ fact442 («conditional_rule.sum-noetherian» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact444 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic27 _ _ _ Shared01.fact811 («conditional_rule.sum-zero-dimensional» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact445 : ¬(Finite (sp11)) :=
  propLogic27 _ _ _ Shared01.fact796 («conditional_rule.sum-finite» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact446 : ¬(Countable (sp56)) :=
  have _h915 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h916 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact334 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact447 : ¬(Countable (sp11)) :=
  propLogic32 _ _ _ fact446 («conditional_rule.sum-countable» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact448 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
private theorem fact449 : FirstCountableTopology (sp56) :=
  propLogic10 _ _ _ fact448 Shared03.fact347 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact450 : FirstCountableTopology (sp11) :=
  propLogic30 _ _ _ fact449 Shared01.fact799 («conditional_rule.sum-first-countable» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact451 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
private theorem fact452 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact451 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
private theorem fact453 : ¬(SecondCountableTopology (sp56)) :=
  have _h927 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic17 _ _ fact452 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact454 : ¬(SecondCountableTopology (sp11)) :=
  propLogic32 _ _ _ fact453 («conditional_rule.sum-second-countable» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact455 : ¬(BaireSpace (sp11)) :=
  propLogic27 _ _ _ Shared01.fact786 («conditional_rule.sum-baire» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact456 : T0Space TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact408 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
private theorem fact457 : T0Space (sp56) :=
  propLogic10 _ _ _ fact456 Shared03.fact369 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact458 : T0Space (sp11) :=
  propLogic30 _ _ _ fact457 Shared01.fact806 («conditional_rule.sum-t0» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact459 : TopologyByExample.TDSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact408 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Helly.Space)))
private theorem fact460 : TopologyByExample.TDSpace (sp32) :=
  propLogic53 _ _ _ fact459 Shared00.fact718 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact461 : ¬(T1Space (sp32)) :=
  propLogic50 _ _ _ Shared00.fact721 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact462 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic50 _ _ _ Shared00.fact707 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact463 : ¬(T2Space (sp32)) :=
  propLogic50 _ _ _ Shared00.fact723 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact464 : TopologyByExample.DSpace (sp32) :=
  propLogic53 _ _ _ fact409 Shared00.fact699 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact465 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic50 _ _ _ Shared00.fact724 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact466 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic50 _ _ _ Shared00.fact715 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact467 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
private theorem fact468 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic5 _ _ fact467 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
private theorem fact469 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact451 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
private theorem fact470 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic34 _ _ _ fact468 fact469 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
private theorem fact471 : ¬(AlexandrovDiscrete TopologyByExample.Helly.Space) :=
  propLogic12 _ _ _ fact408 fact470 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Helly.Space)))
private theorem fact472 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic51 _ _ _ fact471 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact473 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space) :=
  propLogic7 _ _ _ fact459 fact471 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
private theorem fact474 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic51 _ _ _ fact473 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact475 : ¬(TopologyByExample.CSpace TopologyByExample.Helly.Space) :=
  propLogic7 _ _ _ fact459 fact471 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
private theorem fact476 : ¬(TopologyByExample.BSpace TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact475 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Helly.Space)))
private theorem fact477 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic51 _ _ _ fact476 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact478 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic51 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact479 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic53 _ _ _ fact422 Shared00.fact695 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact480 : CompactSpace (sp32) :=
  propLogic53 _ _ _ fact418 Shared00.fact691 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact481 : LocallyCompactSpace (sp32) :=
  propLogic53 _ _ _ fact421 Shared00.fact708 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact482 : ¬(PrespectralSpace (sp32)) :=
  propLogic51 _ _ _ fact436 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact483 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic50 _ _ _ Shared00.fact689 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact484 : TopologyByExample.SoberSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact407 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Helly.Space)))
private theorem fact485 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space) :=
  propLogic113 _ _ _ _ fact484 fact448 fact469 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)))
private theorem fact486 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic51 _ _ _ fact485 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact487 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic51 _ _ _ fact435 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact488 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic3 _ _ fact452 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
private theorem fact489 : ¬(Finite (sp32)) :=
  propLogic51 _ _ _ fact488 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact490 : ¬(Countable (sp32)) :=
  propLogic51 _ _ _ fact469 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact491 : FirstCountableTopology (sp32) :=
  propLogic53 _ _ _ fact448 Shared00.fact705 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact492 : ¬(SecondCountableTopology (sp32)) :=
  propLogic51 _ _ _ fact452 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact493 : ¬(BaireSpace (sp32)) :=
  propLogic50 _ _ _ Shared00.fact686 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact494 : T0Space (sp32) :=
  propLogic53 _ _ _ fact456 Shared00.fact719 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact495 : TopologyByExample.TDSpace (sp40) :=
  propLogic53 _ _ _ fact459 Shared03.fact366 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact496 : T1Space (sp40) :=
  propLogic53 _ _ _ fact408 Shared00.fact673 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact497 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic50 _ _ _ Shared00.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact498 : ¬(T2Space (sp40)) :=
  propLogic50 _ _ _ Shared00.fact674 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact499 : TopologyByExample.DSpace (sp40) :=
  propLogic53 _ _ _ fact409 Shared03.fact339 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact500 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic50 _ _ _ Shared03.fact374 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact501 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic50 _ _ _ Shared03.fact362 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact502 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic51 _ _ _ fact471 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact503 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic51 _ _ _ fact473 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact504 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic51 _ _ _ fact476 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact505 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic51 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact506 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic53 _ _ _ fact422 Shared00.fact653 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact507 : CompactSpace (sp40) :=
  propLogic53 _ _ _ fact418 Shared00.fact647 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact508 : LocallyCompactSpace (sp40) :=
  propLogic53 _ _ _ fact421 Shared00.fact662 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact509 : ¬(PrespectralSpace (sp40)) :=
  propLogic51 _ _ _ fact436 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact510 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic50 _ _ _ Shared03.fact332 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact511 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic51 _ _ _ fact485 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact512 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic51 _ _ _ fact435 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact513 : ¬(Finite (sp40)) :=
  propLogic51 _ _ _ fact488 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact514 : ¬(Countable (sp40)) :=
  propLogic51 _ _ _ fact469 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact515 : FirstCountableTopology (sp40) :=
  propLogic53 _ _ _ fact448 Shared03.fact348 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact516 : ¬(SecondCountableTopology (sp40)) :=
  propLogic51 _ _ _ fact452 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact517 : ¬(BaireSpace (sp40)) :=
  propLogic50 _ _ _ Shared03.fact327 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact518 : T0Space (sp40) :=
  propLogic53 _ _ _ fact456 Shared03.fact370 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact519 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic35 _ _ _ Shared03.fact687 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact520 : ¬(T1Space (sp64)) :=
  propLogic35 _ _ _ Shared03.fact690 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact521 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic35 _ _ _ Shared00.fact1044 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact522 : ¬(T2Space (sp64)) :=
  propLogic35 _ _ _ Shared00.fact1048 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact523 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic35 _ _ _ Shared03.fact676 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact524 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic35 _ _ _ Shared03.fact684 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact525 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic35 _ _ _ Shared03.fact685 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact526 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic26 _ _ _ fact142 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact527 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic26 _ _ _ fact150 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact528 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic26 _ _ _ fact158 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact529 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic26 _ _ _ fact162 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact530 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic26 _ _ _ fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact531 : ¬(CompactSpace (sp64)) :=
  propLogic26 _ _ _ fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact532 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic26 _ _ _ fact161 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact533 : ¬(PrespectralSpace (sp64)) :=
  propLogic26 _ _ _ fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact534 : TopologyByExample.CoherentSpace TopologyByExample.HalfDisc :=
  propLogic5 _ _ fact152 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact535 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic52 _ _ _ fact534 Shared03.fact769 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact536 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic26 _ _ _ fact173 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact537 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic26 _ _ _ fact156 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact538 : ¬(Finite (sp64)) :=
  propLogic26 _ _ _ fact176 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact539 : ¬(Countable (sp64)) :=
  propLogic26 _ _ _ fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact540 : FirstCountableTopology (sp64) :=
  propLogic52 _ _ _ fact182 Shared03.fact679 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact541 : ¬(SecondCountableTopology (sp64)) :=
  propLogic26 _ _ _ fact187 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact542 : ¬(BaireSpace (sp64)) :=
  propLogic35 _ _ _ Shared03.fact668 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact543 : T0Space (sp64) :=
  propLogic52 _ _ _ fact190 Shared03.fact683 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact544 : TopologyByExample.TDSpace (sp65) :=
  propLogic52 _ _ _ fact149 Shared03.fact251 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact545 : ¬(T1Space (sp65)) :=
  propLogic35 _ _ _ Shared03.fact453 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact546 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic35 _ _ _ Shared03.fact601 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact547 : ¬(T2Space (sp65)) :=
  propLogic35 _ _ _ Shared03.fact612 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact548 : ¬(TopologyByExample.DSpace (sp65)) :=
  propLogic35 _ _ _ Shared03.fact234 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact549 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic35 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact550 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic35 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact551 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic26 _ _ _ fact142 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact552 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic26 _ _ _ fact150 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact553 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic26 _ _ _ fact158 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact554 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic26 _ _ _ fact162 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact555 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic26 _ _ _ fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact556 : ¬(CompactSpace (sp65)) :=
  propLogic26 _ _ _ fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact557 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic26 _ _ _ fact161 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact558 : ¬(PrespectralSpace (sp65)) :=
  propLogic26 _ _ _ fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact559 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic52 _ _ _ fact534 Shared03.fact223 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact560 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic26 _ _ _ fact173 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact561 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic26 _ _ _ fact156 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact562 : ¬(Finite (sp65)) :=
  propLogic26 _ _ _ fact176 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact563 : ¬(Countable (sp65)) :=
  propLogic26 _ _ _ fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact564 : FirstCountableTopology (sp65) :=
  propLogic52 _ _ _ fact182 Shared03.fact238 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact565 : ¬(SecondCountableTopology (sp65)) :=
  propLogic26 _ _ _ fact187 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact566 : ¬(BaireSpace (sp65)) :=
  propLogic35 _ _ _ Shared03.fact588 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact567 : T0Space (sp65) :=
  propLogic52 _ _ _ fact190 Shared03.fact247 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact568 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic50 _ _ _ Shared01.fact805 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact569 : ¬(T1Space (sp47)) :=
  propLogic50 _ _ _ Shared01.fact808 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact570 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic50 _ _ _ Shared01.fact800 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact571 : ¬(T2Space (sp47)) :=
  propLogic50 _ _ _ Shared01.fact809 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact572 : TopologyByExample.DSpace (sp47) :=
  propLogic53 _ _ _ fact220 Shared01.fact795 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact573 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic50 _ _ _ Shared01.fact810 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact574 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic50 _ _ _ Shared01.fact804 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact575 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic51 _ _ _ fact142 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic51 _ _ _ fact150 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact577 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic51 _ _ _ fact158 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact578 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic51 _ _ _ fact162 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact579 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic51 _ _ _ fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : ¬(CompactSpace (sp47)) :=
  propLogic51 _ _ _ fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact581 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic51 _ _ _ fact161 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact582 : ¬(PrespectralSpace (sp47)) :=
  propLogic51 _ _ _ fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact583 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic53 _ _ _ fact534 Shared01.fact789 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact584 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic51 _ _ _ fact173 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact585 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic51 _ _ _ fact156 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact586 : ¬(Finite (sp47)) :=
  propLogic51 _ _ _ fact176 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact587 : ¬(Countable (sp47)) :=
  propLogic51 _ _ _ fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact588 : FirstCountableTopology (sp47) :=
  propLogic53 _ _ _ fact182 Shared01.fact799 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact589 : ¬(SecondCountableTopology (sp47)) :=
  propLogic51 _ _ _ fact187 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact590 : ¬(BaireSpace (sp47)) :=
  propLogic50 _ _ _ Shared01.fact786 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact591 : T0Space (sp47) :=
  propLogic53 _ _ _ fact190 Shared01.fact806 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact592 : TopologyByExample.TDSpace (sp51) :=
  propLogic52 _ _ _ fact149 Shared01.fact444 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact593 : ¬(T1Space (sp51)) :=
  propLogic35 _ _ _ Shared01.fact446 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact594 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic35 _ _ _ Shared01.fact439 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact595 : ¬(T2Space (sp51)) :=
  propLogic35 _ _ _ Shared01.fact447 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact596 : TopologyByExample.DSpace (sp51) :=
  propLogic52 _ _ _ fact220 Shared01.fact436 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact597 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic35 _ _ _ Shared01.fact448 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact598 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic35 _ _ _ Shared01.fact443 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact599 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic26 _ _ _ fact142 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact600 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic26 _ _ _ fact150 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact601 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic26 _ _ _ fact158 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact602 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic26 _ _ _ fact162 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact603 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic26 _ _ _ fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact604 : ¬(CompactSpace (sp51)) :=
  propLogic26 _ _ _ fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact605 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic26 _ _ _ fact161 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact606 : ¬(PrespectralSpace (sp51)) :=
  propLogic26 _ _ _ fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact607 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic52 _ _ _ fact534 Shared01.fact432 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact608 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic26 _ _ _ fact173 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact609 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic26 _ _ _ fact156 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact610 : ¬(Finite (sp51)) :=
  propLogic26 _ _ _ fact176 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact611 : ¬(Countable (sp51)) :=
  propLogic26 _ _ _ fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact612 : FirstCountableTopology (sp51) :=
  propLogic52 _ _ _ fact182 Shared01.fact438 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact613 : ¬(SecondCountableTopology (sp51)) :=
  propLogic26 _ _ _ fact187 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact614 : ¬(BaireSpace (sp51)) :=
  propLogic35 _ _ _ Shared01.fact430 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact615 : T0Space (sp51) :=
  propLogic52 _ _ _ fact190 Shared01.fact445 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact616 : TopologyByExample.TDSpace (sp69) :=
  propLogic30 _ _ _ fact149 Shared03.fact364 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact617 : T1Space (sp69) :=
  propLogic30 _ _ _ fact148 Shared03.fact323 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact618 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic27 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact619 : ¬(T2Space (sp69)) :=
  propLogic27 _ _ _ Shared02.fact733 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact620 : TopologyByExample.DSpace (sp69) :=
  propLogic30 _ _ _ fact220 Shared03.fact337 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact621 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic27 _ _ _ Shared03.fact360 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact622 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic27 _ _ _ Shared03.fact361 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact623 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic27 _ _ _ Shared02.fact673 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact624 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic27 _ _ _ Shared02.fact722 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact625 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic27 _ _ _ Shared02.fact682 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact626 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic27 _ _ _ Shared02.fact681 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact627 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic32 _ _ _ fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact628 : ¬(CompactSpace (sp69)) :=
  propLogic32 _ _ _ fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact629 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic32 _ _ _ fact161 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact630 : ¬(PrespectralSpace (sp69)) :=
  propLogic32 _ _ _ fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact631 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic30 _ _ _ fact534 Shared01.fact133 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact632 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic32 _ _ _ fact173 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact633 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic27 _ _ _ Shared02.fact738 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact634 : ¬(Finite (sp69)) :=
  propLogic27 _ _ _ Shared02.fact714 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact635 : ¬(Countable (sp69)) :=
  propLogic32 _ _ _ fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact636 : FirstCountableTopology (sp69) :=
  propLogic30 _ _ _ fact182 Shared03.fact345 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact637 : ¬(SecondCountableTopology (sp69)) :=
  propLogic32 _ _ _ fact187 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact638 : ¬(BaireSpace (sp69)) :=
  propLogic27 _ _ _ Shared03.fact326 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact639 : T0Space (sp69) :=
  propLogic30 _ _ _ fact190 Shared03.fact368 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact640 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic27 _ _ _ Shared01.fact341 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact641 : ¬(T1Space (sp62)) :=
  propLogic27 _ _ _ Shared01.fact342 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact642 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic27 _ _ _ Shared01.fact337 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact643 : ¬(T2Space (sp62)) :=
  propLogic27 _ _ _ Shared01.fact343 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact644 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic27 _ _ _ Shared01.fact331 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact645 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic27 _ _ _ Shared01.fact336 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact646 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic27 _ _ _ Shared01.fact340 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact647 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic27 _ _ _ Shared01.fact322 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact648 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic27 _ _ _ Shared01.fact339 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact649 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic27 _ _ _ Shared01.fact324 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact650 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic27 _ _ _ Shared01.fact323 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact651 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic30 _ _ _ Shared01.fact367 Shared01.fact329 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact652 : ¬(CompactSpace (sp62)) :=
  propLogic27 _ _ _ Shared01.fact327 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact653 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic27 _ _ _ Shared01.fact321 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact654 : ¬(PrespectralSpace (sp62)) :=
  propLogic27 _ _ _ Shared01.fact328 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact655 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic30 _ _ _ Shared01.fact362 Shared01.fact326 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact656 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic27 _ _ _ Shared01.fact338 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact657 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic27 _ _ _ Shared01.fact345 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact658 : ¬(Finite (sp62)) :=
  propLogic27 _ _ _ Shared01.fact332 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact659 : ¬(Countable (sp62)) :=
  propLogic27 _ _ _ Shared01.fact330 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact660 : FirstCountableTopology (sp62) :=
  propLogic30 _ _ _ Shared01.fact372 Shared01.fact334 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact661 : ¬(SecondCountableTopology (sp62)) :=
  propLogic32 _ _ _ Shared01.fact375 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact662 : ¬(BaireSpace (sp62)) :=
  propLogic27 _ _ _ Shared01.fact325 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact663 : T0Space (sp62) :=
  propLogic30 _ _ _ Shared01.fact376 Shared01.fact335 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact664 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic29 _ _ fact519 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition665 : Nonempty (sp64) := by
  have h1350 : Nonempty TopologyByExample.HalfDisc := condition229
  let : Nonempty TopologyByExample.HalfDisc := h1350
  have h1349 : Nonempty (sp64) := inferInstance
  exact h1349
private theorem fact666 : ¬(T1Space (sp41)) :=
  have _h1351 : Nonempty (sp64) := condition665
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact667 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h1354 : Nonempty (sp64) := condition665
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact668 : ¬(T2Space (sp41)) :=
  have _h1357 : Nonempty (sp64) := condition665
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact669 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic29 _ _ fact523 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact670 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic29 _ _ fact524 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact671 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic29 _ _ fact525 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact672 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic29 _ _ fact526 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact673 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic29 _ _ fact527 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact674 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic29 _ _ fact528 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact675 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic29 _ _ fact529 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact676 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic29 _ _ fact530 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact677 : CompactSpace (sp41) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact678 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic29 _ _ fact532 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact679 : ¬(PrespectralSpace (sp41)) :=
  propLogic29 _ _ fact533 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact680 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic6 _ _ fact535 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact681 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic29 _ _ fact536 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact682 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h1386 : Nonempty (sp64) := condition665
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact683 : ¬(Finite (sp41)) :=
  propLogic29 _ _ fact538 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact684 : ¬(Countable (sp41)) :=
  propLogic29 _ _ fact539 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact685 : FirstCountableTopology (sp41) :=
  propLogic6 _ _ fact540 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact686 : ¬(SecondCountableTopology (sp41)) :=
  propLogic29 _ _ fact541 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact687 : ¬(BaireSpace (sp41)) :=
  propLogic29 _ _ fact542 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact688 : T0Space (sp41) :=
  propLogic6 _ _ fact543 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact689 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic29 _ _ fact568 («conditional_rule.open-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition690 : Nonempty (sp47) := by
  have h1404 : Nonempty TopologyByExample.HalfDisc := condition229
  let : Nonempty TopologyByExample.HalfDisc := h1404
  have h1403 : Nonempty (sp47) := inferInstance
  exact h1403
private theorem fact691 : ¬(T1Space (sp25)) :=
  have _h1405 : Nonempty (sp47) := condition690
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact692 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h1408 : Nonempty (sp47) := condition690
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact693 : ¬(T2Space (sp25)) :=
  have _h1411 : Nonempty (sp47) := condition690
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact694 : TopologyByExample.DSpace (sp25) :=
  propLogic6 _ _ fact572 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact695 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic29 _ _ fact573 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact696 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic29 _ _ fact574 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact697 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic29 _ _ fact575 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact698 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic29 _ _ fact576 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact699 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic29 _ _ fact577 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact700 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic29 _ _ fact578 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact701 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic29 _ _ fact579 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact702 : CompactSpace (sp25) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact703 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic29 _ _ fact581 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact704 : ¬(PrespectralSpace (sp25)) :=
  propLogic29 _ _ fact582 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact705 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic6 _ _ fact583 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact706 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic29 _ _ fact584 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact707 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h1440 : Nonempty (sp47) := condition690
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact708 : ¬(Finite (sp25)) :=
  propLogic29 _ _ fact586 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact709 : ¬(Countable (sp25)) :=
  propLogic29 _ _ fact587 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact710 : FirstCountableTopology (sp25) :=
  propLogic6 _ _ fact588 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact711 : ¬(SecondCountableTopology (sp25)) :=
  propLogic29 _ _ fact589 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact712 : ¬(BaireSpace (sp25)) :=
  propLogic29 _ _ fact590 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact713 : T0Space (sp25) :=
  propLogic6 _ _ fact591 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact714 : TopologyByExample.TDSpace (sp52) :=
  propLogic6 _ _ fact616 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition715 : Nonempty (sp69) := by
  have h1458 : Nonempty TopologyByExample.HalfDisc := condition229
  let : Nonempty TopologyByExample.HalfDisc := h1458
  have h1457 : Nonempty (sp69) := inferInstance
  exact h1457
private theorem fact716 : ¬(T1Space (sp52)) :=
  have _h1459 : Nonempty (sp69) := condition715
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact717 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1462 : Nonempty (sp69) := condition715
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact718 : ¬(T2Space (sp52)) :=
  have _h1465 : Nonempty (sp69) := condition715
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact719 : TopologyByExample.DSpace (sp52) :=
  propLogic6 _ _ fact620 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact720 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic29 _ _ fact621 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact721 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic29 _ _ fact622 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact722 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic29 _ _ fact623 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact723 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic29 _ _ fact624 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact724 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic29 _ _ fact625 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact725 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic29 _ _ fact626 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact726 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic29 _ _ fact627 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact727 : CompactSpace (sp52) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact728 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic29 _ _ fact629 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact729 : ¬(PrespectralSpace (sp52)) :=
  propLogic29 _ _ fact630 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact730 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic6 _ _ fact631 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact731 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic29 _ _ fact632 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact732 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1494 : Nonempty (sp69) := condition715
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact733 : ¬(Finite (sp52)) :=
  propLogic29 _ _ fact634 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact734 : ¬(Countable (sp52)) :=
  propLogic29 _ _ fact635 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact735 : FirstCountableTopology (sp52) :=
  propLogic6 _ _ fact636 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact736 : ¬(SecondCountableTopology (sp52)) :=
  propLogic29 _ _ fact637 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact737 : ¬(BaireSpace (sp52)) :=
  propLogic29 _ _ fact638 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact738 : T0Space (sp52) :=
  propLogic6 _ _ fact639 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact739 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic29 _ _ fact640 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition740 : Nonempty TopologyByExample.LongRay := by
  have h1512 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition741 : Nonempty (sp62) := by
  have h1513 : Nonempty TopologyByExample.LongRay := condition740
  let : Nonempty TopologyByExample.LongRay := h1513
  have h1511 : Nonempty (sp62) := inferInstance
  exact h1511
private theorem fact742 : ¬(T1Space (sp35)) :=
  have _h1514 : Nonempty (sp62) := condition741
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact743 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1517 : Nonempty (sp62) := condition741
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact744 : ¬(T2Space (sp35)) :=
  have _h1520 : Nonempty (sp62) := condition741
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact745 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic29 _ _ fact644 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact746 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic29 _ _ fact645 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact747 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic29 _ _ fact646 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact748 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic29 _ _ fact647 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact749 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic29 _ _ fact648 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact750 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic29 _ _ fact649 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact751 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic29 _ _ fact650 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact752 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic6 _ _ fact651 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact753 : CompactSpace (sp35) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact754 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic29 _ _ fact653 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact755 : ¬(PrespectralSpace (sp35)) :=
  propLogic29 _ _ fact654 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact756 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic6 _ _ fact655 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact757 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic29 _ _ fact656 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact758 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1549 : Nonempty (sp62) := condition741
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact759 : ¬(Finite (sp35)) :=
  propLogic29 _ _ fact658 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact760 : ¬(Countable (sp35)) :=
  propLogic29 _ _ fact659 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact761 : FirstCountableTopology (sp35) :=
  propLogic6 _ _ fact660 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact762 : ¬(SecondCountableTopology (sp35)) :=
  propLogic29 _ _ fact661 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact763 : ¬(BaireSpace (sp35)) :=
  propLogic29 _ _ fact662 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact764 : T0Space (sp35) :=
  propLogic6 _ _ fact663 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact765 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic50 _ _ _ Shared01.fact805 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact766 : ¬(T1Space (sp45)) :=
  propLogic50 _ _ _ Shared01.fact808 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact767 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic50 _ _ _ Shared01.fact800 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact768 : ¬(T2Space (sp45)) :=
  propLogic50 _ _ _ Shared01.fact809 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact769 : TopologyByExample.DSpace (sp45) :=
  propLogic53 _ _ _ fact409 Shared01.fact795 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact770 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic50 _ _ _ Shared01.fact810 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact771 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic50 _ _ _ Shared01.fact804 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact772 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic51 _ _ _ fact471 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact773 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic51 _ _ _ fact473 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact774 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic51 _ _ _ fact476 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact775 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic51 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact776 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic53 _ _ _ fact422 Shared01.fact792 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact777 : CompactSpace (sp45) :=
  propLogic53 _ _ _ fact418 Shared01.fact790 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact778 : LocallyCompactSpace (sp45) :=
  propLogic53 _ _ _ fact421 Shared01.fact801 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact779 : ¬(PrespectralSpace (sp45)) :=
  propLogic51 _ _ _ fact436 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact780 : TopologyByExample.CoherentSpace TopologyByExample.Helly.Space :=
  propLogic5 _ _ fact429 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Helly.Space)))
private theorem fact781 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic53 _ _ _ fact780 Shared01.fact789 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic51 _ _ _ fact485 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact783 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic51 _ _ _ fact435 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : ¬(Finite (sp45)) :=
  propLogic51 _ _ _ fact488 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact785 : ¬(Countable (sp45)) :=
  propLogic51 _ _ _ fact469 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact786 : FirstCountableTopology (sp45) :=
  propLogic53 _ _ _ fact448 Shared01.fact799 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact787 : ¬(SecondCountableTopology (sp45)) :=
  propLogic51 _ _ _ fact452 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact788 : ¬(BaireSpace (sp45)) :=
  propLogic50 _ _ _ Shared01.fact786 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact789 : T0Space (sp45) :=
  propLogic53 _ _ _ fact456 Shared01.fact806 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact790 : TopologyByExample.TDSpace (sp68) :=
  propLogic30 _ _ _ fact459 Shared03.fact364 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact791 : T1Space (sp68) :=
  propLogic30 _ _ _ fact408 Shared03.fact323 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact792 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic27 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact793 : ¬(T2Space (sp68)) :=
  propLogic27 _ _ _ Shared02.fact733 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact794 : TopologyByExample.DSpace (sp68) :=
  propLogic30 _ _ _ fact409 Shared03.fact337 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact795 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic27 _ _ _ Shared03.fact360 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact796 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic27 _ _ _ Shared03.fact361 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact797 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic27 _ _ _ Shared02.fact673 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact798 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic27 _ _ _ Shared02.fact722 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact799 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic27 _ _ _ Shared02.fact682 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact800 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic27 _ _ _ Shared02.fact681 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact801 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic30 _ _ _ fact422 Shared02.fact701 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact802 : CompactSpace (sp68) :=
  propLogic30 _ _ _ fact418 Shared02.fact694 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact803 : LocallyCompactSpace (sp68) :=
  propLogic30 _ _ _ fact421 Shared02.fact700 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact804 : ¬(PrespectralSpace (sp68)) :=
  propLogic32 _ _ _ fact436 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact805 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic30 _ _ _ fact780 Shared01.fact133 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact806 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic32 _ _ _ fact485 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact807 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic27 _ _ _ Shared02.fact738 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact808 : ¬(Finite (sp68)) :=
  propLogic27 _ _ _ Shared02.fact714 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact809 : ¬(Countable (sp68)) :=
  propLogic32 _ _ _ fact469 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact810 : FirstCountableTopology (sp68) :=
  propLogic30 _ _ _ fact448 Shared03.fact345 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact811 : ¬(SecondCountableTopology (sp68)) :=
  propLogic32 _ _ _ fact452 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact812 : ¬(BaireSpace (sp68)) :=
  propLogic27 _ _ _ Shared03.fact326 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact813 : T0Space (sp68) :=
  propLogic30 _ _ _ fact456 Shared03.fact368 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact814 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic29 _ _ Shared01.fact341 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition815 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h1664 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h1664
private theorem fact816 : ¬(T1Space (sp61)) :=
  have _h1665 : Nonempty TopologyByExample.HofmannLawsonSpace := condition815
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact817 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1668 : Nonempty TopologyByExample.HofmannLawsonSpace := condition815
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact818 : ¬(T2Space (sp61)) :=
  have _h1671 : Nonempty TopologyByExample.HofmannLawsonSpace := condition815
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact819 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic29 _ _ Shared01.fact331 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact820 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic29 _ _ Shared01.fact336 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact821 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic29 _ _ Shared01.fact340 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact822 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic29 _ _ Shared01.fact322 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact823 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic29 _ _ Shared01.fact339 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact824 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic29 _ _ Shared01.fact324 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact825 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic29 _ _ Shared01.fact323 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact826 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic6 _ _ Shared01.fact329 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact827 : CompactSpace (sp61) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact828 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic29 _ _ Shared01.fact321 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact829 : ¬(PrespectralSpace (sp61)) :=
  propLogic29 _ _ Shared01.fact328 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact830 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic6 _ _ Shared01.fact326 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact831 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic29 _ _ Shared01.fact338 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact832 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1700 : Nonempty TopologyByExample.HofmannLawsonSpace := condition815
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact833 : ¬(Finite (sp61)) :=
  propLogic29 _ _ Shared01.fact332 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact834 : ¬(Countable (sp61)) :=
  propLogic29 _ _ Shared01.fact330 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact835 : FirstCountableTopology (sp61) :=
  propLogic6 _ _ Shared01.fact334 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact836 : SecondCountableTopology (sp61) :=
  propLogic6 _ _ Shared01.fact333 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact837 : ¬(BaireSpace (sp61)) :=
  propLogic29 _ _ Shared01.fact325 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact838 : T0Space (sp61) :=
  propLogic6 _ _ Shared01.fact335 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact839 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact840 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact839 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact841 : TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact840 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact842 : TopologyByExample.TDSpace (sp49) :=
  propLogic9 _ _ _ fact841 Shared02.fact455 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition843 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h1721 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h1721
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition844 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1723 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1723
private theorem fact845 : ¬(T1Space (sp49)) :=
  have _h1722 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  have _h1724 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic35 _ _ _ Shared02.fact456 («conditional_rule.product-t1» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact846 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h1727 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  have _h1728 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic59 _ _ _ Shared02.fact451 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact847 : ¬(T2Space (sp49)) :=
  have _h1731 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  have _h1732 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic35 _ _ _ Shared02.fact457 («conditional_rule.product-t2» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact848 : TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact840 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact849 : TopologyByExample.DSpace (sp49) :=
  propLogic9 _ _ _ fact848 Shared02.fact448 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact850 : TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact839 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact851 : TopologyByExample.SoberSpace (sp49) :=
  propLogic9 _ _ _ fact850 Shared02.fact454 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact852 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic4 _ _ fact851 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact853 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
private theorem fact854 : ¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact853 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact855 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h1747 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  have _h1748 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact854 («conditional_rule.product-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact856 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic7 _ _ _ fact841 fact854 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact857 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h1753 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  have _h1754 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic37 _ _ _ _ _ fact856 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact858 : ¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic7 _ _ _ fact841 fact854 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact859 : ¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact858 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact860 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h1761 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  have _h1762 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact859 («conditional_rule.product-b-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact861 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h1765 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  have _h1766 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact858 («conditional_rule.product-c-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact862 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact863 : TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact862 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact864 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic9 _ _ _ fact863 Shared02.fact169 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact865 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
private theorem fact866 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact865 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact867 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact866 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact868 : ¬(CompactSpace (sp49)) :=
  have _h1777 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  have _h1778 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact867 («conditional_rule.product-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact869 : LocallyCompactSpace (sp49) :=
  propLogic9 _ _ _ fact862 Shared02.fact168 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact870 : TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact839 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact871 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact872 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
private theorem fact873 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact872 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact874 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic40 _ _ _ fact871 fact873 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact875 : ¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ _ fact870 fact874 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact876 : ¬(PrespectralSpace (sp49)) :=
  have _h1791 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  have _h1792 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact875 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact877 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h1795 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  have _h1796 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic58 _ _ _ _ _ Shared02.fact146 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact878 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact867 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact879 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h1801 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  have _h1802 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact878 («conditional_rule.product-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact880 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h1805 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  have _h1806 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact874 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact881 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact853 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact882 : ¬(Finite TopologyByExample.GillmanJerisonLambda) :=
  propLogic3 _ _ fact881 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact883 : ¬(Finite (sp49)) :=
  have _h1813 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  have _h1814 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact882 («conditional_rule.product-finite» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact884 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
private theorem fact885 : ¬(Countable TopologyByExample.GillmanJerisonLambda) :=
  propLogic46 _ _ _ fact840 fact884 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact886 : ¬(Countable (sp49)) :=
  have _h1819 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  have _h1820 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact885 («conditional_rule.product-countable» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact887 : ¬(FirstCountableTopology (sp49)) :=
  have _h1823 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic17 _ _ fact853 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact888 : ¬(SecondCountableTopology (sp49)) :=
  have _h1826 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic17 _ _ fact881 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact889 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact862 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact890 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic9 _ _ _ fact839 fact889 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact891 : BaireSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic9 _ _ _ fact890 fact889 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact892 : BaireSpace (sp49) :=
  have _h1835 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  have _h1836 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic54 _ _ _ _ _ _ _ fact891 Shared02.fact168 Shared02.fact459 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact893 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact840 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact894 : T0Space (sp49) :=
  propLogic9 _ _ _ fact893 Shared02.fact237 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact895 : TopologyByExample.TDSpace (sp57) :=
  propLogic21 _ _ fact841 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact896 : ¬(T1Space (sp57)) :=
  have _h1845 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact897 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h1848 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact898 : ¬(T2Space (sp57)) :=
  have _h1851 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact899 : TopologyByExample.DSpace (sp57) :=
  propLogic21 _ _ fact848 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact900 : TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact870 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact901 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic21 _ _ fact900 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact902 : TopologyByExample.SoberSpace (sp57) :=
  propLogic21 _ _ fact850 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact903 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic17 _ _ fact854 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact904 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic96 _ _ _ fact856 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact905 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic18 _ _ fact859 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact906 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic18 _ _ fact858 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact907 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic21 _ _ fact863 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact908 : ¬(CompactSpace (sp57)) :=
  propLogic18 _ _ fact867 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact909 : LocallyCompactSpace (sp57) :=
  propLogic21 _ _ fact862 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact910 : ¬(PrespectralSpace (sp57)) :=
  propLogic18 _ _ fact875 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact911 : TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic5 _ _ fact870 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact912 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic21 _ _ fact911 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact913 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic18 _ _ fact878 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact914 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h1884 : Nonempty TopologyByExample.GillmanJerisonLambda := condition843
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact915 : ¬(Finite (sp57)) :=
  propLogic18 _ _ fact882 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact916 : ¬(Countable (sp57)) :=
  propLogic18 _ _ fact885 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact917 : ¬(FirstCountableTopology (sp57)) :=
  propLogic18 _ _ fact853 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact918 : ¬(SecondCountableTopology (sp57)) :=
  propLogic18 _ _ fact881 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact919 : BaireSpace (sp57) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact920 : T0Space (sp57) :=
  propLogic21 _ _ fact893 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact921 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic29 _ _ fact130 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact922 : ¬(T1Space (sp9)) :=
  have _h1901 : Nonempty (sp28) := condition303
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp28)))
private theorem fact923 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h1904 : Nonempty (sp28) := condition303
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp28)))
private theorem fact924 : ¬(T2Space (sp9)) :=
  have _h1907 : Nonempty (sp28) := condition303
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp28)))
private theorem fact925 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic29 _ _ fact134 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact926 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic29 _ _ fact135 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact927 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic29 _ _ fact136 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact928 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic28 _ _ fact143 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact929 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic33 _ _ _ fact151 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact930 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic29 _ _ fact159 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact931 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic29 _ _ fact163 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact932 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic29 _ _ fact166 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact933 : ¬(CompactSpace (sp9)) :=
  propLogic29 _ _ fact169 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact934 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic29 _ _ fact170 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact935 : ¬(PrespectralSpace (sp9)) :=
  propLogic29 _ _ fact171 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact936 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic29 _ _ fact172 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact937 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic29 _ _ fact174 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact938 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1936 : Nonempty (sp28) := condition303
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact939 : ¬(Finite (sp9)) :=
  propLogic29 _ _ fact177 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact940 : ¬(Countable (sp9)) :=
  propLogic29 _ _ fact181 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact941 : FirstCountableTopology (sp9) :=
  propLogic6 _ _ fact183 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact942 : ¬(SecondCountableTopology (sp9)) :=
  propLogic29 _ _ fact188 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact943 : BaireSpace (sp9) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact944 : T0Space (sp9) :=
  propLogic6 _ _ fact191 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact945 : TopologyByExample.TDSpace (sp24) :=
  propLogic53 _ _ _ fact149 Shared03.fact502 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact946 : ¬(T1Space (sp24)) :=
  propLogic50 _ _ _ Shared03.fact504 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact947 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic50 _ _ _ Shared03.fact496 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact948 : ¬(T2Space (sp24)) :=
  propLogic50 _ _ _ Shared03.fact506 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact949 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic50 _ _ _ Shared03.fact492 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact950 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic50 _ _ _ Shared03.fact507 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact951 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic50 _ _ _ Shared03.fact501 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact952 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic51 _ _ _ fact142 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact953 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic51 _ _ _ fact150 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact954 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic51 _ _ _ fact158 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact955 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic51 _ _ _ fact162 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact956 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic51 _ _ _ fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact957 : ¬(CompactSpace (sp24)) :=
  propLogic51 _ _ _ fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact958 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic51 _ _ _ fact161 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact959 : ¬(PrespectralSpace (sp24)) :=
  propLogic51 _ _ _ fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact960 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic50 _ _ _ Shared03.fact487 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact961 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic51 _ _ _ fact173 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact962 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic51 _ _ _ fact156 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact963 : ¬(Finite (sp24)) :=
  propLogic51 _ _ _ fact176 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact964 : ¬(Countable (sp24)) :=
  propLogic51 _ _ _ fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact965 : FirstCountableTopology (sp24) :=
  propLogic53 _ _ _ fact182 Shared03.fact494 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact966 : ¬(SecondCountableTopology (sp24)) :=
  propLogic51 _ _ _ fact187 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact967 : BaireSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.baireSpace
private theorem fact968 : BaireSpace (sp24) :=
  propLogic53 _ _ _ fact967 Shared03.fact485 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact969 : T0Space (sp24) :=
  propLogic53 _ _ _ fact190 Shared03.fact503 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact970 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic29 _ _ fact216 («conditional_rule.closed-extension-t-d» (X := (sp12)))
private theorem fact971 : ¬(T1Space (sp3)) :=
  have _h2001 : Nonempty (sp12) := condition354
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp12)))
private theorem fact972 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2004 : Nonempty (sp12) := condition354
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp12)))
private theorem fact973 : ¬(T2Space (sp3)) :=
  have _h2007 : Nonempty (sp12) := condition354
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp12)))
private theorem fact974 : TopologyByExample.DSpace (sp3) :=
  propLogic6 _ _ fact222 («conditional_rule.closed-extension-d-space» (X := (sp12)))
private theorem fact975 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic29 _ _ fact223 («conditional_rule.closed-extension-well-filtered» (X := (sp12)))
private theorem fact976 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic29 _ _ fact224 («conditional_rule.closed-extension-sober» (X := (sp12)))
private theorem fact977 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic28 _ _ fact225 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp12)))
private theorem fact978 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic33 _ _ _ fact226 («conditional_rule.closed-extension-scott» (X := (sp12)))
private theorem fact979 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic29 _ _ fact227 («conditional_rule.closed-extension-b-space» (X := (sp12)))
private theorem fact980 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic29 _ _ fact228 («conditional_rule.closed-extension-c-space» (X := (sp12)))
private theorem fact981 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic29 _ _ fact232 («conditional_rule.closed-extension-core-compact» (X := (sp12)))
private theorem fact982 : ¬(CompactSpace (sp3)) :=
  propLogic29 _ _ fact234 («conditional_rule.closed-extension-compact» (X := (sp12)))
private theorem fact983 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic29 _ _ fact236 («conditional_rule.closed-extension-locally-compact» (X := (sp12)))
private theorem fact984 : ¬(PrespectralSpace (sp3)) :=
  propLogic29 _ _ fact238 («conditional_rule.closed-extension-compact-open-basis» (X := (sp12)))
private theorem fact985 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic29 _ _ fact240 («conditional_rule.closed-extension-coherent» (X := (sp12)))
private theorem fact986 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic29 _ _ fact242 («conditional_rule.closed-extension-noetherian» (X := (sp12)))
private theorem fact987 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2036 : Nonempty (sp12) := condition354
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp12)))
private theorem fact988 : ¬(Finite (sp3)) :=
  propLogic29 _ _ fact244 («conditional_rule.closed-extension-finite» (X := (sp12)))
private theorem fact989 : ¬(Countable (sp3)) :=
  propLogic29 _ _ fact246 («conditional_rule.closed-extension-countable» (X := (sp12)))
private theorem fact990 : FirstCountableTopology (sp3) :=
  propLogic6 _ _ fact248 («conditional_rule.closed-extension-first-countable» (X := (sp12)))
private theorem fact991 : ¬(SecondCountableTopology (sp3)) :=
  propLogic29 _ _ fact250 («conditional_rule.closed-extension-second-countable» (X := (sp12)))
private theorem fact992 : BaireSpace (sp3) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp12)))
private theorem fact993 : T0Space (sp3) :=
  propLogic6 _ _ fact253 («conditional_rule.closed-extension-t0» (X := (sp12)))
private theorem fact994 : TopologyByExample.TDSpace (sp17) :=
  propLogic6 _ _ fact278 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact995 : ¬(T1Space (sp17)) :=
  have _h2053 : Nonempty (sp44) := condition379
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact996 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2056 : Nonempty (sp44) := condition379
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact997 : ¬(T2Space (sp17)) :=
  have _h2059 : Nonempty (sp44) := condition379
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact998 : TopologyByExample.DSpace (sp17) :=
  propLogic6 _ _ fact282 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact999 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic29 _ _ fact283 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1000 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic29 _ _ fact284 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1001 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic28 _ _ fact285 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1002 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic33 _ _ _ fact286 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1003 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic29 _ _ fact287 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1004 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic29 _ _ fact288 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1005 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic29 _ _ fact289 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1006 : ¬(CompactSpace (sp17)) :=
  propLogic29 _ _ fact290 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1007 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic29 _ _ fact291 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1008 : ¬(PrespectralSpace (sp17)) :=
  propLogic29 _ _ fact292 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1009 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic29 _ _ fact293 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1010 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic29 _ _ fact294 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1011 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2088 : Nonempty (sp44) := condition379
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1012 : ¬(Finite (sp17)) :=
  propLogic29 _ _ fact296 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1013 : ¬(Countable (sp17)) :=
  propLogic29 _ _ fact297 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1014 : FirstCountableTopology (sp17) :=
  propLogic6 _ _ fact298 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1015 : ¬(SecondCountableTopology (sp17)) :=
  propLogic29 _ _ fact299 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1016 : BaireSpace (sp17) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1017 : T0Space (sp17) :=
  propLogic6 _ _ fact301 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1018 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic27 _ _ _ Shared01.fact969 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1019 : ¬(T1Space (sp36)) :=
  propLogic27 _ _ _ Shared01.fact972 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1020 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic27 _ _ _ Shared01.fact960 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1021 : ¬(T2Space (sp36)) :=
  propLogic27 _ _ _ Shared01.fact974 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1022 : TopologyByExample.DSpace (sp36) :=
  propLogic30 _ _ _ fact220 Shared01.fact954 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1023 : TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact152 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1024 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic30 _ _ _ fact1023 Shared01.fact975 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1025 : TopologyByExample.SoberSpace (sp36) :=
  propLogic30 _ _ _ fact164 Shared01.fact968 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1026 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic32 _ _ _ fact142 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1027 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic32 _ _ _ fact150 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1028 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic32 _ _ _ fact158 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1029 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic32 _ _ _ fact162 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1030 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic32 _ _ _ fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1031 : ¬(CompactSpace (sp36)) :=
  propLogic32 _ _ _ fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1032 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic32 _ _ _ fact161 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1033 : ¬(PrespectralSpace (sp36)) :=
  propLogic32 _ _ _ fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1034 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic27 _ _ _ Shared01.fact941 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1035 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic32 _ _ _ fact173 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1036 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic32 _ _ _ fact156 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1037 : ¬(Finite (sp36)) :=
  propLogic32 _ _ _ fact176 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1038 : ¬(Countable (sp36)) :=
  propLogic32 _ _ _ fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1039 : FirstCountableTopology (sp36) :=
  propLogic30 _ _ _ fact182 Shared01.fact958 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1040 : ¬(SecondCountableTopology (sp36)) :=
  propLogic32 _ _ _ fact187 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1041 : BaireSpace (sp36) :=
  propLogic30 _ _ _ fact967 Shared01.fact934 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1042 : T0Space (sp36) :=
  propLogic30 _ _ _ fact190 Shared01.fact971 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1043 : TopologyByExample.TDSpace (sp55) :=
  propLogic9 _ _ _ fact149 Shared02.fact455 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1044 : ¬(T1Space (sp55)) :=
  have _h2155 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2156 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic35 _ _ _ Shared02.fact456 («conditional_rule.product-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1045 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2159 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2160 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic59 _ _ _ Shared02.fact451 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1046 : ¬(T2Space (sp55)) :=
  have _h2163 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2164 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic35 _ _ _ Shared02.fact457 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1047 : TopologyByExample.DSpace (sp55) :=
  propLogic9 _ _ _ fact220 Shared02.fact448 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1048 : TopologyByExample.SoberSpace (sp55) :=
  propLogic9 _ _ _ fact164 Shared02.fact454 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1049 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic4 _ _ fact1048 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp55)))
private theorem fact1050 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h2173 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2174 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact142 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1051 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h2177 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2178 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic37 _ _ _ _ _ fact150 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1052 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h2181 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2182 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact158 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1053 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h2185 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2186 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact162 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1054 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  have _h2189 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2190 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact165 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1055 : ¬(CompactSpace (sp55)) :=
  have _h2193 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2194 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact168 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1056 : ¬(LocallyCompactSpace (sp55)) :=
  have _h2197 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2198 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic55 _ _ _ fact161 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1057 : ¬(PrespectralSpace (sp55)) :=
  have _h2201 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2202 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact157 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1058 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h2205 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2206 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic58 _ _ _ _ _ Shared02.fact146 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1059 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h2209 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2210 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact173 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1060 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2213 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2214 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact156 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1061 : ¬(Finite (sp55)) :=
  have _h2217 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2218 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact176 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1062 : ¬(Countable (sp55)) :=
  have _h2221 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2222 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact180 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1063 : FirstCountableTopology (sp55) :=
  propLogic9 _ _ _ fact182 Shared02.fact450 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1064 : ¬(SecondCountableTopology (sp55)) :=
  have _h2227 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic17 _ _ fact187 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1065 : BaireSpace (sp55) :=
  have _h2230 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2231 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic54 _ _ _ _ _ _ _ fact967 Shared02.fact168 Shared02.fact459 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1066 : T0Space (sp55) :=
  propLogic9 _ _ _ fact190 Shared02.fact237 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1067 : TopologyByExample.TDSpace (sp58) :=
  propLogic10 _ _ _ fact149 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1068 : T1Space (sp58) :=
  propLogic10 _ _ _ fact148 Shared03.fact310 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1069 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h2240 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2241 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic66 _ _ _ Shared03.fact495 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1070 : ¬(T2Space (sp58)) :=
  have _h2244 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2245 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact505 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1071 : TopologyByExample.SoberSpace (sp58) :=
  propLogic10 _ _ _ fact164 Shared03.fact463 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1072 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic4 _ _ fact1071 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp58)))
private theorem fact1073 : ¬(AlexandrovDiscrete (sp58)) :=
  have _h2252 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2253 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact313 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1074 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  have _h2256 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2257 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic71 _ _ _ _ _ Shared03.fact355 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1075 : ¬(TopologyByExample.BSpace (sp58)) :=
  have _h2260 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2261 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact319 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1076 : ¬(TopologyByExample.CSpace (sp58)) :=
  have _h2264 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2265 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact318 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1077 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h2268 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2269 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact311 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1078 : ¬(Finite (sp58)) :=
  have _h2272 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2273 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact341 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1079 : BaireSpace (sp58) :=
  have _h2276 : Nonempty TopologyByExample.HalfDisc := condition229
  have _h2277 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic64 _ _ _ _ _ _ _ fact967 Shared03.fact462 Shared03.fact464 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1080 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic18 _ _ fact302 («conditional_rule.closed-extension-t-d» (X := (sp10)))
private theorem fact1081 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic18 _ _ fact307 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1082 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact1081 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1083 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic18 _ _ fact318 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1084 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact1083 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1085 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic19 _ («conditional_rule.closed-extension-path-connected» (X := (sp10)))
private theorem fact1086 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  have _h2294 : Nonempty (sp28) := condition303
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp28)))
private theorem fact1087 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic17 _ _ fact1086 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp10)))
private theorem fact1088 : ¬(T2Space (sp1)) :=
  propLogic25 _ _ _ fact1085 fact1087 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1089 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic18 _ _ fact308 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1090 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic18 _ _ fact309 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1091 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic17 _ _ fact310 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1092 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic96 _ _ _ fact311 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1093 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic18 _ _ fact312 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1094 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic18 _ _ fact313 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1095 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic18 _ _ fact314 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1096 : CompactSpace (sp1) :=
  propLogic21 _ _ fact315 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1097 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic18 _ _ fact316 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1098 : ¬(PrespectralSpace (sp1)) :=
  propLogic18 _ _ fact317 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1099 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic18 _ _ fact319 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1100 : PreconnectedSpace (sp1) :=
  propLogic5 _ _ fact1085 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact1101 : ¬(SecondCountableTopology (sp1)) :=
  propLogic18 _ _ fact324 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1102 : ¬(IndiscreteTopology (sp1)) :=
  propLogic3 _ _ fact1101 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp1)))
private theorem fact1103 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic40 _ _ _ fact1100 fact1102 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp1)))
private theorem fact1104 : ¬(Finite (sp1)) :=
  propLogic18 _ _ fact321 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1105 : ¬(Countable (sp1)) :=
  propLogic18 _ _ fact322 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1106 : FirstCountableTopology (sp1) :=
  propLogic21 _ _ fact323 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1107 : BaireSpace (sp1) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1108 : T0Space (sp1) :=
  propLogic21 _ _ fact326 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1109 : TopologyByExample.TDSpace (sp8) :=
  propLogic6 _ _ fact945 («conditional_rule.open-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1110 : Nonempty (sp24) := by
  have h2342 : Nonempty TopologyByExample.HalfDisc := condition229
  let : Nonempty TopologyByExample.HalfDisc := h2342
  have h2341 : Nonempty (sp24) := inferInstance
  exact h2341
private theorem fact1111 : ¬(T1Space (sp8)) :=
  have _h2343 : Nonempty (sp24) := condition1110
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp24)))
private theorem fact1112 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2346 : Nonempty (sp24) := condition1110
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp24)))
private theorem fact1113 : ¬(T2Space (sp8)) :=
  have _h2349 : Nonempty (sp24) := condition1110
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp24)))
private theorem fact1114 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic29 _ _ fact949 («conditional_rule.open-extension-d-space» (X := (sp24)))
private theorem fact1115 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic29 _ _ fact950 («conditional_rule.open-extension-well-filtered» (X := (sp24)))
private theorem fact1116 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic29 _ _ fact951 («conditional_rule.open-extension-sober» (X := (sp24)))
private theorem fact1117 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic29 _ _ fact952 («conditional_rule.open-extension-alexandrov» (X := (sp24)))
private theorem fact1118 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic29 _ _ fact953 («conditional_rule.open-extension-scott» (X := (sp24)))
private theorem fact1119 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic29 _ _ fact954 («conditional_rule.open-extension-b-space» (X := (sp24)))
private theorem fact1120 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic29 _ _ fact955 («conditional_rule.open-extension-c-space» (X := (sp24)))
private theorem fact1121 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic29 _ _ fact956 («conditional_rule.open-extension-core-compact» (X := (sp24)))
private theorem fact1122 : CompactSpace (sp8) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp24)))
private theorem fact1123 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic29 _ _ fact958 («conditional_rule.open-extension-locally-compact» (X := (sp24)))
private theorem fact1124 : ¬(PrespectralSpace (sp8)) :=
  propLogic29 _ _ fact959 («conditional_rule.open-extension-compact-open-basis» (X := (sp24)))
private theorem fact1125 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic29 _ _ fact960 («conditional_rule.open-extension-coherent» (X := (sp24)))
private theorem fact1126 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic29 _ _ fact961 («conditional_rule.open-extension-noetherian» (X := (sp24)))
private theorem fact1127 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2378 : Nonempty (sp24) := condition1110
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact1128 : ¬(Finite (sp8)) :=
  propLogic29 _ _ fact963 («conditional_rule.open-extension-finite» (X := (sp24)))
private theorem fact1129 : ¬(Countable (sp8)) :=
  propLogic29 _ _ fact964 («conditional_rule.open-extension-countable» (X := (sp24)))
private theorem fact1130 : FirstCountableTopology (sp8) :=
  propLogic6 _ _ fact965 («conditional_rule.open-extension-first-countable» (X := (sp24)))
private theorem fact1131 : ¬(SecondCountableTopology (sp8)) :=
  propLogic29 _ _ fact966 («conditional_rule.open-extension-second-countable» (X := (sp24)))
private theorem fact1132 : BaireSpace (sp8) :=
  propLogic6 _ _ fact968 («conditional_rule.open-extension-baire» (X := (sp24)))
private theorem fact1133 : T0Space (sp8) :=
  propLogic6 _ _ fact969 («conditional_rule.open-extension-t0» (X := (sp24)))
private theorem fact1134 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic18 _ _ fact352 («conditional_rule.closed-extension-t-d» (X := (sp4)))
private theorem fact1135 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact1134 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1136 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic18 _ _ fact369 («conditional_rule.closed-extension-coherent» (X := (sp4)))
private theorem fact1137 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic1 _ _ fact1136 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1138 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic19 _ («conditional_rule.closed-extension-path-connected» (X := (sp4)))
private theorem fact1139 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h2405 : Nonempty (sp12) := condition354
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp12)))
private theorem fact1140 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic17 _ _ fact1139 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp4)))
private theorem fact1141 : ¬(T2Space (sp0)) :=
  propLogic25 _ _ _ fact1138 fact1140 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1142 : TopologyByExample.DSpace (sp0) :=
  propLogic21 _ _ fact358 («conditional_rule.closed-extension-d-space» (X := (sp4)))
private theorem fact1143 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic18 _ _ fact359 («conditional_rule.closed-extension-well-filtered» (X := (sp4)))
private theorem fact1144 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic18 _ _ fact360 («conditional_rule.closed-extension-sober» (X := (sp4)))
private theorem fact1145 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic17 _ _ fact361 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp4)))
private theorem fact1146 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic96 _ _ _ fact362 («conditional_rule.closed-extension-scott» (X := (sp4)))
private theorem fact1147 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic18 _ _ fact363 («conditional_rule.closed-extension-b-space» (X := (sp4)))
private theorem fact1148 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic18 _ _ fact364 («conditional_rule.closed-extension-c-space» (X := (sp4)))
private theorem fact1149 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic18 _ _ fact365 («conditional_rule.closed-extension-core-compact» (X := (sp4)))
private theorem fact1150 : CompactSpace (sp0) :=
  propLogic21 _ _ fact366 («conditional_rule.closed-extension-compact» (X := (sp4)))
private theorem fact1151 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic18 _ _ fact367 («conditional_rule.closed-extension-locally-compact» (X := (sp4)))
private theorem fact1152 : ¬(PrespectralSpace (sp0)) :=
  propLogic18 _ _ fact368 («conditional_rule.closed-extension-compact-open-basis» (X := (sp4)))
private theorem fact1153 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic18 _ _ fact370 («conditional_rule.closed-extension-noetherian» (X := (sp4)))
private theorem fact1154 : PreconnectedSpace (sp0) :=
  propLogic5 _ _ fact1138 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact1155 : ¬(SecondCountableTopology (sp0)) :=
  propLogic18 _ _ fact375 («conditional_rule.closed-extension-second-countable» (X := (sp4)))
private theorem fact1156 : ¬(IndiscreteTopology (sp0)) :=
  propLogic3 _ _ fact1155 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp0)))
private theorem fact1157 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic40 _ _ _ fact1154 fact1156 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp0)))
private theorem fact1158 : ¬(Finite (sp0)) :=
  propLogic18 _ _ fact372 («conditional_rule.closed-extension-finite» (X := (sp4)))
private theorem fact1159 : ¬(Countable (sp0)) :=
  propLogic18 _ _ fact373 («conditional_rule.closed-extension-countable» (X := (sp4)))
private theorem fact1160 : FirstCountableTopology (sp0) :=
  propLogic21 _ _ fact374 («conditional_rule.closed-extension-first-countable» (X := (sp4)))
private theorem fact1161 : BaireSpace (sp0) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp4)))
private theorem fact1162 : T0Space (sp0) :=
  propLogic21 _ _ fact377 («conditional_rule.closed-extension-t0» (X := (sp4)))
private theorem fact1163 : TopologyByExample.TDSpace (sp5) :=
  propLogic21 _ _ fact378 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1164 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic19 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact1165 : PreconnectedSpace (sp5) :=
  propLogic5 _ _ fact1164 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp5)))
private theorem fact1166 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic19 _ («conditional_rule.closed-extension-isolated-point» (X := (sp21)))
private theorem fact1167 : PreconnectedSpace (sp21) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (sp44)))
private theorem fact1168 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact154 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact1169 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact1168 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1170 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic40 _ _ _ fact138 fact1169 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
private theorem fact1171 : ¬(TotallyDisconnectedSpace (sp44)) :=
  propLogic51 _ _ _ fact1170 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1172 : ¬(TopologyByExample.HasDispersionPoint (sp21)) :=
  propLogic114 _ _ fact1171 («conditional_rule.open-extension-dispersion-point» (X := (sp44)))
private theorem fact1173 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
private theorem fact1174 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic115 _ _ _ fact1173 fact184 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
private theorem fact1175 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic3 _ _ fact1174 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
private theorem fact1176 : ¬(CompletelyNormalSpace (sp44)) :=
  propLogic51 _ _ _ fact1175 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1177 : ¬(CompletelyNormalSpace (sp21)) :=
  propLogic29 _ _ fact1176 («conditional_rule.open-extension-completely-normal» (X := (sp44)))
private theorem fact1178 : ¬(TopologyByExample.BiconnectedSpace (sp21)) :=
  propLogic116 _ _ _ _ fact380 fact1172 fact1177 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp21)) (h1 := h1) (h3 := h3))
private theorem fact1179 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic117 _ _ _ fact1167 fact1178 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp21)))
private theorem fact1180 : ¬(Subsingleton (sp5)) :=
  propLogic1 _ _ fact1179 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp5)))
private theorem fact1181 : ¬(T1Space (sp5)) :=
  propLogic77 _ _ _ _ fact1165 fact1166 fact1180 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp5)))
private theorem fact1182 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic18 _ _ fact394 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1183 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic1 _ _ fact1182 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp5)))
private theorem fact1184 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h2494 : Nonempty (sp44) := condition379
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp44)))
private theorem fact1185 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic17 _ _ fact1184 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact1186 : ¬(T2Space (sp5)) :=
  propLogic25 _ _ _ fact1164 fact1185 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1187 : TopologyByExample.DSpace (sp5) :=
  propLogic21 _ _ fact383 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1188 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic18 _ _ fact384 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1189 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic18 _ _ fact385 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1190 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic17 _ _ fact386 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1191 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic96 _ _ _ fact387 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1192 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic18 _ _ fact388 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1193 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic18 _ _ fact389 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1194 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic18 _ _ fact390 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1195 : CompactSpace (sp5) :=
  propLogic21 _ _ fact391 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1196 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic18 _ _ fact392 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1197 : ¬(PrespectralSpace (sp5)) :=
  propLogic18 _ _ fact393 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1198 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic18 _ _ fact395 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1199 : ¬(SecondCountableTopology (sp5)) :=
  propLogic18 _ _ fact400 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1200 : ¬(IndiscreteTopology (sp5)) :=
  propLogic3 _ _ fact1199 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp5)))
private theorem fact1201 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic40 _ _ _ fact1165 fact1200 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp5)))
private theorem fact1202 : ¬(Finite (sp5)) :=
  propLogic18 _ _ fact397 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1203 : ¬(Countable (sp5)) :=
  propLogic18 _ _ fact398 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1204 : FirstCountableTopology (sp5) :=
  propLogic21 _ _ fact399 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1205 : BaireSpace (sp5) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1206 : T0Space (sp5) :=
  propLogic21 _ _ fact402 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1207 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic29 _ _ fact1018 («conditional_rule.open-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1208 : Nonempty (sp36) := by
  have h2542 : Nonempty TopologyByExample.HalfDisc := condition229
  let : Nonempty TopologyByExample.HalfDisc := h2542
  have h2541 : Nonempty (sp36) := inferInstance
  exact h2541
private theorem fact1209 : ¬(T1Space (sp16)) :=
  have _h2543 : Nonempty (sp36) := condition1208
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp36)))
private theorem fact1210 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h2546 : Nonempty (sp36) := condition1208
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp36)))
private theorem fact1211 : ¬(T2Space (sp16)) :=
  have _h2549 : Nonempty (sp36) := condition1208
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp36)))
private theorem fact1212 : TopologyByExample.DSpace (sp16) :=
  propLogic6 _ _ fact1022 («conditional_rule.open-extension-d-space» (X := (sp36)))
private theorem fact1213 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic6 _ _ fact1024 («conditional_rule.open-extension-well-filtered» (X := (sp36)))
private theorem fact1214 : TopologyByExample.SoberSpace (sp16) :=
  propLogic6 _ _ fact1025 («conditional_rule.open-extension-sober» (X := (sp36)))
private theorem fact1215 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic29 _ _ fact1026 («conditional_rule.open-extension-alexandrov» (X := (sp36)))
private theorem fact1216 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic29 _ _ fact1027 («conditional_rule.open-extension-scott» (X := (sp36)))
private theorem fact1217 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic29 _ _ fact1028 («conditional_rule.open-extension-b-space» (X := (sp36)))
private theorem fact1218 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic29 _ _ fact1029 («conditional_rule.open-extension-c-space» (X := (sp36)))
private theorem fact1219 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic29 _ _ fact1030 («conditional_rule.open-extension-core-compact» (X := (sp36)))
private theorem fact1220 : CompactSpace (sp16) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp36)))
private theorem fact1221 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic29 _ _ fact1032 («conditional_rule.open-extension-locally-compact» (X := (sp36)))
private theorem fact1222 : ¬(PrespectralSpace (sp16)) :=
  propLogic29 _ _ fact1033 («conditional_rule.open-extension-compact-open-basis» (X := (sp36)))
private theorem fact1223 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic29 _ _ fact1034 («conditional_rule.open-extension-coherent» (X := (sp36)))
private theorem fact1224 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic29 _ _ fact1035 («conditional_rule.open-extension-noetherian» (X := (sp36)))
private theorem fact1225 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h2578 : Nonempty (sp36) := condition1208
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1226 : ¬(Finite (sp16)) :=
  propLogic29 _ _ fact1037 («conditional_rule.open-extension-finite» (X := (sp36)))
private theorem fact1227 : ¬(Countable (sp16)) :=
  propLogic29 _ _ fact1038 («conditional_rule.open-extension-countable» (X := (sp36)))
private theorem fact1228 : FirstCountableTopology (sp16) :=
  propLogic6 _ _ fact1039 («conditional_rule.open-extension-first-countable» (X := (sp36)))
private theorem fact1229 : ¬(SecondCountableTopology (sp16)) :=
  propLogic29 _ _ fact1040 («conditional_rule.open-extension-second-countable» (X := (sp36)))
private theorem fact1230 : BaireSpace (sp16) :=
  propLogic6 _ _ fact1041 («conditional_rule.open-extension-baire» (X := (sp36)))
private theorem fact1231 : T0Space (sp16) :=
  propLogic6 _ _ fact1042 («conditional_rule.open-extension-t0» (X := (sp36)))
private theorem fact1232 : TopologyByExample.TDSpace (sp31) :=
  propLogic6 _ _ fact1067 («conditional_rule.open-extension-t-d» (X := (sp58)))
private theorem fact1233 : ¬(T1Space (sp31)) :=
  have _h2595 : Nonempty (sp58) := condition353
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact1234 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2598 : Nonempty (sp58) := condition353
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact1235 : ¬(T2Space (sp31)) :=
  have _h2601 : Nonempty (sp58) := condition353
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact1236 : TopologyByExample.DSpace (sp31) :=
  propLogic6 _ _ fact221 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact1237 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic6 _ _ fact1072 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact1238 : TopologyByExample.SoberSpace (sp31) :=
  propLogic6 _ _ fact1071 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact1239 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic29 _ _ fact1073 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact1240 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic29 _ _ fact1074 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact1241 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic29 _ _ fact1075 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact1242 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic29 _ _ fact1076 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact1243 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic29 _ _ fact231 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact1244 : CompactSpace (sp31) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact1245 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic29 _ _ fact235 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact1246 : ¬(PrespectralSpace (sp31)) :=
  propLogic29 _ _ fact237 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact1247 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic29 _ _ fact239 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact1248 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic29 _ _ fact241 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact1249 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2630 : Nonempty (sp58) := condition353
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1250 : ¬(Finite (sp31)) :=
  propLogic29 _ _ fact1078 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact1251 : ¬(Countable (sp31)) :=
  propLogic29 _ _ fact245 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact1252 : FirstCountableTopology (sp31) :=
  propLogic6 _ _ fact247 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact1253 : ¬(SecondCountableTopology (sp31)) :=
  propLogic29 _ _ fact249 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact1254 : BaireSpace (sp31) :=
  propLogic6 _ _ fact1079 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact1255 : T0Space (sp31) :=
  propLogic6 _ _ fact252 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact1256 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic29 _ _ fact403 («conditional_rule.closed-extension-t-d» (X := (sp11)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1257 : Nonempty (sp56) := by
  have h2649 : Nonempty TopologyByExample.Helly.Space := condition437
  let : Nonempty TopologyByExample.Helly.Space := h2649
  have h2650 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2650
  have h2648 : Nonempty (sp56) := inferInstance
  exact h2648
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1258 : Nonempty (sp11) := by
  have h2651 : Nonempty (sp56) := condition1257
  let : Nonempty (sp56) := h2651
  have h2647 : Nonempty (sp11) := inferInstance
  exact h2647
private theorem fact1259 : ¬(T1Space (sp2)) :=
  have _h2652 : Nonempty (sp11) := condition1258
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp11)))
private theorem fact1260 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h2655 : Nonempty (sp11) := condition1258
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp11)))
private theorem fact1261 : ¬(T2Space (sp2)) :=
  have _h2658 : Nonempty (sp11) := condition1258
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp11)))
private theorem fact1262 : TopologyByExample.DSpace (sp2) :=
  propLogic6 _ _ fact411 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact1263 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic29 _ _ fact412 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact1264 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic29 _ _ fact413 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact1265 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic28 _ _ fact414 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact1266 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic33 _ _ _ fact415 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact1267 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic29 _ _ fact416 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact1268 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic29 _ _ fact417 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact1269 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic6 _ _ fact424 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact1270 : CompactSpace (sp2) :=
  propLogic6 _ _ fact426 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact1271 : LocallyCompactSpace (sp2) :=
  propLogic6 _ _ fact428 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact1272 : ¬(PrespectralSpace (sp2)) :=
  propLogic29 _ _ fact439 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact1273 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic29 _ _ fact441 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact1274 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic29 _ _ fact443 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact1275 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h2687 : Nonempty (sp11) := condition1258
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp11)))
private theorem fact1276 : ¬(Finite (sp2)) :=
  propLogic29 _ _ fact445 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact1277 : ¬(Countable (sp2)) :=
  propLogic29 _ _ fact447 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact1278 : FirstCountableTopology (sp2) :=
  propLogic6 _ _ fact450 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact1279 : ¬(SecondCountableTopology (sp2)) :=
  propLogic29 _ _ fact454 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact1280 : BaireSpace (sp2) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact1281 : T0Space (sp2) :=
  propLogic6 _ _ fact458 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact1282 : TopologyByExample.TDSpace (sp14) :=
  propLogic6 _ _ fact495 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1283 : Nonempty (sp40) := by
  have h2705 : Nonempty TopologyByExample.Helly.Space := condition437
  let : Nonempty TopologyByExample.Helly.Space := h2705
  have h2704 : Nonempty (sp40) := inferInstance
  exact h2704
private theorem fact1284 : ¬(T1Space (sp14)) :=
  have _h2706 : Nonempty (sp40) := condition1283
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1285 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2709 : Nonempty (sp40) := condition1283
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1286 : ¬(T2Space (sp14)) :=
  have _h2712 : Nonempty (sp40) := condition1283
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1287 : TopologyByExample.DSpace (sp14) :=
  propLogic6 _ _ fact499 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1288 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic29 _ _ fact500 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1289 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic29 _ _ fact501 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1290 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic28 _ _ fact502 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1291 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic33 _ _ _ fact503 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1292 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic29 _ _ fact504 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1293 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic29 _ _ fact505 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1294 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic6 _ _ fact506 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1295 : CompactSpace (sp14) :=
  propLogic6 _ _ fact507 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1296 : LocallyCompactSpace (sp14) :=
  propLogic6 _ _ fact508 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1297 : ¬(PrespectralSpace (sp14)) :=
  propLogic29 _ _ fact509 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1298 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic29 _ _ fact510 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1299 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic29 _ _ fact511 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1300 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2741 : Nonempty (sp40) := condition1283
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1301 : ¬(Finite (sp14)) :=
  propLogic29 _ _ fact513 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1302 : ¬(Countable (sp14)) :=
  propLogic29 _ _ fact514 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1303 : FirstCountableTopology (sp14) :=
  propLogic6 _ _ fact515 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1304 : ¬(SecondCountableTopology (sp14)) :=
  propLogic29 _ _ fact516 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1305 : BaireSpace (sp14) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1306 : T0Space (sp14) :=
  propLogic6 _ _ fact518 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1307 : TopologyByExample.TDSpace (sp54) :=
  propLogic9 _ _ _ fact459 Shared02.fact455 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1308 : ¬(T1Space (sp54)) :=
  have _h2758 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2759 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic35 _ _ _ Shared02.fact456 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1309 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2762 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2763 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic59 _ _ _ Shared02.fact451 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1310 : ¬(T2Space (sp54)) :=
  have _h2766 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2767 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic35 _ _ _ Shared02.fact457 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1311 : TopologyByExample.DSpace (sp54) :=
  propLogic9 _ _ _ fact409 Shared02.fact448 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1312 : TopologyByExample.SoberSpace (sp54) :=
  propLogic9 _ _ _ fact484 Shared02.fact454 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1313 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic4 _ _ fact1312 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact1314 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h2776 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2777 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact471 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1315 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h2780 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2781 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic37 _ _ _ _ _ fact473 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1316 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h2784 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2785 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact476 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1317 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h2788 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2789 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact475 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1318 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic9 _ _ _ fact422 Shared02.fact169 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1319 : CompactSpace (sp54) :=
  propLogic9 _ _ _ fact418 Shared02.fact446 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1320 : LocallyCompactSpace (sp54) :=
  propLogic9 _ _ _ fact421 Shared02.fact168 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1321 : ¬(PrespectralSpace (sp54)) :=
  have _h2798 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2799 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact436 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1322 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h2802 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2803 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic58 _ _ _ _ _ Shared02.fact146 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1323 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h2806 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2807 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact485 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1324 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2810 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2811 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact435 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1325 : ¬(Finite (sp54)) :=
  have _h2814 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2815 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact488 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1326 : ¬(Countable (sp54)) :=
  have _h2818 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2819 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic26 _ _ _ fact469 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1327 : FirstCountableTopology (sp54) :=
  propLogic9 _ _ _ fact448 Shared02.fact450 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1328 : ¬(SecondCountableTopology (sp54)) :=
  have _h2824 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic17 _ _ fact452 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1329 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact418 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact1330 : BaireSpace TopologyByExample.Helly.Space :=
  propLogic9 _ _ _ fact1329 fact420 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.Helly.Space)))
private theorem fact1331 : BaireSpace (sp54) :=
  have _h2831 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2832 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition844
  propLogic54 _ _ _ _ _ _ _ fact1330 Shared02.fact168 Shared02.fact459 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1332 : T0Space (sp54) :=
  propLogic9 _ _ _ fact456 Shared02.fact237 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1333 : TopologyByExample.TDSpace (sp56) :=
  propLogic10 _ _ _ fact459 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1334 : T1Space (sp56) :=
  propLogic10 _ _ _ fact408 Shared03.fact310 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1335 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2841 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2842 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic66 _ _ _ Shared03.fact495 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1336 : ¬(T2Space (sp56)) :=
  have _h2845 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2846 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact505 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1337 : TopologyByExample.SoberSpace (sp56) :=
  propLogic10 _ _ _ fact484 Shared03.fact463 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1338 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic4 _ _ fact1337 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp56)))
private theorem fact1339 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h2853 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2854 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact313 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1340 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h2857 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2858 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic71 _ _ _ _ _ Shared03.fact355 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1341 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h2861 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2862 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact319 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1342 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h2865 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2866 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact318 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1343 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2869 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2870 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact311 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1344 : ¬(Finite (sp56)) :=
  have _h2873 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2874 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic27 _ _ _ Shared03.fact341 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1345 : BaireSpace (sp56) :=
  have _h2877 : Nonempty TopologyByExample.Helly.Space := condition437
  have _h2878 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition230
  propLogic64 _ _ _ _ _ _ _ fact1330 Shared03.fact462 Shared03.fact464 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1346 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic29 _ _ fact519 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1347 : ¬(T1Space (sp38)) :=
  have _h2883 : Nonempty (sp64) := condition665
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1348 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h2886 : Nonempty (sp64) := condition665
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1349 : ¬(T2Space (sp38)) :=
  have _h2889 : Nonempty (sp64) := condition665
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1350 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic29 _ _ fact523 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1351 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic29 _ _ fact524 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1352 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic29 _ _ fact525 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1353 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic28 _ _ fact526 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1354 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic33 _ _ _ fact527 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1355 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic29 _ _ fact528 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1356 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic29 _ _ fact529 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1357 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic29 _ _ fact530 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1358 : ¬(CompactSpace (sp38)) :=
  propLogic29 _ _ fact531 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1359 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic29 _ _ fact532 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1360 : ¬(PrespectralSpace (sp38)) :=
  propLogic29 _ _ fact533 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1361 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic6 _ _ fact535 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1362 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic29 _ _ fact536 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1363 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h2918 : Nonempty (sp64) := condition665
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1364 : ¬(Finite (sp38)) :=
  propLogic29 _ _ fact538 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1365 : ¬(Countable (sp38)) :=
  propLogic29 _ _ fact539 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1366 : FirstCountableTopology (sp38) :=
  propLogic6 _ _ fact540 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1367 : ¬(SecondCountableTopology (sp38)) :=
  propLogic29 _ _ fact541 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1368 : BaireSpace (sp38) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1369 : T0Space (sp38) :=
  propLogic6 _ _ fact543 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1370 : TopologyByExample.TDSpace (sp53) :=
  propLogic30 _ _ _ fact149 Shared03.fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1371 : ¬(T1Space (sp53)) :=
  propLogic27 _ _ _ Shared03.fact124 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1372 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic27 _ _ _ Shared03.fact121 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1373 : ¬(T2Space (sp53)) :=
  propLogic27 _ _ _ Shared03.fact125 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1374 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic27 _ _ _ Shared03.fact115 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1375 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic27 _ _ _ Shared03.fact120 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1376 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic27 _ _ _ Shared03.fact122 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1377 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic32 _ _ _ fact142 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1378 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic27 _ _ _ Shared03.fact116 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1379 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic32 _ _ _ fact158 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1380 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic32 _ _ _ fact162 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1381 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic32 _ _ _ fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1382 : ¬(CompactSpace (sp53)) :=
  propLogic32 _ _ _ fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1383 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic32 _ _ _ fact161 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1384 : ¬(PrespectralSpace (sp53)) :=
  propLogic32 _ _ _ fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1385 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic30 _ _ _ fact534 Shared03.fact102 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1386 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic32 _ _ _ fact173 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1387 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic27 _ _ _ Shared03.fact126 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1388 : ¬(Finite (sp53)) :=
  propLogic27 _ _ _ Shared03.fact117 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1389 : ¬(Countable (sp53)) :=
  propLogic27 _ _ _ Shared03.fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1390 : FirstCountableTopology (sp53) :=
  propLogic30 _ _ _ fact182 Shared03.fact118 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1391 : ¬(SecondCountableTopology (sp53)) :=
  propLogic27 _ _ _ Shared03.fact109 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1392 : BaireSpace (sp53) :=
  propLogic30 _ _ _ fact967 Shared03.fact99 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1393 : T0Space (sp53) :=
  propLogic30 _ _ _ fact190 Shared03.fact119 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1394 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic29 _ _ fact568 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1395 : ¬(T1Space (sp22)) :=
  have _h2983 : Nonempty (sp47) := condition690
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1396 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2986 : Nonempty (sp47) := condition690
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1397 : ¬(T2Space (sp22)) :=
  have _h2989 : Nonempty (sp47) := condition690
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1398 : TopologyByExample.DSpace (sp22) :=
  propLogic6 _ _ fact572 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1399 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic29 _ _ fact573 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1400 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic29 _ _ fact574 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1401 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic28 _ _ fact575 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1402 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic33 _ _ _ fact576 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1403 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic29 _ _ fact577 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1404 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic29 _ _ fact578 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1405 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic29 _ _ fact579 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1406 : ¬(CompactSpace (sp22)) :=
  propLogic29 _ _ fact580 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1407 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic29 _ _ fact581 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1408 : ¬(PrespectralSpace (sp22)) :=
  propLogic29 _ _ fact582 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1409 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic6 _ _ fact583 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1410 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic29 _ _ fact584 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1411 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h3018 : Nonempty (sp47) := condition690
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1412 : ¬(Finite (sp22)) :=
  propLogic29 _ _ fact586 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1413 : ¬(Countable (sp22)) :=
  propLogic29 _ _ fact587 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1414 : FirstCountableTopology (sp22) :=
  propLogic6 _ _ fact588 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1415 : ¬(SecondCountableTopology (sp22)) :=
  propLogic29 _ _ fact589 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1416 : BaireSpace (sp22) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1417 : T0Space (sp22) :=
  propLogic6 _ _ fact591 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1418 : TopologyByExample.TDSpace (sp50) :=
  propLogic6 _ _ fact616 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1419 : ¬(T1Space (sp50)) :=
  have _h3035 : Nonempty (sp69) := condition715
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1420 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3038 : Nonempty (sp69) := condition715
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1421 : ¬(T2Space (sp50)) :=
  have _h3041 : Nonempty (sp69) := condition715
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1422 : TopologyByExample.DSpace (sp50) :=
  propLogic6 _ _ fact620 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1423 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic29 _ _ fact621 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1424 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic29 _ _ fact622 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1425 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic28 _ _ fact623 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1426 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic33 _ _ _ fact624 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1427 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic29 _ _ fact625 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1428 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic29 _ _ fact626 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1429 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic29 _ _ fact627 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1430 : ¬(CompactSpace (sp50)) :=
  propLogic29 _ _ fact628 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1431 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic29 _ _ fact629 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1432 : ¬(PrespectralSpace (sp50)) :=
  propLogic29 _ _ fact630 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1433 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic6 _ _ fact631 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1434 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic29 _ _ fact632 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1435 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3070 : Nonempty (sp69) := condition715
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1436 : ¬(Finite (sp50)) :=
  propLogic29 _ _ fact634 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1437 : ¬(Countable (sp50)) :=
  propLogic29 _ _ fact635 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1438 : FirstCountableTopology (sp50) :=
  propLogic6 _ _ fact636 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1439 : ¬(SecondCountableTopology (sp50)) :=
  propLogic29 _ _ fact637 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1440 : BaireSpace (sp50) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1441 : T0Space (sp50) :=
  propLogic6 _ _ fact639 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1442 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic35 _ _ _ Shared03.fact191 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1443 : ¬(T1Space (sp63)) :=
  propLogic35 _ _ _ Shared03.fact211 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1444 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic35 _ _ _ Shared03.fact209 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1445 : ¬(T2Space (sp63)) :=
  propLogic35 _ _ _ Shared03.fact212 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1446 : TopologyByExample.DSpace (sp63) :=
  propLogic52 _ _ _ fact220 Shared03.fact196 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1447 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic52 _ _ _ fact1023 Shared03.fact198 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1448 : TopologyByExample.SoberSpace (sp63) :=
  propLogic52 _ _ _ fact164 Shared03.fact197 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1449 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic26 _ _ _ fact142 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1450 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic26 _ _ _ fact150 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1451 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic26 _ _ _ fact158 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1452 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic26 _ _ _ fact162 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1453 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic26 _ _ _ fact165 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1454 : ¬(CompactSpace (sp63)) :=
  propLogic26 _ _ _ fact168 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1455 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic26 _ _ _ fact161 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1456 : ¬(PrespectralSpace (sp63)) :=
  propLogic26 _ _ _ fact157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1457 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic52 _ _ _ fact534 Shared03.fact201 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1458 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic26 _ _ _ fact173 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1459 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic26 _ _ _ fact156 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1460 : ¬(Finite (sp63)) :=
  propLogic26 _ _ _ fact176 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1461 : ¬(Countable (sp63)) :=
  propLogic26 _ _ _ fact180 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1462 : FirstCountableTopology (sp63) :=
  propLogic52 _ _ _ fact182 Shared03.fact208 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1463 : ¬(SecondCountableTopology (sp63)) :=
  propLogic26 _ _ _ fact187 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1464 : BaireSpace (sp63) :=
  propLogic52 _ _ _ fact967 Shared03.fact199 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1465 : T0Space (sp63) :=
  propLogic52 _ _ _ fact190 Shared03.fact190 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1466 : TopologyByExample.TDSpace (sp66) :=
  propLogic21 _ _ fact149 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1467 : ¬(T1Space (sp66)) :=
  have _h3135 : Nonempty TopologyByExample.HalfDisc := condition229
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1468 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h3138 : Nonempty TopologyByExample.HalfDisc := condition229
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1469 : ¬(T2Space (sp66)) :=
  have _h3141 : Nonempty TopologyByExample.HalfDisc := condition229
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1470 : TopologyByExample.DSpace (sp66) :=
  propLogic21 _ _ fact220 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1471 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic21 _ _ fact1023 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1472 : TopologyByExample.SoberSpace (sp66) :=
  propLogic21 _ _ fact164 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1473 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic17 _ _ fact142 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HalfDisc)))
private theorem fact1474 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic96 _ _ _ fact150 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1475 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic18 _ _ fact158 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1476 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic18 _ _ fact162 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1477 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic18 _ _ fact165 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1478 : ¬(CompactSpace (sp66)) :=
  propLogic18 _ _ fact168 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1479 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic18 _ _ fact161 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1480 : ¬(PrespectralSpace (sp66)) :=
  propLogic18 _ _ fact157 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1481 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic21 _ _ fact534 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1482 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic18 _ _ fact173 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1483 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h3170 : Nonempty TopologyByExample.HalfDisc := condition229
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1484 : ¬(Finite (sp66)) :=
  propLogic18 _ _ fact176 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1485 : ¬(Countable (sp66)) :=
  propLogic18 _ _ fact180 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1486 : FirstCountableTopology (sp66) :=
  propLogic21 _ _ fact182 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1487 : ¬(SecondCountableTopology (sp66)) :=
  propLogic18 _ _ fact187 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1488 : BaireSpace (sp66) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1489 : T0Space (sp66) :=
  propLogic21 _ _ fact190 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1490 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic29 _ _ fact640 («conditional_rule.closed-extension-t-d» (X := (sp62)))
private theorem fact1491 : ¬(T1Space (sp33)) :=
  have _h3187 : Nonempty (sp62) := condition741
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp62)))
private theorem fact1492 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h3190 : Nonempty (sp62) := condition741
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp62)))
private theorem fact1493 : ¬(T2Space (sp33)) :=
  have _h3193 : Nonempty (sp62) := condition741
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp62)))
private theorem fact1494 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic29 _ _ fact644 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact1495 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic29 _ _ fact645 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact1496 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic29 _ _ fact646 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact1497 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic28 _ _ fact647 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact1498 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic33 _ _ _ fact648 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact1499 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic29 _ _ fact649 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact1500 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic29 _ _ fact650 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact1501 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic6 _ _ fact651 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact1502 : ¬(CompactSpace (sp33)) :=
  propLogic29 _ _ fact652 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact1503 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic29 _ _ fact653 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact1504 : ¬(PrespectralSpace (sp33)) :=
  propLogic29 _ _ fact654 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact1505 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic6 _ _ fact655 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact1506 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic29 _ _ fact656 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact1507 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h3222 : Nonempty (sp62) := condition741
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact1508 : ¬(Finite (sp33)) :=
  propLogic29 _ _ fact658 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact1509 : ¬(Countable (sp33)) :=
  propLogic29 _ _ fact659 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact1510 : FirstCountableTopology (sp33) :=
  propLogic6 _ _ fact660 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact1511 : ¬(SecondCountableTopology (sp33)) :=
  propLogic29 _ _ fact661 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact1512 : BaireSpace (sp33) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact1513 : T0Space (sp33) :=
  propLogic6 _ _ fact663 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact1514 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic18 _ _ fact664 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1515 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic18 _ _ fact669 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1516 : ¬(T1Space (sp15)) :=
  propLogic1 _ _ fact1515 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp15)))
private theorem fact1517 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic18 _ _ fact670 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1518 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic3 _ _ fact1517 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp15)))
private theorem fact1519 : TopologyByExample.PathPreconnectedSpace (sp15) :=
  propLogic19 _ («conditional_rule.closed-extension-path-connected» (X := (sp41)))
private theorem fact1520 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp41)) :=
  have _h3251 : Nonempty (sp64) := condition665
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp64)))
private theorem fact1521 : ¬(TopologyByExample.ArcConnectedSpace (sp15)) :=
  propLogic17 _ _ fact1520 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp41)))
private theorem fact1522 : ¬(T2Space (sp15)) :=
  propLogic25 _ _ _ fact1519 fact1521 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp15)))
private theorem fact1523 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic18 _ _ fact671 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1524 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic17 _ _ fact672 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1525 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic96 _ _ _ fact673 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1526 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic18 _ _ fact674 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1527 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic18 _ _ fact675 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1528 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic18 _ _ fact676 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1529 : CompactSpace (sp15) :=
  propLogic21 _ _ fact677 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1530 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic18 _ _ fact678 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1531 : ¬(PrespectralSpace (sp15)) :=
  propLogic18 _ _ fact679 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1532 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic21 _ _ fact680 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1533 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic18 _ _ fact681 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1534 : PreconnectedSpace (sp15) :=
  propLogic5 _ _ fact1519 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp15)))
private theorem fact1535 : ¬(SecondCountableTopology (sp15)) :=
  propLogic18 _ _ fact686 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1536 : ¬(IndiscreteTopology (sp15)) :=
  propLogic3 _ _ fact1535 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp15)))
private theorem fact1537 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic40 _ _ _ fact1534 fact1536 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp15)))
private theorem fact1538 : ¬(Finite (sp15)) :=
  propLogic18 _ _ fact683 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1539 : ¬(Countable (sp15)) :=
  propLogic18 _ _ fact684 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1540 : FirstCountableTopology (sp15) :=
  propLogic21 _ _ fact685 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1541 : BaireSpace (sp15) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1542 : T0Space (sp15) :=
  propLogic21 _ _ fact688 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1543 : TopologyByExample.TDSpace (sp27) :=
  propLogic6 _ _ fact1370 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1544 : Nonempty (sp53) := by
  have h3299 : Nonempty TopologyByExample.HalfDisc := condition229
  let : Nonempty TopologyByExample.HalfDisc := h3299
  have h3298 : Nonempty (sp53) := inferInstance
  exact h3298
private theorem fact1545 : ¬(T1Space (sp27)) :=
  have _h3300 : Nonempty (sp53) := condition1544
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact1546 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h3303 : Nonempty (sp53) := condition1544
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact1547 : ¬(T2Space (sp27)) :=
  have _h3306 : Nonempty (sp53) := condition1544
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact1548 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic29 _ _ fact1374 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact1549 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic29 _ _ fact1375 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact1550 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic29 _ _ fact1376 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact1551 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic29 _ _ fact1377 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact1552 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic29 _ _ fact1378 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact1553 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic29 _ _ fact1379 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact1554 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic29 _ _ fact1380 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact1555 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic29 _ _ fact1381 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact1556 : CompactSpace (sp27) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact1557 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic29 _ _ fact1383 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact1558 : ¬(PrespectralSpace (sp27)) :=
  propLogic29 _ _ fact1384 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact1559 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic6 _ _ fact1385 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact1560 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic29 _ _ fact1386 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact1561 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h3335 : Nonempty (sp53) := condition1544
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1562 : ¬(Finite (sp27)) :=
  propLogic29 _ _ fact1388 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact1563 : ¬(Countable (sp27)) :=
  propLogic29 _ _ fact1389 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact1564 : FirstCountableTopology (sp27) :=
  propLogic6 _ _ fact1390 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact1565 : ¬(SecondCountableTopology (sp27)) :=
  propLogic29 _ _ fact1391 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact1566 : BaireSpace (sp27) :=
  propLogic6 _ _ fact1392 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact1567 : T0Space (sp27) :=
  propLogic6 _ _ fact1393 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact1568 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic18 _ _ fact689 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1569 : ¬(T1Space (sp7)) :=
  propLogic1 _ _ fact1568 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp7)))
private theorem fact1570 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic18 _ _ fact695 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1571 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic3 _ _ fact1570 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp7)))
private theorem fact1572 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic19 _ («conditional_rule.closed-extension-path-connected» (X := (sp25)))
private theorem fact1573 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp25)) :=
  have _h3362 : Nonempty (sp47) := condition690
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp47)))
private theorem fact1574 : ¬(TopologyByExample.ArcConnectedSpace (sp7)) :=
  propLogic17 _ _ fact1573 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp25)))
private theorem fact1575 : ¬(T2Space (sp7)) :=
  propLogic25 _ _ _ fact1572 fact1574 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp7)))
private theorem fact1576 : TopologyByExample.DSpace (sp7) :=
  propLogic21 _ _ fact694 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1577 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic18 _ _ fact696 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1578 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic17 _ _ fact697 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1579 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic96 _ _ _ fact698 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1580 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic18 _ _ fact699 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1581 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic18 _ _ fact700 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1582 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic18 _ _ fact701 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1583 : CompactSpace (sp7) :=
  propLogic21 _ _ fact702 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1584 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic18 _ _ fact703 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1585 : ¬(PrespectralSpace (sp7)) :=
  propLogic18 _ _ fact704 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1586 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic21 _ _ fact705 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1587 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic18 _ _ fact706 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1588 : PreconnectedSpace (sp7) :=
  propLogic5 _ _ fact1572 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact1589 : ¬(SecondCountableTopology (sp7)) :=
  propLogic18 _ _ fact711 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1590 : ¬(IndiscreteTopology (sp7)) :=
  propLogic3 _ _ fact1589 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp7)))
private theorem fact1591 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic40 _ _ _ fact1588 fact1590 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp7)))
private theorem fact1592 : ¬(Finite (sp7)) :=
  propLogic18 _ _ fact708 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1593 : ¬(Countable (sp7)) :=
  propLogic18 _ _ fact709 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1594 : FirstCountableTopology (sp7) :=
  propLogic21 _ _ fact710 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1595 : BaireSpace (sp7) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1596 : T0Space (sp7) :=
  propLogic21 _ _ fact713 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1597 : TopologyByExample.TDSpace (sp26) :=
  propLogic21 _ _ fact714 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1598 : TopologyByExample.PathPreconnectedSpace (sp26) :=
  propLogic19 _ («conditional_rule.closed-extension-path-connected» (X := (sp52)))
private theorem fact1599 : PreconnectedSpace (sp26) :=
  propLogic5 _ _ fact1598 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp26)))
private theorem fact1600 : TopologyByExample.HasIsolatedPoint (sp26) :=
  propLogic19 _ («conditional_rule.closed-extension-isolated-point» (X := (sp52)))
private theorem fact1601 : PreconnectedSpace (sp52) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (sp69)))
private theorem fact1602 : ¬(TotallyDisconnectedSpace (sp69)) :=
  propLogic27 _ _ _ Shared01.fact155 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1603 : ¬(TopologyByExample.HasDispersionPoint (sp52)) :=
  propLogic114 _ _ fact1602 («conditional_rule.open-extension-dispersion-point» (X := (sp69)))
private theorem fact1604 : ¬(CompletelyNormalSpace (sp69)) :=
  propLogic27 _ _ _ Shared01.fact140 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1605 : ¬(CompletelyNormalSpace (sp52)) :=
  propLogic29 _ _ fact1604 («conditional_rule.open-extension-completely-normal» (X := (sp69)))
private theorem fact1606 : ¬(TopologyByExample.BiconnectedSpace (sp52)) :=
  propLogic116 _ _ _ _ fact716 fact1603 fact1605 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp52)) (h1 := h1) (h3 := h3))
private theorem fact1607 : ¬(TopologyByExample.BiconnectedSpace (sp26)) :=
  propLogic117 _ _ _ fact1601 fact1606 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp52)))
private theorem fact1608 : ¬(Subsingleton (sp26)) :=
  propLogic1 _ _ fact1607 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp26)))
private theorem fact1609 : ¬(T1Space (sp26)) :=
  propLogic77 _ _ _ _ fact1599 fact1600 fact1608 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp26)))
private theorem fact1610 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic18 _ _ fact720 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1611 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic3 _ _ fact1610 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp26)))
private theorem fact1612 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp52)) :=
  have _h3441 : Nonempty (sp69) := condition715
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp69)))
private theorem fact1613 : ¬(TopologyByExample.ArcConnectedSpace (sp26)) :=
  propLogic17 _ _ fact1612 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp52)))
private theorem fact1614 : ¬(T2Space (sp26)) :=
  propLogic25 _ _ _ fact1598 fact1613 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp26)))
private theorem fact1615 : TopologyByExample.DSpace (sp26) :=
  propLogic21 _ _ fact719 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1616 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic18 _ _ fact721 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1617 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic17 _ _ fact722 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1618 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic96 _ _ _ fact723 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1619 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic18 _ _ fact724 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1620 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic18 _ _ fact725 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1621 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic18 _ _ fact726 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1622 : CompactSpace (sp26) :=
  propLogic21 _ _ fact727 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1623 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic18 _ _ fact728 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1624 : ¬(PrespectralSpace (sp26)) :=
  propLogic18 _ _ fact729 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1625 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic21 _ _ fact730 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1626 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic18 _ _ fact731 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1627 : ¬(SecondCountableTopology (sp26)) :=
  propLogic18 _ _ fact736 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1628 : ¬(IndiscreteTopology (sp26)) :=
  propLogic3 _ _ fact1627 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp26)))
private theorem fact1629 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic40 _ _ _ fact1599 fact1628 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp26)))
private theorem fact1630 : ¬(Finite (sp26)) :=
  propLogic18 _ _ fact733 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1631 : ¬(Countable (sp26)) :=
  propLogic18 _ _ fact734 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1632 : FirstCountableTopology (sp26) :=
  propLogic21 _ _ fact735 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1633 : BaireSpace (sp26) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1634 : T0Space (sp26) :=
  propLogic21 _ _ fact738 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1635 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic29 _ _ fact1442 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1636 : Nonempty (sp63) := by
  have h3489 : Nonempty TopologyByExample.HalfDisc := condition229
  let : Nonempty TopologyByExample.HalfDisc := h3489
  have h3488 : Nonempty (sp63) := inferInstance
  exact h3488
private theorem fact1637 : ¬(T1Space (sp39)) :=
  have _h3490 : Nonempty (sp63) := condition1636
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact1638 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h3493 : Nonempty (sp63) := condition1636
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact1639 : ¬(T2Space (sp39)) :=
  have _h3496 : Nonempty (sp63) := condition1636
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact1640 : TopologyByExample.DSpace (sp39) :=
  propLogic6 _ _ fact1446 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact1641 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic6 _ _ fact1447 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact1642 : TopologyByExample.SoberSpace (sp39) :=
  propLogic6 _ _ fact1448 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact1643 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic29 _ _ fact1449 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact1644 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic29 _ _ fact1450 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact1645 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic29 _ _ fact1451 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact1646 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic29 _ _ fact1452 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact1647 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic29 _ _ fact1453 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact1648 : CompactSpace (sp39) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact1649 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic29 _ _ fact1455 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact1650 : ¬(PrespectralSpace (sp39)) :=
  propLogic29 _ _ fact1456 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact1651 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic6 _ _ fact1457 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact1652 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic29 _ _ fact1458 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact1653 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h3525 : Nonempty (sp63) := condition1636
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1654 : ¬(Finite (sp39)) :=
  propLogic29 _ _ fact1460 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact1655 : ¬(Countable (sp39)) :=
  propLogic29 _ _ fact1461 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact1656 : FirstCountableTopology (sp39) :=
  propLogic6 _ _ fact1462 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact1657 : ¬(SecondCountableTopology (sp39)) :=
  propLogic29 _ _ fact1463 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact1658 : BaireSpace (sp39) :=
  propLogic6 _ _ fact1464 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact1659 : T0Space (sp39) :=
  propLogic6 _ _ fact1465 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact1660 : TopologyByExample.TDSpace (sp67) :=
  propLogic6 _ _ fact149 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1661 : ¬(T1Space (sp67)) :=
  have _h3542 : Nonempty TopologyByExample.HalfDisc := condition229
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1662 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h3545 : Nonempty TopologyByExample.HalfDisc := condition229
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1663 : ¬(T2Space (sp67)) :=
  have _h3548 : Nonempty TopologyByExample.HalfDisc := condition229
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1664 : TopologyByExample.DSpace (sp67) :=
  propLogic6 _ _ fact220 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1665 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic6 _ _ fact1023 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1666 : TopologyByExample.SoberSpace (sp67) :=
  propLogic6 _ _ fact164 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1667 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic29 _ _ fact142 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact1668 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic29 _ _ fact150 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1669 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic29 _ _ fact158 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1670 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic29 _ _ fact162 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1671 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic29 _ _ fact165 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1672 : CompactSpace (sp67) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1673 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic29 _ _ fact161 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1674 : ¬(PrespectralSpace (sp67)) :=
  propLogic29 _ _ fact157 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1675 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic6 _ _ fact534 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1676 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic29 _ _ fact173 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1677 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h3577 : Nonempty TopologyByExample.HalfDisc := condition229
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1678 : ¬(Finite (sp67)) :=
  propLogic29 _ _ fact176 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1679 : ¬(Countable (sp67)) :=
  propLogic29 _ _ fact180 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1680 : FirstCountableTopology (sp67) :=
  propLogic6 _ _ fact182 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1681 : ¬(SecondCountableTopology (sp67)) :=
  propLogic29 _ _ fact187 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1682 : BaireSpace (sp67) :=
  propLogic6 _ _ fact967 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1683 : T0Space (sp67) :=
  propLogic6 _ _ fact190 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1684 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic18 _ _ fact739 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1685 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic18 _ _ fact745 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1686 : ¬(T1Space (sp13)) :=
  propLogic1 _ _ fact1685 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp13)))
private theorem fact1687 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic18 _ _ fact746 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1688 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic3 _ _ fact1687 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp13)))
private theorem fact1689 : TopologyByExample.PathPreconnectedSpace (sp13) :=
  propLogic19 _ («conditional_rule.closed-extension-path-connected» (X := (sp35)))
private theorem fact1690 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp35)) :=
  have _h3606 : Nonempty (sp62) := condition741
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp62)))
private theorem fact1691 : ¬(TopologyByExample.ArcConnectedSpace (sp13)) :=
  propLogic17 _ _ fact1690 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp35)))
private theorem fact1692 : ¬(T2Space (sp13)) :=
  propLogic25 _ _ _ fact1689 fact1691 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp13)))
private theorem fact1693 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic18 _ _ fact747 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1694 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic17 _ _ fact748 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1695 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic96 _ _ _ fact749 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1696 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic18 _ _ fact750 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1697 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic18 _ _ fact751 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1698 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic21 _ _ fact752 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1699 : CompactSpace (sp13) :=
  propLogic21 _ _ fact753 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1700 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic18 _ _ fact754 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1701 : ¬(PrespectralSpace (sp13)) :=
  propLogic18 _ _ fact755 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1702 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic21 _ _ fact756 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1703 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic18 _ _ fact757 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1704 : PreconnectedSpace (sp13) :=
  propLogic5 _ _ fact1689 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp13)))
private theorem fact1705 : ¬(SecondCountableTopology (sp13)) :=
  propLogic18 _ _ fact762 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1706 : ¬(IndiscreteTopology (sp13)) :=
  propLogic3 _ _ fact1705 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp13)))
private theorem fact1707 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic40 _ _ _ fact1704 fact1706 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp13)))
private theorem fact1708 : ¬(Finite (sp13)) :=
  propLogic18 _ _ fact759 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1709 : ¬(Countable (sp13)) :=
  propLogic18 _ _ fact760 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1710 : FirstCountableTopology (sp13) :=
  propLogic21 _ _ fact761 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1711 : BaireSpace (sp13) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1712 : T0Space (sp13) :=
  propLogic21 _ _ fact764 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1713 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic29 _ _ fact765 («conditional_rule.closed-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1714 : Nonempty (sp45) := by
  have h3654 : Nonempty TopologyByExample.Helly.Space := condition437
  let : Nonempty TopologyByExample.Helly.Space := h3654
  have h3653 : Nonempty (sp45) := inferInstance
  exact h3653
private theorem fact1715 : ¬(T1Space (sp20)) :=
  have _h3655 : Nonempty (sp45) := condition1714
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1716 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3658 : Nonempty (sp45) := condition1714
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1717 : ¬(T2Space (sp20)) :=
  have _h3661 : Nonempty (sp45) := condition1714
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1718 : TopologyByExample.DSpace (sp20) :=
  propLogic6 _ _ fact769 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1719 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic29 _ _ fact770 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1720 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic29 _ _ fact771 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1721 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic28 _ _ fact772 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1722 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic33 _ _ _ fact773 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1723 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic29 _ _ fact774 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1724 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic29 _ _ fact775 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1725 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic6 _ _ fact776 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1726 : CompactSpace (sp20) :=
  propLogic6 _ _ fact777 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1727 : LocallyCompactSpace (sp20) :=
  propLogic6 _ _ fact778 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1728 : ¬(PrespectralSpace (sp20)) :=
  propLogic29 _ _ fact779 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1729 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic6 _ _ fact781 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1730 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic29 _ _ fact782 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1731 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3690 : Nonempty (sp45) := condition1714
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1732 : ¬(Finite (sp20)) :=
  propLogic29 _ _ fact784 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1733 : ¬(Countable (sp20)) :=
  propLogic29 _ _ fact785 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1734 : FirstCountableTopology (sp20) :=
  propLogic6 _ _ fact786 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1735 : ¬(SecondCountableTopology (sp20)) :=
  propLogic29 _ _ fact787 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1736 : BaireSpace (sp20) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1737 : T0Space (sp20) :=
  propLogic6 _ _ fact789 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1738 : TopologyByExample.TDSpace (sp48) :=
  propLogic6 _ _ fact790 («conditional_rule.closed-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1739 : Nonempty (sp68) := by
  have h3708 : Nonempty TopologyByExample.Helly.Space := condition437
  let : Nonempty TopologyByExample.Helly.Space := h3708
  have h3707 : Nonempty (sp68) := inferInstance
  exact h3707
private theorem fact1740 : ¬(T1Space (sp48)) :=
  have _h3709 : Nonempty (sp68) := condition1739
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1741 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h3712 : Nonempty (sp68) := condition1739
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1742 : ¬(T2Space (sp48)) :=
  have _h3715 : Nonempty (sp68) := condition1739
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1743 : TopologyByExample.DSpace (sp48) :=
  propLogic6 _ _ fact794 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1744 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic29 _ _ fact795 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1745 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic29 _ _ fact796 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1746 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic28 _ _ fact797 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1747 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic33 _ _ _ fact798 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1748 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic29 _ _ fact799 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1749 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic29 _ _ fact800 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1750 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic6 _ _ fact801 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1751 : CompactSpace (sp48) :=
  propLogic6 _ _ fact802 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1752 : LocallyCompactSpace (sp48) :=
  propLogic6 _ _ fact803 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1753 : ¬(PrespectralSpace (sp48)) :=
  propLogic29 _ _ fact804 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1754 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic6 _ _ fact805 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1755 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic29 _ _ fact806 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1756 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h3744 : Nonempty (sp68) := condition1739
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1757 : ¬(Finite (sp48)) :=
  propLogic29 _ _ fact808 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1758 : ¬(Countable (sp48)) :=
  propLogic29 _ _ fact809 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1759 : FirstCountableTopology (sp48) :=
  propLogic6 _ _ fact810 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1760 : ¬(SecondCountableTopology (sp48)) :=
  propLogic29 _ _ fact811 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1761 : BaireSpace (sp48) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1762 : T0Space (sp48) :=
  propLogic6 _ _ fact813 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1763 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic35 _ _ _ Shared03.fact191 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1764 : ¬(T1Space (sp60)) :=
  propLogic35 _ _ _ Shared03.fact211 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1765 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic35 _ _ _ Shared03.fact209 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1766 : ¬(T2Space (sp60)) :=
  propLogic35 _ _ _ Shared03.fact212 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1767 : TopologyByExample.DSpace (sp60) :=
  propLogic52 _ _ _ fact409 Shared03.fact196 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1768 : TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact429 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Helly.Space)))
private theorem fact1769 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic52 _ _ _ fact1768 Shared03.fact198 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1770 : TopologyByExample.SoberSpace (sp60) :=
  propLogic52 _ _ _ fact484 Shared03.fact197 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1771 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic26 _ _ _ fact471 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1772 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic26 _ _ _ fact473 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1773 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic26 _ _ _ fact476 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1774 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic26 _ _ _ fact475 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1775 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic52 _ _ _ fact422 Shared03.fact204 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1776 : CompactSpace (sp60) :=
  propLogic52 _ _ _ fact418 Shared03.fact202 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1777 : LocallyCompactSpace (sp60) :=
  propLogic52 _ _ _ fact421 Shared03.fact195 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1778 : ¬(PrespectralSpace (sp60)) :=
  propLogic26 _ _ _ fact436 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1779 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic52 _ _ _ fact780 Shared03.fact201 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1780 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic26 _ _ _ fact485 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1781 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic26 _ _ _ fact435 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1782 : ¬(Finite (sp60)) :=
  propLogic26 _ _ _ fact488 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1783 : ¬(Countable (sp60)) :=
  propLogic26 _ _ _ fact469 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1784 : FirstCountableTopology (sp60) :=
  propLogic52 _ _ _ fact448 Shared03.fact208 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1785 : ¬(SecondCountableTopology (sp60)) :=
  propLogic26 _ _ _ fact452 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1786 : BaireSpace (sp60) :=
  propLogic52 _ _ _ fact1330 Shared03.fact199 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1787 : T0Space (sp60) :=
  propLogic52 _ _ _ fact456 Shared03.fact190 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1788 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic18 _ _ Shared01.fact341 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1789 : ¬(T1Space (sp59)) :=
  have _h3811 : Nonempty TopologyByExample.HofmannLawsonSpace := condition815
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1790 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h3814 : Nonempty TopologyByExample.HofmannLawsonSpace := condition815
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1791 : ¬(T2Space (sp59)) :=
  have _h3817 : Nonempty TopologyByExample.HofmannLawsonSpace := condition815
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1792 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic18 _ _ Shared01.fact331 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1793 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic18 _ _ Shared01.fact336 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1794 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic18 _ _ Shared01.fact340 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1795 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic17 _ _ Shared01.fact322 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1796 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic96 _ _ _ Shared01.fact339 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1797 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic18 _ _ Shared01.fact324 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1798 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic18 _ _ Shared01.fact323 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1799 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic21 _ _ Shared01.fact329 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1800 : ¬(CompactSpace (sp59)) :=
  propLogic18 _ _ Shared01.fact327 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1801 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic18 _ _ Shared01.fact321 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1802 : ¬(PrespectralSpace (sp59)) :=
  propLogic18 _ _ Shared01.fact328 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1803 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic21 _ _ Shared01.fact326 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1804 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic18 _ _ Shared01.fact338 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1805 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h3846 : Nonempty TopologyByExample.HofmannLawsonSpace := condition815
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1806 : ¬(Finite (sp59)) :=
  propLogic18 _ _ Shared01.fact332 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1807 : ¬(Countable (sp59)) :=
  propLogic18 _ _ Shared01.fact330 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1808 : FirstCountableTopology (sp59) :=
  propLogic21 _ _ Shared01.fact334 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1809 : SecondCountableTopology (sp59) :=
  propLogic21 _ _ Shared01.fact333 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1810 : BaireSpace (sp59) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1811 : T0Space (sp59) :=
  propLogic21 _ _ Shared01.fact335 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1812 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic18 _ _ fact814 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1813 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic18 _ _ fact819 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1814 : ¬(T1Space (sp30)) :=
  propLogic1 _ _ fact1813 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp30)))
private theorem fact1815 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic18 _ _ fact820 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1816 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic3 _ _ fact1815 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp30)))
private theorem fact1817 : TopologyByExample.PathPreconnectedSpace (sp30) :=
  propLogic19 _ («conditional_rule.closed-extension-path-connected» (X := (sp61)))
private theorem fact1818 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp61)) :=
  have _h3875 : Nonempty TopologyByExample.HofmannLawsonSpace := condition815
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1819 : ¬(TopologyByExample.ArcConnectedSpace (sp30)) :=
  propLogic17 _ _ fact1818 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp61)))
private theorem fact1820 : ¬(T2Space (sp30)) :=
  propLogic25 _ _ _ fact1817 fact1819 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp30)))
private theorem fact1821 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic18 _ _ fact821 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1822 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic17 _ _ fact822 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1823 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic96 _ _ _ fact823 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1824 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic18 _ _ fact824 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1825 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic18 _ _ fact825 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1826 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic21 _ _ fact826 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1827 : CompactSpace (sp30) :=
  propLogic21 _ _ fact827 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1828 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic18 _ _ fact828 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1829 : ¬(PrespectralSpace (sp30)) :=
  propLogic18 _ _ fact829 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1830 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic21 _ _ fact830 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1831 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic18 _ _ fact831 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1832 : PreconnectedSpace (sp30) :=
  propLogic5 _ _ fact1817 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp30)))
private theorem fact1833 : ¬(IndiscreteTopology (sp30)) :=
  propLogic3 _ _ fact1831 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp30)))
private theorem fact1834 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic40 _ _ _ fact1832 fact1833 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp30)))
private theorem fact1835 : ¬(Finite (sp30)) :=
  propLogic18 _ _ fact833 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1836 : ¬(Countable (sp30)) :=
  propLogic18 _ _ fact834 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1837 : FirstCountableTopology (sp30) :=
  propLogic21 _ _ fact835 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1838 : SecondCountableTopology (sp30) :=
  propLogic21 _ _ fact836 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1839 : BaireSpace (sp30) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1840 : T0Space (sp30) :=
  propLogic21 _ _ fact838 («conditional_rule.closed-extension-t0» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1841 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h3922 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h3923 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3922
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h3923
  have h3921 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3922
    let h_nonempty := h3923
    exact (inferInstance))
  exact h3921
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1842 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h3925 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h3925
private theorem fact1843 : ¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3924 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1841
  have _h3926 : Nonempty TopologyByExample.TwoLimitSequence := condition1842
  propLogic26 _ _ _ Shared03.fact90 («conditional_rule.product-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1844 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := by
  have h3929 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1841
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3929
  have h3930 : Nonempty TopologyByExample.TwoLimitSequence := condition1842
  let : Nonempty TopologyByExample.TwoLimitSequence := h3930
  have h3928 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := inferInstance
  exact h3928
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1845 : Nonempty TopologyByExample.Gao.Space := by
  have h3932 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h3932
private theorem fact1846 : ¬(TopologyByExample.TDSpace (sp29)) :=
  have _h3931 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h3933 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic26 _ _ _ fact1843 («conditional_rule.product-t-d» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1847 : Countable TopologyByExample.Gao.Space := inferInstance
private theorem fact1848 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
private theorem fact1849 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1848 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1850 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic40 _ _ _ fact1847 fact1849 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1851 : ¬(T1Space (sp29)) :=
  have _h3940 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h3941 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic35 _ _ _ fact1850 («conditional_rule.product-t1» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1852 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1853 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
private theorem fact1854 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h3947 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic3 _ _ fact1853 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
private theorem fact1855 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Gao.Space) :=
  propLogic34 _ _ _ fact1852 fact1854 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem fact1856 : ¬(TopologyByExample.KCSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1855 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1857 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3951 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h3952 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic59 _ _ _ fact1856 («conditional_rule.product-kc-space-factors» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1858 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact1847 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1859 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic34 _ _ _ fact1858 fact1849 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1860 : ¬(T2Space (sp29)) :=
  have _h3959 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h3960 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic35 _ _ _ fact1859 («conditional_rule.product-t2» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1861 : ¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3964 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1841
  have _h3965 : Nonempty TopologyByExample.TwoLimitSequence := condition1842
  propLogic26 _ _ _ Shared03.fact72 («conditional_rule.product-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1862 : ¬(TopologyByExample.DSpace (sp29)) :=
  have _h3967 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h3968 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic26 _ _ _ fact1861 («conditional_rule.product-d-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1863 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  have _h3971 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h3972 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic60 _ _ _ _ _ fact1855 («conditional_rule.product-well-filtered-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1864 : ¬(TopologyByExample.SoberSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1855 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1865 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  have _h3977 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h3978 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic35 _ _ _ fact1864 («conditional_rule.product-sober» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1866 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
private theorem fact1867 : ¬(AlexandrovDiscrete TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1866 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1868 : ¬(AlexandrovDiscrete (sp29)) :=
  have _h3983 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h3984 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic35 _ _ _ fact1867 («conditional_rule.product-alexandrov» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1869 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3988 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1841
  have _h3989 : Nonempty TopologyByExample.TwoLimitSequence := condition1842
  propLogic60 _ _ _ _ _ Shared02.fact1204 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1870 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  have _h3991 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h3992 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic37 _ _ _ _ _ fact1869 («conditional_rule.product-scott-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1871 : ¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3996 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1841
  have _h3997 : Nonempty TopologyByExample.TwoLimitSequence := condition1842
  propLogic26 _ _ _ Shared03.fact56 («conditional_rule.product-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1872 : ¬(TopologyByExample.BSpace (sp29)) :=
  have _h3999 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h4000 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic26 _ _ _ fact1871 («conditional_rule.product-b-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1873 : ¬(TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4004 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1841
  have _h4005 : Nonempty TopologyByExample.TwoLimitSequence := condition1842
  propLogic35 _ _ _ Shared02.fact1189 («conditional_rule.product-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1874 : ¬(TopologyByExample.CSpace (sp29)) :=
  have _h4007 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h4008 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic26 _ _ _ fact1873 («conditional_rule.product-c-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1875 : TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared03.fact68 Shared03.fact706 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1876 : TopologyByExample.CoreCompactSpace TopologyByExample.Gao.Space :=
  propLogic5 _ _ fact1852 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1877 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic9 _ _ _ fact1875 fact1876 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1878 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1848 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1879 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1878 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1880 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic3 _ _ fact1879 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1881 : ¬(CompactSpace (sp29)) :=
  have _h4023 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h4024 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic35 _ _ _ fact1880 («conditional_rule.product-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1882 : LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared03.fact67 Shared03.fact705 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1883 : LocallyCompactSpace (sp29) :=
  propLogic9 _ _ _ fact1882 fact1852 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1884 : ¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4032 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1841
  have _h4033 : Nonempty TopologyByExample.TwoLimitSequence := condition1842
  propLogic26 _ _ _ Shared03.fact55 («conditional_rule.product-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1885 : ¬(PrespectralSpace (sp29)) :=
  have _h4035 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h4036 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic26 _ _ _ fact1884 («conditional_rule.product-compact-open-basis» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1886 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4040 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1841
  have _h4041 : Nonempty TopologyByExample.TwoLimitSequence := condition1842
  propLogic58 _ _ _ _ _ Shared03.fact699 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1887 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  have _h4043 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h4044 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic69 _ _ _ _ _ fact1886 («conditional_rule.product-coherent-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1888 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1880 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1889 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  have _h4049 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h4050 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic35 _ _ _ fact1888 («conditional_rule.product-noetherian» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1890 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1891 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact1890 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1892 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic40 _ _ _ fact1891 fact1866 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1893 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h4057 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h4058 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic35 _ _ _ fact1892 («conditional_rule.product-zero-dimensional» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1894 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_anticompactSpace
private theorem fact1895 : ¬(Finite TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1894 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1896 : ¬(Finite (sp29)) :=
  have _h4063 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h4064 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic35 _ _ _ fact1895 («conditional_rule.product-finite» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1897 : Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared03.fact70 Shared03.fact710 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1898 : Countable (sp29) :=
  propLogic9 _ _ _ fact1897 fact1847 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1899 : FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared03.fact79 Shared02.fact1201 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1900 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
private theorem fact1901 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic5 _ _ fact1900 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
private theorem fact1902 : FirstCountableTopology (sp29) :=
  propLogic9 _ _ _ fact1899 fact1901 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1903 : SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared03.fact78 Shared03.fact708 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1904 : SecondCountableTopology (sp29) :=
  propLogic9 _ _ _ fact1903 fact1900 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1905 : ¬(BaireSpace (sp29)) :=
  have _h4081 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1844
  have _h4082 : Nonempty TopologyByExample.Gao.Space := condition1845
  propLogic62 _ _ _ _ _ _ _ fact1854 («conditional_rule.product-baire-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1906 : T0Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic9 _ _ _ Shared03.fact74 Shared03.fact726 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1907 : T0Space TopologyByExample.Gao.Space := inferInstance
private theorem fact1908 : T0Space (sp29) :=
  propLogic9 _ _ _ fact1906 fact1907 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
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
theorem witness64 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared01.fact1236, fact101, fact102, fact103, Shared01.fact1225, Shared01.fact1238, Shared01.fact1235, Shared01.fact1212, Shared01.fact1233, Shared01.fact1215, Shared01.fact1217, Shared01.fact1223, fact104, Shared01.fact1229, Shared01.fact1222, Shared01.fact1220, Shared01.fact1231, fact105, Shared01.fact1227, Shared01.fact1224, Shared01.fact1228, Shared01.fact1234, Shared01.fact1216⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32816 : Nat).testBit i.val) :=
  Core.mk_realises 32816 (dec_false Shared01.fact1236) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true Shared01.fact1225) (dec_true Shared01.fact1238) (dec_false Shared01.fact1235) (dec_false Shared01.fact1212) (dec_false Shared01.fact1233) (dec_false Shared01.fact1215) (dec_false Shared01.fact1217) (dec_false Shared01.fact1223) (dec_false fact104) (dec_false Shared01.fact1229) (dec_false Shared01.fact1222) (dec_true Shared01.fact1220) (dec_false Shared01.fact1231) (dec_false fact105) (dec_false Shared01.fact1227) (dec_false Shared01.fact1224) (dec_false Shared01.fact1228) (dec_false Shared01.fact1234) (dec_false Shared01.fact1216)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared01.fact1237, realises64⟩
-- 11001100000000000001000: sum(two-limit-sequence, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524339 : Nat).testBit i.val) :=
  Core.mk_realises 524339 (dec_true fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_true fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524339 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact129, realises138⟩
-- 00000000000000000000100: sum(half-disc, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact143, fact151, fact159, fact163, fact166, fact169, fact170, fact171, fact172, fact174, fact175, fact177, fact181, fact183, fact188, fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  Core.mk_realises 1048576 (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact143) (dec_false fact151) (dec_false fact159) (dec_false fact163) (dec_false fact166) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact174) (dec_false fact175) (dec_false fact177) (dec_false fact181) (dec_true fact183) (dec_false fact188) (dec_false fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact191, realises211⟩
-- 10000000000000000000100: sum(half-disc, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  Core.mk_realises 1048577 (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_false fact213) (dec_false fact214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact215, realises212⟩
-- 00001000000000000000100: sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact216, fact217, fact218, fact219, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact232, fact234, fact236, fact238, fact240, fact242, fact243, fact244, fact246, fact248, fact250, fact251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  Core.mk_realises 1048592 (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact232) (dec_false fact234) (dec_false fact236) (dec_false fact238) (dec_false fact240) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact246) (dec_true fact248) (dec_false fact250) (dec_false fact251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact253, realises213⟩
-- 10001000000000000000100: sum(half-disc, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  Core.mk_realises 1048593 (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_true fact274) (dec_false fact275) (dec_false fact276)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact277, realises214⟩
-- 11001000000000000000100: sum(half-disc, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  Core.mk_realises 1048595 (dec_true fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_true fact298) (dec_false fact299) (dec_false fact300)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact301, realises215⟩
-- 00000000000010000000100: open-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact302, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  Core.mk_realises 1052672 (dec_false fact302) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact326, realises220⟩
-- 10000000000010000000100: open-extension(sum(half-disc, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact327, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  Core.mk_realises 1052673 (dec_true fact327) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact351, realises221⟩
-- 00001000000010000000100: open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact352, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  Core.mk_realises 1052688 (dec_false fact352) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_true fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_true fact374) (dec_false fact375) (dec_false fact376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact377, realises222⟩
-- 10001000000010000000100: open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact378, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  Core.mk_realises 1052689 (dec_true fact378) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_true fact399) (dec_false fact400) (dec_false fact401)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact402, realises223⟩
-- 00001000000111000000100: sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact403, fact404, fact405, fact406, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact424, fact426, fact428, fact439, fact441, fact443, fact444, fact445, fact447, fact450, fact454, fact455⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  Core.mk_realises 1062928 (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_true fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_true fact424) (dec_true fact426) (dec_true fact428) (dec_false fact439) (dec_false fact441) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact447) (dec_true fact450) (dec_false fact454) (dec_false fact455)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact458, realises237⟩
-- 10001000000111000000100: sum(helly-space, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact472, fact474, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact486, fact487, fact489, fact490, fact491, fact492, fact493⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  Core.mk_realises 1062929 (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_false fact465) (dec_false fact466) (dec_false fact472) (dec_false fact474) (dec_false fact477) (dec_false fact478) (dec_true fact479) (dec_true fact480) (dec_true fact481) (dec_false fact482) (dec_false fact483) (dec_false fact486) (dec_false fact487) (dec_false fact489) (dec_false fact490) (dec_true fact491) (dec_false fact492) (dec_false fact493)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact494, realises238⟩
-- 11001000000111000000100: sum(helly-space, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  Core.mk_realises 1062931 (dec_true fact495) (dec_true fact496) (dec_false fact497) (dec_false fact498) (dec_true fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_true fact506) (dec_true fact507) (dec_true fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_true fact515) (dec_false fact516) (dec_false fact517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact518, realises239⟩
-- 00000000000000010000100: sum(half-disc, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness263 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises263 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  Core.mk_realises 1081344 (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_true fact540) (dec_false fact541) (dec_false fact542)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact543, realises263⟩
-- 10000000000000010000100: sum(half-disc, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness264 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises264 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  Core.mk_realises 1081345 (dec_true fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_true fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_true fact564) (dec_false fact565) (dec_false fact566)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact567, realises264⟩
-- 00001000000000010000100: sum(half-disc, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness265 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises265 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  Core.mk_realises 1081360 (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_true fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_true fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_true fact588) (dec_false fact589) (dec_false fact590)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact591, realises265⟩
-- 10001000000000010000100: sum(half-disc, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness266 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises266 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  Core.mk_realises 1081361 (dec_true fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_true fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_true fact612) (dec_false fact613) (dec_false fact614)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact615, realises266⟩
-- 11001000000000010000100: sum(half-disc, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness267 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises267 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  Core.mk_realises 1081363 (dec_true fact616) (dec_true fact617) (dec_false fact618) (dec_false fact619) (dec_true fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_true fact636) (dec_false fact637) (dec_false fact638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, fact639, realises267⟩
-- 00000000000100010000100: sum(long-ray, hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness271 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises271 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  Core.mk_realises 1083392 (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_true fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_true fact660) (dec_false fact661) (dec_false fact662)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow271 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1083392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact663, realises271⟩
-- 00000000000010010000100: open-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness272 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact664, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises272 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  Core.mk_realises 1085440 (dec_false fact664) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_true fact677) (dec_false fact678) (dec_false fact679) (dec_true fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_true fact685) (dec_false fact686) (dec_false fact687)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact688, realises272⟩
-- 00001000000010010000100: open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness274 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact689, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises274 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  Core.mk_realises 1085456 (dec_false fact689) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_true fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_true fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_true fact710) (dec_false fact711) (dec_false fact712)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact713, realises274⟩
-- 10001000000010010000100: open-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness275 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact714, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises275 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  Core.mk_realises 1085457 (dec_true fact714) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_true fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_true fact727) (dec_false fact728) (dec_false fact729) (dec_true fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_false fact736) (dec_false fact737)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact738, realises275⟩
-- 00000000000110010000100: open-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness278 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact739, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises278 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  Core.mk_realises 1087488 (dec_false fact739) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_true fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_false fact762) (dec_false fact763)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow278 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1087488 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact764, realises278⟩
-- 00001000000111010000100: sum(helly-space, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness289 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises289 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  Core.mk_realises 1095696 (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_true fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_true fact776) (dec_true fact777) (dec_true fact778) (dec_false fact779) (dec_true fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact786) (dec_false fact787) (dec_false fact788)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact789, realises289⟩
-- 11001000000111010000100: sum(helly-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness291 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises291 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  Core.mk_realises 1095699 (dec_true fact790) (dec_true fact791) (dec_false fact792) (dec_false fact793) (dec_true fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_true fact802) (dec_true fact803) (dec_false fact804) (dec_true fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, fact813, realises291⟩
-- 00000000000100010000110: hofmann-lawson-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness379 : (¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T1Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T2Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(CompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Finite TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Countable TopologyByExample.HofmannLawsonSpace)) ∧ (FirstCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (SecondCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (¬(BaireSpace TopologyByExample.HofmannLawsonSpace)) := ⟨Shared01.fact341, Shared01.fact342, Shared01.fact337, Shared01.fact343, Shared01.fact331, Shared01.fact336, Shared01.fact340, Shared01.fact322, Shared01.fact339, Shared01.fact324, Shared01.fact323, Shared01.fact329, Shared01.fact327, Shared01.fact321, Shared01.fact328, Shared01.fact326, Shared01.fact338, Shared01.fact345, Shared01.fact332, Shared01.fact330, Shared01.fact334, Shared01.fact333, Shared01.fact325⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises379 : Core.studyRow (TopologyByExample.HofmannLawsonSpace) = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  Core.mk_realises 3180544 (dec_false Shared01.fact341) (dec_false Shared01.fact342) (dec_false Shared01.fact337) (dec_false Shared01.fact343) (dec_false Shared01.fact331) (dec_false Shared01.fact336) (dec_false Shared01.fact340) (dec_false Shared01.fact322) (dec_false Shared01.fact339) (dec_false Shared01.fact324) (dec_false Shared01.fact323) (dec_true Shared01.fact329) (dec_false Shared01.fact327) (dec_false Shared01.fact321) (dec_false Shared01.fact328) (dec_true Shared01.fact326) (dec_false Shared01.fact338) (dec_false Shared01.fact345) (dec_false Shared01.fact332) (dec_false Shared01.fact330) (dec_true Shared01.fact334) (dec_true Shared01.fact333) (dec_false Shared01.fact325)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow379 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HofmannLawsonSpace), inferInstance, Shared01.fact335, realises379⟩
-- 00000000000110010000110: open-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness386 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact814, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises386 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  Core.mk_realises 3184640 (dec_false fact814) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_true fact826) (dec_true fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835) (dec_true fact836) (dec_false fact837)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow386 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact838, realises386⟩
-- 10001110000101000000001: product(gillman-jerison-lambda, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness532 : (TopologyByExample.TDSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact842, fact845, fact846, fact847, fact849, fact852, fact851, fact855, fact857, fact860, fact861, fact864, fact868, fact869, fact876, fact877, fact879, fact880, fact883, fact886, fact887, fact888, fact892⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises532 : Core.studyRow ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  Core.mk_realises 4204657 (dec_true fact842) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_true fact849) (dec_true fact852) (dec_true fact851) (dec_false fact855) (dec_false fact857) (dec_false fact860) (dec_false fact861) (dec_true fact864) (dec_false fact868) (dec_true fact869) (dec_false fact876) (dec_false fact877) (dec_false fact879) (dec_false fact880) (dec_false fact883) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact892)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow532 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact894, realises532⟩
-- 10001110000101010000001: closed-extension(gillman-jerison-lambda)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness615 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) := ⟨fact895, fact896, fact897, fact898, fact899, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises615 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)) = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  Core.mk_realises 4237425 (dec_true fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_true fact899) (dec_true fact901) (dec_true fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_true fact907) (dec_false fact908) (dec_true fact909) (dec_false fact910) (dec_true fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_true fact919)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow615 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)), inferInstance, fact920, realises615⟩
-- 11111110000101010000001: gillman-jerison-lambda
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness616 : (TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda) ∧ (T1Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda) ∧ (T2Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(CompactSpace TopologyByExample.GillmanJerisonLambda)) ∧ (LocallyCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Finite TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Countable TopologyByExample.GillmanJerisonLambda)) ∧ (¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (BaireSpace TopologyByExample.GillmanJerisonLambda) := ⟨fact841, fact840, fact870, fact839, fact848, fact900, fact850, fact854, fact856, fact859, fact858, fact863, fact867, fact862, fact875, fact911, fact878, fact874, fact882, fact885, fact853, fact881, fact891⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises616 : Core.studyRow (TopologyByExample.GillmanJerisonLambda) = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  Core.mk_realises 4237439 (dec_true fact841) (dec_true fact840) (dec_true fact870) (dec_true fact839) (dec_true fact848) (dec_true fact900) (dec_true fact850) (dec_false fact854) (dec_false fact856) (dec_false fact859) (dec_false fact858) (dec_true fact863) (dec_false fact867) (dec_true fact862) (dec_false fact875) (dec_true fact911) (dec_false fact878) (dec_false fact874) (dec_false fact882) (dec_false fact885) (dec_false fact853) (dec_false fact881) (dec_true fact891)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow616 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.GillmanJerisonLambda), inferInstance, fact893, realises616⟩
-- 00000000000000000000101: closed-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness741 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises741 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  Core.mk_realises 5242880 (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941) (dec_false fact942) (dec_true fact943)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow741 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact944, realises741⟩
-- 10000000000000000000101: sum(half-disc, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness742 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact968⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises742 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  Core.mk_realises 5242881 (dec_true fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_true fact965) (dec_false fact966) (dec_true fact968)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow742 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact969, realises742⟩
-- 00001000000000000000101: closed-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness743 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises743 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  Core.mk_realises 5242896 (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_true fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_true fact990) (dec_false fact991) (dec_true fact992)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow743 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact993, realises743⟩
-- 10001000000000000000101: closed-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness744 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises744 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  Core.mk_realises 5242897 (dec_true fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_true fact1014) (dec_false fact1015) (dec_true fact1016)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow744 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1017, realises744⟩
-- 00001110000000000000101: sum(half-disc, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness745 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1018, fact1019, fact1020, fact1021, fact1022, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises745 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  Core.mk_realises 5242992 (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022) (dec_true fact1024) (dec_true fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039) (dec_false fact1040) (dec_true fact1041)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow745 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1042, realises745⟩
-- 10001110000000000000101: product(half-disc, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness746 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1043, fact1044, fact1045, fact1046, fact1047, fact1049, fact1048, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises746 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  Core.mk_realises 5242993 (dec_true fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_true fact1047) (dec_true fact1049) (dec_true fact1048) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063) (dec_false fact1064) (dec_true fact1065)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow746 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1066, realises746⟩
-- 11001110000000000000101: product(half-disc, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness747 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1067, fact1068, fact1069, fact1070, fact221, fact1072, fact1071, fact1073, fact1074, fact1075, fact1076, fact231, fact233, fact235, fact237, fact239, fact241, fact1077, fact1078, fact245, fact247, fact249, fact1079⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises747 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  Core.mk_realises 5242995 (dec_true fact1067) (dec_true fact1068) (dec_false fact1069) (dec_false fact1070) (dec_true fact221) (dec_true fact1072) (dec_true fact1071) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact231) (dec_false fact233) (dec_false fact235) (dec_false fact237) (dec_false fact239) (dec_false fact241) (dec_false fact1077) (dec_false fact1078) (dec_false fact245) (dec_true fact247) (dec_false fact249) (dec_true fact1079)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow747 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact252, realises747⟩
-- 00000000000010000000101: closed-extension(open-extension(sum(half-disc, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness749 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1080, fact1082, fact1084, fact1088, fact1081, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1083, fact1099, fact1103, fact1104, fact1105, fact1106, fact1101, fact1107⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises749 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  Core.mk_realises 5246976 (dec_false fact1080) (dec_false fact1082) (dec_false fact1084) (dec_false fact1088) (dec_false fact1081) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_true fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1083) (dec_false fact1099) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_false fact1101) (dec_true fact1107)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow749 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1108, realises749⟩
-- 10000000000010000000101: open-extension(sum(half-disc, product(closed-ray-omega-one, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness750 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1109, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises750 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  Core.mk_realises 5246977 (dec_true fact1109) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_true fact1132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow750 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1133, realises750⟩
-- 00001000000010000000101: closed-extension(open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness751 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1134, fact1135, fact1137, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1136, fact1153, fact1157, fact1158, fact1159, fact1160, fact1155, fact1161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises751 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  Core.mk_realises 5246992 (dec_false fact1134) (dec_false fact1135) (dec_false fact1137) (dec_false fact1141) (dec_true fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1136) (dec_false fact1153) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_true fact1160) (dec_false fact1155) (dec_true fact1161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow751 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1162, realises751⟩
-- 10001000000010000000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness752 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1163, fact1181, fact1183, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1182, fact1198, fact1201, fact1202, fact1203, fact1204, fact1199, fact1205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises752 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  Core.mk_realises 5246993 (dec_true fact1163) (dec_false fact1181) (dec_false fact1183) (dec_false fact1186) (dec_true fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_true fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1182) (dec_false fact1198) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_true fact1204) (dec_false fact1199) (dec_true fact1205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow752 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1206, realises752⟩
-- 00001110000010000000101: open-extension(sum(half-disc, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness753 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1207, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises753 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  Core.mk_realises 5247088 (dec_false fact1207) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_true fact1212) (dec_true fact1213) (dec_true fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228) (dec_false fact1229) (dec_true fact1230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow753 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1231, realises753⟩
-- 10001110000010000000101: open-extension(product(half-disc, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness754 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises754 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  Core.mk_realises 5247089 (dec_true fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236) (dec_true fact1237) (dec_true fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_true fact1252) (dec_false fact1253) (dec_true fact1254)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow754 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1255, realises754⟩
-- 00001000000111000000101: closed-extension(sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness770 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1256, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises770 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  Core.mk_realises 5257232 (dec_false fact1256) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_true fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_true fact1270) (dec_true fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_true fact1278) (dec_false fact1279) (dec_true fact1280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow770 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1281, realises770⟩
-- 10001000000111000000101: closed-extension(sum(helly-space, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness771 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1282, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises771 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  Core.mk_realises 5257233 (dec_true fact1282) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_true fact1294) (dec_true fact1295) (dec_true fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_true fact1303) (dec_false fact1304) (dec_true fact1305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow771 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1306, realises771⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1307, fact1308, fact1309, fact1310, fact1311, fact1313, fact1312, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_true fact1311) (dec_true fact1313) (dec_true fact1312) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_true fact1318) (dec_true fact1319) (dec_true fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_true fact1327) (dec_false fact1328) (dec_true fact1331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1332, realises773⟩
-- 11001110000111000000101: product(helly-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness774 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1333, fact1334, fact1335, fact1336, fact410, fact1338, fact1337, fact1339, fact1340, fact1341, fact1342, fact423, fact425, fact427, fact438, fact440, fact442, fact1343, fact1344, fact446, fact449, fact453, fact1345⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises774 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  Core.mk_realises 5257331 (dec_true fact1333) (dec_true fact1334) (dec_false fact1335) (dec_false fact1336) (dec_true fact410) (dec_true fact1338) (dec_true fact1337) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact423) (dec_true fact425) (dec_true fact427) (dec_false fact438) (dec_false fact440) (dec_false fact442) (dec_false fact1343) (dec_false fact1344) (dec_false fact446) (dec_true fact449) (dec_false fact453) (dec_true fact1345)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow774 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact457, realises774⟩
-- 00000000000000010000101: closed-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness810 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises810 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  Core.mk_realises 5275648 (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_true fact1366) (dec_false fact1367) (dec_true fact1368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow810 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1369, realises810⟩
-- 10000000000000010000101: sum(half-disc, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness811 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises811 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  Core.mk_realises 5275649 (dec_true fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_true fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_true fact1390) (dec_false fact1391) (dec_true fact1392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow811 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1393, realises811⟩
-- 00001000000000010000101: closed-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness812 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises812 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  Core.mk_realises 5275664 (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_true fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_true fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_false fact1415) (dec_true fact1416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow812 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1417, realises812⟩
-- 10001000000000010000101: closed-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness813 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises813 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  Core.mk_realises 5275665 (dec_true fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_true fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_true fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_false fact1439) (dec_true fact1440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow813 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1441, realises813⟩
-- 00001110000000010000101: sum(half-disc, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness814 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises814 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  Core.mk_realises 5275760 (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true fact1446) (dec_true fact1447) (dec_true fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_true fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_true fact1462) (dec_false fact1463) (dec_true fact1464)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow814 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1465, realises814⟩
-- 10001110000000010000101: closed-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness815 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) := ⟨fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises815 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  Core.mk_realises 5275761 (dec_true fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_true fact1470) (dec_true fact1471) (dec_true fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_false fact1487) (dec_true fact1488)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow815 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)), inferInstance, fact1489, realises815⟩
-- 11111110000000010000101: half-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness816 : (TopologyByExample.TDSpace TopologyByExample.HalfDisc) ∧ (T1Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSpace TopologyByExample.HalfDisc) ∧ (T2Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.DSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.SoberSpace TopologyByExample.HalfDisc) ∧ (¬(AlexandrovDiscrete TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(CompactSpace TopologyByExample.HalfDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(PrespectralSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HalfDisc) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HalfDisc)) ∧ (¬(Finite TopologyByExample.HalfDisc)) ∧ (¬(Countable TopologyByExample.HalfDisc)) ∧ (FirstCountableTopology TopologyByExample.HalfDisc) ∧ (¬(SecondCountableTopology TopologyByExample.HalfDisc)) ∧ (BaireSpace TopologyByExample.HalfDisc) := ⟨fact149, fact148, fact152, fact147, fact220, fact1023, fact164, fact142, fact150, fact158, fact162, fact165, fact168, fact161, fact157, fact534, fact173, fact156, fact176, fact180, fact182, fact187, fact967⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises816 : Core.studyRow (TopologyByExample.HalfDisc) = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  Core.mk_realises 5275775 (dec_true fact149) (dec_true fact148) (dec_true fact152) (dec_true fact147) (dec_true fact220) (dec_true fact1023) (dec_true fact164) (dec_false fact142) (dec_false fact150) (dec_false fact158) (dec_false fact162) (dec_false fact165) (dec_false fact168) (dec_false fact161) (dec_false fact157) (dec_true fact534) (dec_false fact173) (dec_false fact156) (dec_false fact176) (dec_false fact180) (dec_true fact182) (dec_false fact187) (dec_true fact967)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow816 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HalfDisc), inferInstance, fact190, realises816⟩
-- 00000000000100010000101: closed-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness817 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises817 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  Core.mk_realises 5277696 (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_true fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_true fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true fact1510) (dec_false fact1511) (dec_true fact1512)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow817 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1513, realises817⟩
-- 00000000000010010000101: closed-extension(open-extension(sum(half-disc, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness818 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1514, fact1516, fact1518, fact1522, fact1515, fact1517, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1537, fact1538, fact1539, fact1540, fact1535, fact1541⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises818 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  Core.mk_realises 5279744 (dec_false fact1514) (dec_false fact1516) (dec_false fact1518) (dec_false fact1522) (dec_false fact1515) (dec_false fact1517) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_true fact1529) (dec_false fact1530) (dec_false fact1531) (dec_true fact1532) (dec_false fact1533) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_false fact1535) (dec_true fact1541)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow818 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1542, realises818⟩
-- 10000000000010010000101: open-extension(sum(half-disc, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness819 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1543, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises819 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  Core.mk_realises 5279745 (dec_true fact1543) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_true fact1556) (dec_false fact1557) (dec_false fact1558) (dec_true fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_false fact1565) (dec_true fact1566)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow819 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1567, realises819⟩
-- 00001000000010010000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness820 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1568, fact1569, fact1571, fact1575, fact1576, fact1570, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1591, fact1592, fact1593, fact1594, fact1589, fact1595⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises820 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  Core.mk_realises 5279760 (dec_false fact1568) (dec_false fact1569) (dec_false fact1571) (dec_false fact1575) (dec_true fact1576) (dec_false fact1570) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_false fact1584) (dec_false fact1585) (dec_true fact1586) (dec_false fact1587) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_false fact1589) (dec_true fact1595)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow820 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1596, realises820⟩
-- 10001000000010010000101: closed-extension(open-extension(sum(half-disc, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness821 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1597, fact1609, fact1611, fact1614, fact1615, fact1610, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1629, fact1630, fact1631, fact1632, fact1627, fact1633⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises821 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  Core.mk_realises 5279761 (dec_true fact1597) (dec_false fact1609) (dec_false fact1611) (dec_false fact1614) (dec_true fact1615) (dec_false fact1610) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_true fact1622) (dec_false fact1623) (dec_false fact1624) (dec_true fact1625) (dec_false fact1626) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_true fact1632) (dec_false fact1627) (dec_true fact1633)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow821 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1634, realises821⟩
-- 00001110000010010000101: open-extension(sum(half-disc, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness822 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1635, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises822 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  Core.mk_realises 5279856 (dec_false fact1635) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_true fact1640) (dec_true fact1641) (dec_true fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_true fact1648) (dec_false fact1649) (dec_false fact1650) (dec_true fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_true fact1656) (dec_false fact1657) (dec_true fact1658)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow822 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1659, realises822⟩
-- 10001110000010010000101: open-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness823 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) := ⟨fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises823 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  Core.mk_realises 5279857 (dec_true fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_true fact1664) (dec_true fact1665) (dec_true fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_true fact1672) (dec_false fact1673) (dec_false fact1674) (dec_true fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_true fact1680) (dec_false fact1681) (dec_true fact1682)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow823 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)), inferInstance, fact1683, realises823⟩
-- 00000000000110010000101: closed-extension(open-extension(sum(long-ray, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness824 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1684, fact1686, fact1688, fact1692, fact1685, fact1687, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1707, fact1708, fact1709, fact1710, fact1705, fact1711⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises824 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  Core.mk_realises 5281792 (dec_false fact1684) (dec_false fact1686) (dec_false fact1688) (dec_false fact1692) (dec_false fact1685) (dec_false fact1687) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_true fact1698) (dec_true fact1699) (dec_false fact1700) (dec_false fact1701) (dec_true fact1702) (dec_false fact1703) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_true fact1710) (dec_false fact1705) (dec_true fact1711)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow824 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1712, realises824⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1713, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1713) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_true fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_true fact1725) (dec_true fact1726) (dec_true fact1727) (dec_false fact1728) (dec_true fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_true fact1734) (dec_false fact1735) (dec_true fact1736)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1737, realises839⟩
-- 10001000000111010000101: closed-extension(sum(helly-space, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness840 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1738, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises840 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  Core.mk_realises 5290001 (dec_true fact1738) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_true fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_true fact1750) (dec_true fact1751) (dec_true fact1752) (dec_false fact1753) (dec_true fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_true fact1759) (dec_false fact1760) (dec_true fact1761)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow840 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1762, realises840⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1763, fact1764, fact1765, fact1766, fact1767, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact1763) (dec_false fact1764) (dec_false fact1765) (dec_false fact1766) (dec_true fact1767) (dec_true fact1769) (dec_true fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_true fact1775) (dec_true fact1776) (dec_true fact1777) (dec_false fact1778) (dec_true fact1779) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_true fact1784) (dec_false fact1785) (dec_true fact1786)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1787, realises841⟩
-- 11111110000111010000101: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness843 : (TopologyByExample.TDSpace TopologyByExample.Helly.Space) ∧ (T1Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.Helly.Space) ∧ (T2Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.DSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.Helly.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace TopologyByExample.Helly.Space) ∧ (LocallyCompactSpace TopologyByExample.Helly.Space) ∧ (¬(PrespectralSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (¬(SecondCountableTopology TopologyByExample.Helly.Space)) ∧ (BaireSpace TopologyByExample.Helly.Space) := ⟨fact459, fact408, fact429, fact407, fact409, fact1768, fact484, fact471, fact473, fact476, fact475, fact422, fact418, fact421, fact436, fact780, fact485, fact435, fact488, fact469, fact448, fact452, fact1330⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises843 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  Core.mk_realises 5290111 (dec_true fact459) (dec_true fact408) (dec_true fact429) (dec_true fact407) (dec_true fact409) (dec_true fact1768) (dec_true fact484) (dec_false fact471) (dec_false fact473) (dec_false fact476) (dec_false fact475) (dec_true fact422) (dec_true fact418) (dec_true fact421) (dec_false fact436) (dec_true fact780) (dec_false fact485) (dec_false fact435) (dec_false fact488) (dec_false fact469) (dec_true fact448) (dec_false fact452) (dec_true fact1330)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow843 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, fact456, realises843⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact1788) (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_false fact1798) (dec_true fact1799) (dec_false fact1800) (dec_false fact1801) (dec_false fact1802) (dec_true fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_true fact1808) (dec_true fact1809) (dec_true fact1810)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact1811, realises958⟩
-- 00000000000110010000111: closed-extension(open-extension(hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness965 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1812, fact1814, fact1816, fact1820, fact1813, fact1815, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1834, fact1835, fact1836, fact1837, fact1838, fact1839⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises965 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  Core.mk_realises 7378944 (dec_false fact1812) (dec_false fact1814) (dec_false fact1816) (dec_false fact1820) (dec_false fact1813) (dec_false fact1815) (dec_false fact1821) (dec_false fact1822) (dec_false fact1823) (dec_false fact1824) (dec_false fact1825) (dec_true fact1826) (dec_true fact1827) (dec_false fact1828) (dec_false fact1829) (dec_true fact1830) (dec_false fact1831) (dec_false fact1834) (dec_false fact1835) (dec_false fact1836) (dec_true fact1837) (dec_true fact1838) (dec_true fact1839)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow965 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1840, realises965⟩
-- 00000000000101000001110: product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1123 : (¬(TopologyByExample.TDSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T1Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T2Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(CompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (LocallyCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(PrespectralSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(Finite (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (Countable (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (FirstCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (SecondCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(BaireSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) := ⟨fact1846, fact1851, fact1857, fact1860, fact1862, fact1863, fact1865, fact1868, fact1870, fact1872, fact1874, fact1877, fact1881, fact1883, fact1885, fact1887, fact1889, fact1893, fact1896, fact1898, fact1902, fact1904, fact1905⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1123 : Core.studyRow (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  Core.mk_realises 3680256 (dec_false fact1846) (dec_false fact1851) (dec_false fact1857) (dec_false fact1860) (dec_false fact1862) (dec_false fact1863) (dec_false fact1865) (dec_false fact1868) (dec_false fact1870) (dec_false fact1872) (dec_false fact1874) (dec_true fact1877) (dec_false fact1881) (dec_true fact1883) (dec_false fact1885) (dec_false fact1887) (dec_false fact1889) (dec_false fact1893) (dec_false fact1896) (dec_true fact1898) (dec_true fact1902) (dec_true fact1904) (dec_false fact1905)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)), inferInstance, fact1908, realises1123⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
