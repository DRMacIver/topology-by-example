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
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp25 := (TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp29 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp30 := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp33 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp34 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp35 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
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
private noncomputable abbrev sp62 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp63 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp64 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp65 := TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp67 := (TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := (TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic25 _ _ _ Shared03.fact979 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp18)) :=
  propLogic25 _ _ _ Shared03.fact982 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic25 _ _ _ Shared03.fact976 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp18)) :=
  propLogic21 _ _ _ Shared00.fact336 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp18) :=
  propLogic30 _ _ _ Shared03.fact392 Shared03.fact973 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic30 _ _ _ Shared03.fact387 Shared03.fact985 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic21 _ _ _ Shared03.fact403 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic21 _ _ _ Shared00.fact301 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic21 _ _ _ Shared00.fact332 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic21 _ _ _ Shared00.fact305 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic21 _ _ _ Shared00.fact304 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic21 _ _ _ Shared03.fact389 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact12 : ¬(CompactSpace (sp18)) :=
  propLogic21 _ _ _ Shared03.fact373 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic21 _ _ _ Shared03.fact388 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp18)) :=
  propLogic21 _ _ _ Shared00.fact318 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic25 _ _ _ Shared03.fact968 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic21 _ _ _ Shared00.fact330 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic21 _ _ _ Shared00.fact338 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact18 : ¬(Finite (sp18)) :=
  propLogic21 _ _ _ Shared00.fact326 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact19 : ¬(Countable (sp18)) :=
  propLogic25 _ _ _ Shared03.fact970 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp18)) :=
  propLogic21 _ _ _ Shared03.fact396 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp18)) :=
  propLogic21 _ _ _ Shared03.fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : ¬(BaireSpace (sp18)) :=
  propLogic21 _ _ _ Shared03.fact378 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact23 : T0Space (sp18) :=
  propLogic30 _ _ _ Shared03.fact407 Shared03.fact980 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp46) :=
  propLogic67 _ _ _ Shared03.fact926 Shared03.fact405 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact25 : T1Space (sp46) :=
  propLogic67 _ _ _ Shared03.fact518 Shared03.fact368 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic23 _ _ _ Shared03.fact1350 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact27 : ¬(T2Space (sp46)) :=
  propLogic32 _ _ _ Shared00.fact336 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact28 : TopologyByExample.DSpace (sp46) :=
  propLogic67 _ _ _ Shared03.fact519 Shared03.fact392 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact29 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic67 _ _ _ Shared03.fact1352 Shared03.fact387 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic32 _ _ _ Shared03.fact403 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic32 _ _ _ Shared00.fact301 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic32 _ _ _ Shared00.fact332 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic32 _ _ _ Shared00.fact305 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic32 _ _ _ Shared00.fact304 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic32 _ _ _ Shared03.fact389 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact36 : ¬(CompactSpace (sp46)) :=
  propLogic32 _ _ _ Shared03.fact373 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact37 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic32 _ _ _ Shared03.fact388 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact38 : ¬(PrespectralSpace (sp46)) :=
  propLogic32 _ _ _ Shared00.fact318 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic23 _ _ _ Shared03.fact493 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic32 _ _ _ Shared00.fact330 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic32 _ _ _ Shared00.fact338 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact42 : ¬(Finite (sp46)) :=
  propLogic32 _ _ _ Shared00.fact326 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact43 : ¬(Countable (sp46)) :=
  propLogic23 _ _ _ Shared03.fact514 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact44 : ¬(FirstCountableTopology (sp46)) :=
  propLogic32 _ _ _ Shared03.fact396 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact45 : ¬(SecondCountableTopology (sp46)) :=
  propLogic32 _ _ _ Shared03.fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact46 : ¬(BaireSpace (sp46)) :=
  propLogic32 _ _ _ Shared03.fact378 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact47 : T0Space (sp46) :=
  propLogic67 _ _ _ Shared03.fact563 Shared03.fact407 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact48 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic26 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp18)))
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
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp18)))
private theorem fact54 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h110 : Nonempty (sp18) := condition52
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp18)))
private theorem fact55 : ¬(T2Space (sp6)) :=
  have _h113 : Nonempty (sp18) := condition52
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp18)))
private theorem fact56 : TopologyByExample.DSpace (sp6) :=
  propLogic31 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp18)))
private theorem fact57 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic31 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp18)))
private theorem fact58 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic26 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp18)))
private theorem fact59 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic26 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp18)))
private theorem fact60 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic26 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp18)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic26 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp18)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic26 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp18)))
private theorem fact63 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic26 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp18)))
private theorem fact64 : CompactSpace (sp6) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp18)))
private theorem fact65 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic26 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp18)))
private theorem fact66 : ¬(PrespectralSpace (sp6)) :=
  propLogic26 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp18)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic26 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp18)))
private theorem fact68 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic26 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp18)))
private theorem fact69 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h142 : Nonempty (sp18) := condition52
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact70 : ¬(Finite (sp6)) :=
  propLogic26 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp18)))
private theorem fact71 : ¬(Countable (sp6)) :=
  propLogic26 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp18)))
private theorem fact72 : ¬(FirstCountableTopology (sp6)) :=
  propLogic26 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp18)))
private theorem fact73 : ¬(SecondCountableTopology (sp6)) :=
  propLogic26 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp18)))
private theorem fact74 : ¬(BaireSpace (sp6)) :=
  propLogic26 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp18)))
private theorem fact75 : T0Space (sp6) :=
  propLogic31 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp18)))
private theorem fact76 : TopologyByExample.TDSpace (sp24) :=
  propLogic31 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty (sp46) := by
  have h160 : Nonempty TopologyByExample.Telophase := condition49
  let : Nonempty TopologyByExample.Telophase := h160
  have h159 : Nonempty (sp46) := inferInstance
  exact h159
private theorem fact78 : ¬(T1Space (sp24)) :=
  have _h161 : Nonempty (sp46) := condition77
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact79 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h164 : Nonempty (sp46) := condition77
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact80 : ¬(T2Space (sp24)) :=
  have _h167 : Nonempty (sp46) := condition77
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact81 : TopologyByExample.DSpace (sp24) :=
  propLogic31 _ _ fact28 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact82 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic31 _ _ fact29 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact83 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic26 _ _ fact30 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact84 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic26 _ _ fact31 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact85 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic26 _ _ fact32 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact86 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic26 _ _ fact33 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact87 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic26 _ _ fact34 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact88 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic26 _ _ fact35 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact89 : CompactSpace (sp24) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact90 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic26 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact91 : ¬(PrespectralSpace (sp24)) :=
  propLogic26 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact92 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic26 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact93 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic26 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact94 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h196 : Nonempty (sp46) := condition77
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact95 : ¬(Finite (sp24)) :=
  propLogic26 _ _ fact42 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact96 : ¬(Countable (sp24)) :=
  propLogic26 _ _ fact43 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact97 : ¬(FirstCountableTopology (sp24)) :=
  propLogic26 _ _ fact44 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact98 : ¬(SecondCountableTopology (sp24)) :=
  propLogic26 _ _ fact45 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact99 : ¬(BaireSpace (sp24)) :=
  propLogic26 _ _ fact46 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact100 : T0Space (sp24) :=
  propLogic31 _ _ fact47 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact101 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic23 _ _ _ Shared03.fact978 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact102 : ¬(T1Space (sp43)) :=
  propLogic23 _ _ _ Shared03.fact981 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact103 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic23 _ _ _ Shared03.fact975 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact104 : ¬(T2Space (sp43)) :=
  propLogic32 _ _ _ Shared00.fact336 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact105 : TopologyByExample.DSpace (sp43) :=
  propLogic67 _ _ _ Shared03.fact972 Shared03.fact392 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact106 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic67 _ _ _ Shared03.fact965 Shared03.fact387 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact107 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic32 _ _ _ Shared03.fact403 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact108 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic32 _ _ _ Shared00.fact301 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact109 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic32 _ _ _ Shared00.fact332 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact110 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic32 _ _ _ Shared00.fact305 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact111 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic32 _ _ _ Shared00.fact304 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact112 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic32 _ _ _ Shared03.fact389 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact113 : ¬(CompactSpace (sp43)) :=
  propLogic32 _ _ _ Shared03.fact373 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact114 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic32 _ _ _ Shared03.fact388 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact115 : ¬(PrespectralSpace (sp43)) :=
  propLogic32 _ _ _ Shared00.fact318 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact116 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic67 _ _ _ Shared01.fact807 Shared00.fact317 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact117 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic32 _ _ _ Shared00.fact330 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic32 _ _ _ Shared00.fact338 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact119 : ¬(Finite (sp43)) :=
  propLogic32 _ _ _ Shared00.fact326 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact120 : ¬(Countable (sp43)) :=
  propLogic23 _ _ _ Shared03.fact969 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact121 : ¬(FirstCountableTopology (sp43)) :=
  propLogic32 _ _ _ Shared03.fact396 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact122 : ¬(SecondCountableTopology (sp43)) :=
  propLogic32 _ _ _ Shared03.fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact123 : ¬(BaireSpace (sp43)) :=
  propLogic32 _ _ _ Shared03.fact378 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact124 : T0Space (sp43) :=
  propLogic67 _ _ _ Shared03.fact971 Shared03.fact407 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact125 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic26 _ _ fact101 («conditional_rule.open-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition126 : Nonempty (sp43) := by
  have h262 : Nonempty TopologyByExample.SpecRealSpace := condition50
  let : Nonempty TopologyByExample.SpecRealSpace := h262
  have h261 : Nonempty (sp43) := inferInstance
  exact h261
private theorem fact127 : ¬(T1Space (sp20)) :=
  have _h263 : Nonempty (sp43) := condition126
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact128 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h266 : Nonempty (sp43) := condition126
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact129 : ¬(T2Space (sp20)) :=
  have _h269 : Nonempty (sp43) := condition126
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact130 : TopologyByExample.DSpace (sp20) :=
  propLogic31 _ _ fact105 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact131 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic31 _ _ fact106 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact132 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic26 _ _ fact107 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact133 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic26 _ _ fact108 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact134 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic26 _ _ fact109 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact135 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic26 _ _ fact110 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact136 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic26 _ _ fact111 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact137 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic26 _ _ fact112 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact138 : CompactSpace (sp20) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact139 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic26 _ _ fact114 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact140 : ¬(PrespectralSpace (sp20)) :=
  propLogic26 _ _ fact115 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact141 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic31 _ _ fact116 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact142 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic26 _ _ fact117 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact143 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h298 : Nonempty (sp43) := condition126
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact144 : ¬(Finite (sp20)) :=
  propLogic26 _ _ fact119 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact145 : ¬(Countable (sp20)) :=
  propLogic26 _ _ fact120 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact146 : ¬(FirstCountableTopology (sp20)) :=
  propLogic26 _ _ fact121 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact147 : ¬(SecondCountableTopology (sp20)) :=
  propLogic26 _ _ fact122 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact148 : ¬(BaireSpace (sp20)) :=
  propLogic26 _ _ fact123 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact149 : T0Space (sp20) :=
  propLogic31 _ _ fact124 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact150 : TopologyByExample.TDSpace (sp37) :=
  propLogic67 _ _ _ Shared03.fact1113 Shared03.fact405 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact151 : T1Space (sp37) :=
  propLogic67 _ _ _ Shared03.fact1112 Shared03.fact368 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact152 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic23 _ _ _ Shared02.fact1015 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact153 : ¬(T2Space (sp37)) :=
  propLogic32 _ _ _ Shared00.fact336 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact154 : TopologyByExample.DSpace (sp37) :=
  propLogic67 _ _ _ Shared02.fact1011 Shared03.fact392 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact155 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic67 _ _ _ Shared00.fact1248 Shared03.fact387 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact156 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic32 _ _ _ Shared03.fact403 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact157 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic32 _ _ _ Shared00.fact301 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact158 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic32 _ _ _ Shared00.fact332 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact159 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic32 _ _ _ Shared00.fact305 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact160 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic32 _ _ _ Shared00.fact304 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact161 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic32 _ _ _ Shared03.fact389 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact162 : ¬(CompactSpace (sp37)) :=
  propLogic32 _ _ _ Shared03.fact373 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact163 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic32 _ _ _ Shared03.fact388 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact164 : ¬(PrespectralSpace (sp37)) :=
  propLogic32 _ _ _ Shared00.fact318 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact165 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic23 _ _ _ Shared03.fact1126 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact166 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic32 _ _ _ Shared00.fact330 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact167 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic32 _ _ _ Shared00.fact338 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact168 : ¬(Finite (sp37)) :=
  propLogic32 _ _ _ Shared00.fact326 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact169 : Countable (sp37) :=
  propLogic67 _ _ _ Shared03.fact1139 Shared03.fact367 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact170 : ¬(FirstCountableTopology (sp37)) :=
  propLogic32 _ _ _ Shared03.fact396 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact171 : ¬(SecondCountableTopology (sp37)) :=
  propLogic32 _ _ _ Shared03.fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact172 : ¬(BaireSpace (sp37)) :=
  propLogic32 _ _ _ Shared03.fact378 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact173 : T0Space (sp37) :=
  propLogic67 _ _ _ Shared03.fact1161 Shared03.fact407 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact174 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic24 _ _ _ Shared01.fact762 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact175 : ¬(T1Space (sp29)) :=
  propLogic24 _ _ _ Shared01.fact765 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact176 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic24 _ _ _ Shared01.fact758 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact177 : ¬(T2Space (sp29)) :=
  propLogic24 _ _ _ Shared01.fact766 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact178 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic24 _ _ _ Shared01.fact756 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact179 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic24 _ _ _ Shared01.fact767 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact180 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic24 _ _ _ Shared01.fact760 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact181 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
private theorem fact182 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact183 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
private theorem fact184 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact183 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact185 : ¬(TopologyByExample.PSpace TopologyByExample.HalfDisc) :=
  propLogic59 _ _ _ fact182 fact184 (fun _ _ ↦ «conditional_rule.p-space-connected-strongly-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact186 : ¬(AlexandrovDiscrete TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact187 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic28 _ _ _ fact186 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact188 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
private theorem fact189 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
private theorem fact190 : T25Space TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact189 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
private theorem fact191 : T2Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact192 : T1Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact193 : TopologyByExample.TDSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact194 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc) :=
  propLogic9 _ _ _ fact193 fact186 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact195 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic28 _ _ _ fact194 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact196 : TopologyByExample.KCSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.HalfDisc)))
private theorem fact197 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
private theorem fact198 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact197 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
private theorem fact199 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact198 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact200 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact201 : ¬(PrespectralSpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ _ fact196 fact200 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact202 : ¬(TopologyByExample.BSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact201 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact203 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic28 _ _ _ fact202 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact204 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic45 _ _ _ fact191 fact198 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact205 : ¬(LocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact206 : ¬(TopologyByExample.CSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact205 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact207 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic28 _ _ _ fact206 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact208 : TopologyByExample.SoberSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact191 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact209 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc) :=
  propLogic20 _ _ _ fact208 fact205 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact210 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic28 _ _ _ fact209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact211 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact183 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact212 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact213 : ¬(CompactSpace (sp29)) :=
  propLogic28 _ _ _ fact212 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact214 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic28 _ _ _ fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact215 : ¬(PrespectralSpace (sp29)) :=
  propLogic28 _ _ _ fact201 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact216 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic24 _ _ _ Shared01.fact751 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact217 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact218 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic28 _ _ _ fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact219 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic28 _ _ _ fact200 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact220 : ¬(Finite TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact221 : ¬(Finite (sp29)) :=
  propLogic28 _ _ _ fact220 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact222 : Cardinal.mk TopologyByExample.HalfDisc = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.halfDisc
private theorem fact223 : ¬(Cardinal.mk TopologyByExample.HalfDisc < Cardinal.continuum) :=
  propLogic90 _ _ fact222 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact224 : ¬(Countable TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact223 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)))
private theorem fact225 : ¬(Countable (sp29)) :=
  propLogic28 _ _ _ fact224 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact226 : FirstCountableTopology TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.firstCountableTopology
private theorem fact227 : FirstCountableTopology (sp29) :=
  propLogic29 _ _ _ fact226 Shared01.fact757 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact228 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
private theorem fact229 : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic90 _ _ fact228 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact230 : ¬(LindelofSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact229 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.HalfDisc)))
private theorem fact231 : ¬(SecondCountableTopology TopologyByExample.HalfDisc) :=
  propLogic2 _ _ fact230 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HalfDisc)))
private theorem fact232 : ¬(SecondCountableTopology (sp29)) :=
  propLogic28 _ _ _ fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact233 : ¬(BaireSpace (sp29)) :=
  propLogic24 _ _ _ Shared01.fact750 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : T0Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact235 : T0Space (sp29) :=
  propLogic29 _ _ _ fact234 Shared01.fact763 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact236 : TopologyByExample.TDSpace (sp42) :=
  propLogic29 _ _ _ fact193 Shared00.fact846 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact237 : ¬(T1Space (sp42)) :=
  propLogic24 _ _ _ Shared00.fact849 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact238 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic24 _ _ _ Shared00.fact838 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact239 : ¬(T2Space (sp42)) :=
  propLogic24 _ _ _ Shared00.fact850 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact240 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic24 _ _ _ Shared00.fact833 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact241 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic24 _ _ _ Shared00.fact851 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact242 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic24 _ _ _ Shared00.fact845 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact243 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic28 _ _ _ fact186 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact244 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic28 _ _ _ fact194 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact245 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic28 _ _ _ fact202 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact246 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic28 _ _ _ fact206 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact247 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic28 _ _ _ fact209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact248 : ¬(CompactSpace (sp42)) :=
  propLogic28 _ _ _ fact212 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact249 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic28 _ _ _ fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact250 : ¬(PrespectralSpace (sp42)) :=
  propLogic28 _ _ _ fact201 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact251 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic24 _ _ _ Shared00.fact821 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact252 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic28 _ _ _ fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact253 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic28 _ _ _ fact200 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact254 : ¬(Finite (sp42)) :=
  propLogic28 _ _ _ fact220 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact255 : ¬(Countable (sp42)) :=
  propLogic28 _ _ _ fact224 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact256 : FirstCountableTopology (sp42) :=
  propLogic29 _ _ _ fact226 Shared00.fact837 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact257 : ¬(SecondCountableTopology (sp42)) :=
  propLogic28 _ _ _ fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact258 : ¬(BaireSpace (sp42)) :=
  propLogic24 _ _ _ Shared00.fact815 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact259 : T0Space (sp42) :=
  propLogic29 _ _ _ fact234 Shared00.fact848 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact260 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic24 _ _ _ Shared03.fact560 («conditional_rule.sum-t-d» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact261 : ¬(T1Space (sp12)) :=
  propLogic24 _ _ _ Shared00.fact590 («conditional_rule.sum-t1» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact262 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic24 _ _ _ Shared00.fact579 («conditional_rule.sum-kc-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact263 : ¬(T2Space (sp12)) :=
  propLogic24 _ _ _ Shared00.fact592 («conditional_rule.sum-t2» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact264 : TopologyByExample.DSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact265 : TopologyByExample.DSpace (sp58) :=
  propLogic39 _ _ _ fact264 Shared03.fact439 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact266 : TopologyByExample.DSpace (sp12) :=
  propLogic29 _ _ _ fact265 Shared03.fact524 («conditional_rule.sum-d-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact267 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic24 _ _ _ Shared03.fact569 («conditional_rule.sum-well-filtered» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact268 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic24 _ _ _ Shared03.fact557 («conditional_rule.sum-sober» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact269 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic24 _ _ _ Shared03.fact482 («conditional_rule.sum-alexandrov» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact270 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic24 _ _ _ Shared03.fact550 («conditional_rule.sum-scott» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact271 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic24 _ _ _ Shared03.fact487 («conditional_rule.sum-b-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact272 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic24 _ _ _ Shared03.fact490 («conditional_rule.sum-c-space» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition273 : Nonempty TopologyByExample.HalfDisc := by
  have h546 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition274 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h548 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h548
private theorem fact275 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  have _h547 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h549 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic28 _ _ _ fact209 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact276 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic28 _ _ _ fact275 («conditional_rule.sum-core-compact» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact277 : ¬(CompactSpace (sp58)) :=
  have _h554 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h555 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic28 _ _ _ fact212 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact278 : ¬(CompactSpace (sp12)) :=
  propLogic28 _ _ _ fact277 («conditional_rule.sum-compact» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact279 : ¬(LocallyCompactSpace (sp58)) :=
  have _h560 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h561 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic100 _ _ _ fact205 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact280 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic28 _ _ _ fact279 («conditional_rule.sum-locally-compact» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact281 : ¬(PrespectralSpace (sp58)) :=
  have _h566 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h567 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic28 _ _ _ fact201 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact282 : ¬(PrespectralSpace (sp12)) :=
  propLogic28 _ _ _ fact281 («conditional_rule.sum-compact-open-basis» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact283 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  have _h572 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h573 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic83 _ _ _ _ _ Shared03.fact432 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact284 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic28 _ _ _ fact283 («conditional_rule.sum-coherent» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact285 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  have _h578 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h579 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact453 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact286 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic28 _ _ _ fact285 («conditional_rule.sum-noetherian» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact287 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic24 _ _ _ Shared00.fact596 («conditional_rule.sum-zero-dimensional» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact288 : ¬(Finite (sp12)) :=
  propLogic24 _ _ _ Shared03.fact530 («conditional_rule.sum-finite» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact289 : ¬(Countable (sp58)) :=
  have _h588 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h589 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact435 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact290 : ¬(Countable (sp12)) :=
  propLogic28 _ _ _ fact289 («conditional_rule.sum-countable» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact291 : FirstCountableTopology (sp58) :=
  propLogic39 _ _ _ fact226 Shared03.fact448 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact292 : FirstCountableTopology (sp12) :=
  propLogic29 _ _ _ fact291 Shared03.fact538 («conditional_rule.sum-first-countable» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact293 : ¬(SecondCountableTopology (sp58)) :=
  have _h598 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic14 _ _ fact231 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact294 : ¬(SecondCountableTopology (sp12)) :=
  propLogic28 _ _ _ fact293 («conditional_rule.sum-second-countable» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact295 : ¬(BaireSpace (sp12)) :=
  propLogic24 _ _ _ Shared00.fact551 («conditional_rule.sum-baire» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact296 : T0Space (sp58) :=
  propLogic39 _ _ _ fact234 Shared03.fact470 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact297 : T0Space (sp12) :=
  propLogic29 _ _ _ fact296 Shared03.fact566 («conditional_rule.sum-t0» (X := (sp58)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact298 : TopologyByExample.TDSpace (sp35) :=
  propLogic30 _ _ _ fact193 Shared02.fact805 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact299 : ¬(T1Space (sp35)) :=
  propLogic25 _ _ _ Shared02.fact808 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact300 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic25 _ _ _ Shared02.fact795 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact301 : ¬(T2Space (sp35)) :=
  propLogic25 _ _ _ Shared02.fact810 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact302 : TopologyByExample.DSpace (sp35) :=
  propLogic30 _ _ _ fact264 Shared02.fact790 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact303 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic25 _ _ _ Shared02.fact811 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact304 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic25 _ _ _ Shared02.fact802 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact305 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic21 _ _ _ fact186 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact306 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic21 _ _ _ fact194 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact307 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic21 _ _ _ fact202 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact308 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic21 _ _ _ fact206 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact309 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic21 _ _ _ fact209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact310 : ¬(CompactSpace (sp35)) :=
  propLogic21 _ _ _ fact212 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact311 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic21 _ _ _ fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact312 : ¬(PrespectralSpace (sp35)) :=
  propLogic21 _ _ _ fact201 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact313 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic25 _ _ _ Shared02.fact779 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact314 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic21 _ _ _ fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact315 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic21 _ _ _ fact200 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact316 : ¬(Finite (sp35)) :=
  propLogic21 _ _ _ fact220 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact317 : ¬(Countable (sp35)) :=
  propLogic21 _ _ _ fact224 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact318 : FirstCountableTopology (sp35) :=
  propLogic30 _ _ _ fact226 Shared02.fact793 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact319 : ¬(SecondCountableTopology (sp35)) :=
  propLogic21 _ _ _ fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact320 : ¬(BaireSpace (sp35)) :=
  propLogic25 _ _ _ Shared02.fact776 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact321 : T0Space (sp35) :=
  propLogic30 _ _ _ fact234 Shared02.fact806 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact322 : TopologyByExample.TDSpace (sp44) :=
  propLogic30 _ _ _ fact193 Shared03.fact467 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact323 : T1Space (sp44) :=
  propLogic30 _ _ _ fact192 Shared03.fact833 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact324 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic25 _ _ _ Shared03.fact831 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact325 : ¬(T2Space (sp44)) :=
  propLogic25 _ _ _ Shared03.fact835 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact326 : TopologyByExample.DSpace (sp44) :=
  propLogic30 _ _ _ fact264 Shared03.fact440 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact327 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic25 _ _ _ Shared03.fact475 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact328 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic25 _ _ _ Shared03.fact463 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact329 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic21 _ _ _ fact186 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact330 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic21 _ _ _ fact194 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact331 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic21 _ _ _ fact202 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact332 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic21 _ _ _ fact206 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact333 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic21 _ _ _ fact209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact334 : ¬(CompactSpace (sp44)) :=
  propLogic21 _ _ _ fact212 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact335 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic21 _ _ _ fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact336 : ¬(PrespectralSpace (sp44)) :=
  propLogic21 _ _ _ fact201 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact337 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic25 _ _ _ Shared03.fact433 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact338 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic21 _ _ _ fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact339 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic21 _ _ _ fact200 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact340 : ¬(Finite (sp44)) :=
  propLogic21 _ _ _ fact220 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact341 : ¬(Countable (sp44)) :=
  propLogic21 _ _ _ fact224 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact342 : FirstCountableTopology (sp44) :=
  propLogic30 _ _ _ fact226 Shared03.fact449 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact343 : ¬(SecondCountableTopology (sp44)) :=
  propLogic21 _ _ _ fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact344 : ¬(BaireSpace (sp44)) :=
  propLogic25 _ _ _ Shared03.fact428 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact345 : T0Space (sp44) :=
  propLogic30 _ _ _ fact234 Shared03.fact471 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact346 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic26 _ _ fact174 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition347 : Nonempty (sp29) := by
  have h707 : Nonempty TopologyByExample.HalfDisc := condition273
  let : Nonempty TopologyByExample.HalfDisc := h707
  have h706 : Nonempty (sp29) := inferInstance
  exact h706
private theorem fact348 : ¬(T1Space (sp10)) :=
  have _h708 : Nonempty (sp29) := condition347
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact349 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h711 : Nonempty (sp29) := condition347
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact350 : ¬(T2Space (sp10)) :=
  have _h714 : Nonempty (sp29) := condition347
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact351 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic26 _ _ fact178 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact352 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic26 _ _ fact179 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact353 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic26 _ _ fact180 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact354 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic26 _ _ fact187 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact355 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic26 _ _ fact195 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact356 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic26 _ _ fact203 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact357 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic26 _ _ fact207 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact358 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic26 _ _ fact210 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact359 : CompactSpace (sp10) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact360 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic26 _ _ fact214 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact361 : ¬(PrespectralSpace (sp10)) :=
  propLogic26 _ _ fact215 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact362 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic26 _ _ fact216 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact363 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic26 _ _ fact218 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact364 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h743 : Nonempty (sp29) := condition347
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact365 : ¬(Finite (sp10)) :=
  propLogic26 _ _ fact221 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact366 : ¬(Countable (sp10)) :=
  propLogic26 _ _ fact225 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact367 : FirstCountableTopology (sp10) :=
  propLogic31 _ _ fact227 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact368 : ¬(SecondCountableTopology (sp10)) :=
  propLogic26 _ _ fact232 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact369 : ¬(BaireSpace (sp10)) :=
  propLogic26 _ _ fact233 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact370 : T0Space (sp10) :=
  propLogic31 _ _ fact235 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact371 : TopologyByExample.TDSpace (sp19) :=
  propLogic31 _ _ fact236 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition372 : Nonempty (sp42) := by
  have h761 : Nonempty TopologyByExample.HalfDisc := condition273
  let : Nonempty TopologyByExample.HalfDisc := h761
  have h760 : Nonempty (sp42) := inferInstance
  exact h760
private theorem fact373 : ¬(T1Space (sp19)) :=
  have _h762 : Nonempty (sp42) := condition372
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact374 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h765 : Nonempty (sp42) := condition372
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact375 : ¬(T2Space (sp19)) :=
  have _h768 : Nonempty (sp42) := condition372
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact376 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic26 _ _ fact240 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact377 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic26 _ _ fact241 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact378 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic26 _ _ fact242 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact379 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic26 _ _ fact243 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact380 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic26 _ _ fact244 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact381 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic26 _ _ fact245 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact382 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic26 _ _ fact246 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact383 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic26 _ _ fact247 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact384 : CompactSpace (sp19) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact385 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic26 _ _ fact249 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact386 : ¬(PrespectralSpace (sp19)) :=
  propLogic26 _ _ fact250 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact387 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic26 _ _ fact251 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact388 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic26 _ _ fact252 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact389 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h797 : Nonempty (sp42) := condition372
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact390 : ¬(Finite (sp19)) :=
  propLogic26 _ _ fact254 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact391 : ¬(Countable (sp19)) :=
  propLogic26 _ _ fact255 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact392 : FirstCountableTopology (sp19) :=
  propLogic31 _ _ fact256 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact393 : ¬(SecondCountableTopology (sp19)) :=
  propLogic26 _ _ fact257 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact394 : ¬(BaireSpace (sp19)) :=
  propLogic26 _ _ fact258 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact395 : T0Space (sp19) :=
  propLogic31 _ _ fact259 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact396 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic26 _ _ fact260 («conditional_rule.open-extension-t-d» (X := (sp12)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition397 : Nonempty (sp58) := by
  have h816 : Nonempty TopologyByExample.HalfDisc := condition273
  let : Nonempty TopologyByExample.HalfDisc := h816
  have h817 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h817
  have h815 : Nonempty (sp58) := inferInstance
  exact h815
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition398 : Nonempty (sp12) := by
  have h818 : Nonempty (sp58) := condition397
  let : Nonempty (sp58) := h818
  have h814 : Nonempty (sp12) := inferInstance
  exact h814
private theorem fact399 : ¬(T1Space (sp4)) :=
  have _h819 : Nonempty (sp12) := condition398
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp12)))
private theorem fact400 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h822 : Nonempty (sp12) := condition398
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp12)))
private theorem fact401 : ¬(T2Space (sp4)) :=
  have _h825 : Nonempty (sp12) := condition398
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp12)))
private theorem fact402 : TopologyByExample.DSpace (sp4) :=
  propLogic31 _ _ fact266 («conditional_rule.open-extension-d-space» (X := (sp12)))
private theorem fact403 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic26 _ _ fact267 («conditional_rule.open-extension-well-filtered» (X := (sp12)))
private theorem fact404 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic26 _ _ fact268 («conditional_rule.open-extension-sober» (X := (sp12)))
private theorem fact405 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic26 _ _ fact269 («conditional_rule.open-extension-alexandrov» (X := (sp12)))
private theorem fact406 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic26 _ _ fact270 («conditional_rule.open-extension-scott» (X := (sp12)))
private theorem fact407 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic26 _ _ fact271 («conditional_rule.open-extension-b-space» (X := (sp12)))
private theorem fact408 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic26 _ _ fact272 («conditional_rule.open-extension-c-space» (X := (sp12)))
private theorem fact409 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic26 _ _ fact276 («conditional_rule.open-extension-core-compact» (X := (sp12)))
private theorem fact410 : CompactSpace (sp4) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp12)))
private theorem fact411 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic26 _ _ fact280 («conditional_rule.open-extension-locally-compact» (X := (sp12)))
private theorem fact412 : ¬(PrespectralSpace (sp4)) :=
  propLogic26 _ _ fact282 («conditional_rule.open-extension-compact-open-basis» (X := (sp12)))
private theorem fact413 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic26 _ _ fact284 («conditional_rule.open-extension-coherent» (X := (sp12)))
private theorem fact414 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic26 _ _ fact286 («conditional_rule.open-extension-noetherian» (X := (sp12)))
private theorem fact415 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h854 : Nonempty (sp12) := condition398
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp12)))
private theorem fact416 : ¬(Finite (sp4)) :=
  propLogic26 _ _ fact288 («conditional_rule.open-extension-finite» (X := (sp12)))
private theorem fact417 : ¬(Countable (sp4)) :=
  propLogic26 _ _ fact290 («conditional_rule.open-extension-countable» (X := (sp12)))
private theorem fact418 : FirstCountableTopology (sp4) :=
  propLogic31 _ _ fact292 («conditional_rule.open-extension-first-countable» (X := (sp12)))
private theorem fact419 : ¬(SecondCountableTopology (sp4)) :=
  propLogic26 _ _ fact294 («conditional_rule.open-extension-second-countable» (X := (sp12)))
private theorem fact420 : ¬(BaireSpace (sp4)) :=
  propLogic26 _ _ fact295 («conditional_rule.open-extension-baire» (X := (sp12)))
private theorem fact421 : T0Space (sp4) :=
  propLogic31 _ _ fact297 («conditional_rule.open-extension-t0» (X := (sp12)))
private theorem fact422 : TopologyByExample.TDSpace (sp22) :=
  propLogic31 _ _ fact322 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition423 : Nonempty (sp44) := by
  have h872 : Nonempty TopologyByExample.HalfDisc := condition273
  let : Nonempty TopologyByExample.HalfDisc := h872
  have h871 : Nonempty (sp44) := inferInstance
  exact h871
private theorem fact424 : ¬(T1Space (sp22)) :=
  have _h873 : Nonempty (sp44) := condition423
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact425 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h876 : Nonempty (sp44) := condition423
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact426 : ¬(T2Space (sp22)) :=
  have _h879 : Nonempty (sp44) := condition423
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact427 : TopologyByExample.DSpace (sp22) :=
  propLogic31 _ _ fact326 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact428 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic26 _ _ fact327 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact429 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic26 _ _ fact328 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact430 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic26 _ _ fact329 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact431 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic26 _ _ fact330 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact432 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic26 _ _ fact331 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact433 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic26 _ _ fact332 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact434 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic26 _ _ fact333 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact435 : CompactSpace (sp22) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact436 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic26 _ _ fact335 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact437 : ¬(PrespectralSpace (sp22)) :=
  propLogic26 _ _ fact336 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact438 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic26 _ _ fact337 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact439 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic26 _ _ fact338 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact440 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h908 : Nonempty (sp44) := condition423
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact441 : ¬(Finite (sp22)) :=
  propLogic26 _ _ fact340 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact442 : ¬(Countable (sp22)) :=
  propLogic26 _ _ fact341 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact443 : FirstCountableTopology (sp22) :=
  propLogic31 _ _ fact342 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact444 : ¬(SecondCountableTopology (sp22)) :=
  propLogic26 _ _ fact343 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact445 : ¬(BaireSpace (sp22)) :=
  propLogic26 _ _ fact344 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact446 : T0Space (sp22) :=
  propLogic31 _ _ fact345 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact447 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic24 _ _ _ Shared03.fact560 («conditional_rule.sum-t-d» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact448 : ¬(T1Space (sp11)) :=
  propLogic24 _ _ _ Shared00.fact590 («conditional_rule.sum-t1» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact449 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic24 _ _ _ Shared00.fact579 («conditional_rule.sum-kc-space» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact450 : ¬(T2Space (sp11)) :=
  propLogic24 _ _ _ Shared00.fact592 («conditional_rule.sum-t2» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact451 : T2Space TopologyByExample.Helly.Space := inferInstance
private theorem fact452 : T1Space TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact451 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
private theorem fact453 : TopologyByExample.DSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact452 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Helly.Space)))
private theorem fact454 : TopologyByExample.DSpace (sp56) :=
  propLogic39 _ _ _ fact453 Shared03.fact439 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact455 : TopologyByExample.DSpace (sp11) :=
  propLogic29 _ _ _ fact454 Shared03.fact524 («conditional_rule.sum-d-space» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact456 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic24 _ _ _ Shared03.fact569 («conditional_rule.sum-well-filtered» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact457 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic24 _ _ _ Shared03.fact557 («conditional_rule.sum-sober» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact458 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic24 _ _ _ Shared03.fact482 («conditional_rule.sum-alexandrov» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact459 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic24 _ _ _ Shared03.fact550 («conditional_rule.sum-scott» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact460 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic24 _ _ _ Shared03.fact487 («conditional_rule.sum-b-space» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact461 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic24 _ _ _ Shared03.fact490 («conditional_rule.sum-c-space» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact462 : CompactSpace TopologyByExample.Helly.Space := inferInstance
private theorem fact463 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact462 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact464 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic8 _ _ _ fact451 fact463 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
private theorem fact465 : LocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic8 _ _ _ fact464 fact463 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact466 : TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact465 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact467 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic39 _ _ _ fact466 Shared03.fact828 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact468 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic29 _ _ _ fact467 Shared00.fact565 («conditional_rule.sum-core-compact» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact469 : CompactSpace (sp56) :=
  propLogic39 _ _ _ fact462 Shared03.fact819 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact470 : CompactSpace (sp11) :=
  propLogic29 _ _ _ fact469 Shared00.fact559 («conditional_rule.sum-compact» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact471 : LocallyCompactSpace (sp56) :=
  propLogic39 _ _ _ fact465 Shared03.fact827 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact472 : LocallyCompactSpace (sp11) :=
  propLogic29 _ _ _ fact471 Shared00.fact580 («conditional_rule.sum-locally-compact» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : TopologyByExample.KCSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact451 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Helly.Space)))
private theorem fact474 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
private theorem fact475 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact474 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
private theorem fact476 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact475 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
private theorem fact477 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
private theorem fact478 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic2 _ _ fact477 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
private theorem fact479 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic40 _ _ _ fact476 fact478 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
private theorem fact480 : ¬(PrespectralSpace TopologyByExample.Helly.Space) :=
  propLogic7 _ _ _ fact473 fact479 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition481 : Nonempty TopologyByExample.Helly.Space := by
  have h984 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h984
private theorem fact482 : ¬(PrespectralSpace (sp56)) :=
  have _h985 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h986 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic28 _ _ _ fact480 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact483 : ¬(PrespectralSpace (sp11)) :=
  propLogic28 _ _ _ fact482 («conditional_rule.sum-compact-open-basis» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact484 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  have _h991 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h992 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic83 _ _ _ _ _ Shared03.fact432 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact485 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic28 _ _ _ fact484 («conditional_rule.sum-coherent» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact486 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  have _h997 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h998 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact453 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact487 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic28 _ _ _ fact486 («conditional_rule.sum-noetherian» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact488 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic24 _ _ _ Shared00.fact596 («conditional_rule.sum-zero-dimensional» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact489 : ¬(Finite (sp11)) :=
  propLogic24 _ _ _ Shared03.fact530 («conditional_rule.sum-finite» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact490 : ¬(Countable (sp56)) :=
  have _h1007 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h1008 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact435 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact491 : ¬(Countable (sp11)) :=
  propLogic28 _ _ _ fact490 («conditional_rule.sum-countable» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact492 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
private theorem fact493 : FirstCountableTopology (sp56) :=
  propLogic39 _ _ _ fact492 Shared03.fact448 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact494 : FirstCountableTopology (sp11) :=
  propLogic29 _ _ _ fact493 Shared03.fact538 («conditional_rule.sum-first-countable» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact495 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
private theorem fact496 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic2 _ _ fact495 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
private theorem fact497 : ¬(SecondCountableTopology (sp56)) :=
  have _h1019 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic14 _ _ fact496 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact498 : ¬(SecondCountableTopology (sp11)) :=
  propLogic28 _ _ _ fact497 («conditional_rule.sum-second-countable» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact499 : ¬(BaireSpace (sp11)) :=
  propLogic24 _ _ _ Shared00.fact551 («conditional_rule.sum-baire» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact500 : T0Space TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact452 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
private theorem fact501 : T0Space (sp56) :=
  propLogic39 _ _ _ fact500 Shared03.fact470 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact502 : T0Space (sp11) :=
  propLogic29 _ _ _ fact501 Shared03.fact566 («conditional_rule.sum-t0» (X := (sp56)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact503 : TopologyByExample.TDSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact452 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Helly.Space)))
private theorem fact504 : TopologyByExample.TDSpace (sp33) :=
  propLogic30 _ _ _ fact503 Shared02.fact805 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact505 : ¬(T1Space (sp33)) :=
  propLogic25 _ _ _ Shared02.fact808 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact506 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic25 _ _ _ Shared02.fact795 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact507 : ¬(T2Space (sp33)) :=
  propLogic25 _ _ _ Shared02.fact810 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact508 : TopologyByExample.DSpace (sp33) :=
  propLogic30 _ _ _ fact453 Shared02.fact790 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact509 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic25 _ _ _ Shared02.fact811 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact510 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic25 _ _ _ Shared02.fact802 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact511 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
private theorem fact512 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact511 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
private theorem fact513 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact495 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
private theorem fact514 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic45 _ _ _ fact512 fact513 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
private theorem fact515 : ¬(AlexandrovDiscrete TopologyByExample.Helly.Space) :=
  propLogic5 _ _ _ fact452 fact514 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Helly.Space)))
private theorem fact516 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic21 _ _ _ fact515 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact517 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space) :=
  propLogic9 _ _ _ fact503 fact515 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
private theorem fact518 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic21 _ _ _ fact517 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact519 : ¬(TopologyByExample.CSpace TopologyByExample.Helly.Space) :=
  propLogic9 _ _ _ fact503 fact515 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
private theorem fact520 : ¬(TopologyByExample.BSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact519 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Helly.Space)))
private theorem fact521 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic21 _ _ _ fact520 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact522 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic21 _ _ _ fact519 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact523 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic30 _ _ _ fact466 Shared02.fact786 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact524 : CompactSpace (sp33) :=
  propLogic30 _ _ _ fact462 Shared02.fact782 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact525 : LocallyCompactSpace (sp33) :=
  propLogic30 _ _ _ fact465 Shared02.fact796 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact526 : ¬(PrespectralSpace (sp33)) :=
  propLogic21 _ _ _ fact480 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact527 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic25 _ _ _ Shared02.fact779 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact528 : TopologyByExample.SoberSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact451 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Helly.Space)))
private theorem fact529 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space) :=
  propLogic96 _ _ _ _ fact528 fact492 fact513 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)))
private theorem fact530 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic21 _ _ _ fact529 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact531 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic21 _ _ _ fact479 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact532 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact496 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
private theorem fact533 : ¬(Finite (sp33)) :=
  propLogic21 _ _ _ fact532 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact534 : ¬(Countable (sp33)) :=
  propLogic21 _ _ _ fact513 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact535 : FirstCountableTopology (sp33) :=
  propLogic30 _ _ _ fact492 Shared02.fact793 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact536 : ¬(SecondCountableTopology (sp33)) :=
  propLogic21 _ _ _ fact496 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact537 : ¬(BaireSpace (sp33)) :=
  propLogic25 _ _ _ Shared02.fact776 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact538 : T0Space (sp33) :=
  propLogic30 _ _ _ fact500 Shared02.fact806 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact539 : TopologyByExample.TDSpace (sp40) :=
  propLogic30 _ _ _ fact503 Shared03.fact467 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact540 : T1Space (sp40) :=
  propLogic30 _ _ _ fact452 Shared03.fact833 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact541 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic25 _ _ _ Shared03.fact831 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact542 : ¬(T2Space (sp40)) :=
  propLogic25 _ _ _ Shared03.fact835 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact543 : TopologyByExample.DSpace (sp40) :=
  propLogic30 _ _ _ fact453 Shared03.fact440 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact544 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic25 _ _ _ Shared03.fact475 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact545 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic25 _ _ _ Shared03.fact463 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact546 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic21 _ _ _ fact515 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact547 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic21 _ _ _ fact517 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact548 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic21 _ _ _ fact520 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact549 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic21 _ _ _ fact519 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact550 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic30 _ _ _ fact466 Shared03.fact829 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact551 : CompactSpace (sp40) :=
  propLogic30 _ _ _ fact462 Shared03.fact820 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact552 : LocallyCompactSpace (sp40) :=
  propLogic30 _ _ _ fact465 Shared03.fact832 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact553 : ¬(PrespectralSpace (sp40)) :=
  propLogic21 _ _ _ fact480 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact554 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic25 _ _ _ Shared03.fact433 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact555 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic21 _ _ _ fact529 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact556 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic21 _ _ _ fact479 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact557 : ¬(Finite (sp40)) :=
  propLogic21 _ _ _ fact532 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact558 : ¬(Countable (sp40)) :=
  propLogic21 _ _ _ fact513 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact559 : FirstCountableTopology (sp40) :=
  propLogic30 _ _ _ fact492 Shared03.fact449 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact560 : ¬(SecondCountableTopology (sp40)) :=
  propLogic21 _ _ _ fact496 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact561 : ¬(BaireSpace (sp40)) :=
  propLogic25 _ _ _ Shared03.fact428 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact562 : T0Space (sp40) :=
  propLogic30 _ _ _ fact500 Shared03.fact471 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact563 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic32 _ _ _ Shared02.fact1043 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact564 : ¬(T1Space (sp63)) :=
  propLogic32 _ _ _ Shared02.fact1044 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact565 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic32 _ _ _ Shared02.fact1041 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact566 : ¬(T2Space (sp63)) :=
  propLogic32 _ _ _ Shared02.fact1045 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact567 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic32 _ _ _ Shared03.fact577 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact568 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic32 _ _ _ Shared03.fact604 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact569 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic32 _ _ _ Shared03.fact605 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact570 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic23 _ _ _ fact186 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact571 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic23 _ _ _ fact194 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact572 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic23 _ _ _ fact202 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact573 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic23 _ _ _ fact206 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact574 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic23 _ _ _ fact209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact575 : ¬(CompactSpace (sp63)) :=
  propLogic23 _ _ _ fact212 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact576 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic23 _ _ _ fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact577 : ¬(PrespectralSpace (sp63)) :=
  propLogic23 _ _ _ fact201 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact578 : TopologyByExample.CoherentSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact579 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic67 _ _ _ fact578 Shared03.fact1040 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact580 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic23 _ _ _ fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact581 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic23 _ _ _ fact200 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact582 : ¬(Finite (sp63)) :=
  propLogic23 _ _ _ fact220 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact583 : ¬(Countable (sp63)) :=
  propLogic23 _ _ _ fact224 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact584 : FirstCountableTopology (sp63) :=
  propLogic67 _ _ _ fact226 Shared03.fact581 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact585 : ¬(SecondCountableTopology (sp63)) :=
  propLogic23 _ _ _ fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact586 : ¬(BaireSpace (sp63)) :=
  propLogic32 _ _ _ Shared02.fact1035 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact587 : T0Space (sp63) :=
  propLogic67 _ _ _ fact234 Shared03.fact603 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact588 : TopologyByExample.TDSpace (sp64) :=
  propLogic67 _ _ _ fact193 Shared03.fact860 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact589 : ¬(T1Space (sp64)) :=
  propLogic32 _ _ _ Shared03.fact863 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact590 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic32 _ _ _ Shared02.fact982 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact591 : ¬(T2Space (sp64)) :=
  propLogic32 _ _ _ Shared02.fact994 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact592 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic32 _ _ _ Shared03.fact104 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact593 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic32 _ _ _ Shared03.fact1157 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact594 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic32 _ _ _ Shared03.fact1158 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact595 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic23 _ _ _ fact186 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact596 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic23 _ _ _ fact194 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact597 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic23 _ _ _ fact202 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact598 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic23 _ _ _ fact206 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact599 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic23 _ _ _ fact209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact600 : ¬(CompactSpace (sp64)) :=
  propLogic23 _ _ _ fact212 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact601 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic23 _ _ _ fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact602 : ¬(PrespectralSpace (sp64)) :=
  propLogic23 _ _ _ fact201 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact603 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic67 _ _ _ fact578 Shared03.fact1172 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact604 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic23 _ _ _ fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact605 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic23 _ _ _ fact200 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact606 : ¬(Finite (sp64)) :=
  propLogic23 _ _ _ fact220 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact607 : ¬(Countable (sp64)) :=
  propLogic23 _ _ _ fact224 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact608 : FirstCountableTopology (sp64) :=
  propLogic67 _ _ _ fact226 Shared03.fact1145 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact609 : ¬(SecondCountableTopology (sp64)) :=
  propLogic23 _ _ _ fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact610 : ¬(BaireSpace (sp64)) :=
  propLogic32 _ _ _ Shared03.fact839 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact611 : T0Space (sp64) :=
  propLogic67 _ _ _ fact234 Shared03.fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact612 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic25 _ _ _ Shared03.fact560 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact613 : ¬(T1Space (sp47)) :=
  propLogic25 _ _ _ Shared00.fact590 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact614 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic25 _ _ _ Shared00.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact615 : ¬(T2Space (sp47)) :=
  propLogic25 _ _ _ Shared00.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact616 : TopologyByExample.DSpace (sp47) :=
  propLogic30 _ _ _ fact264 Shared03.fact524 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact617 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic25 _ _ _ Shared03.fact569 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact618 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic25 _ _ _ Shared03.fact557 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact619 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic21 _ _ _ fact186 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact620 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic21 _ _ _ fact194 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact621 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic21 _ _ _ fact202 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact622 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic21 _ _ _ fact206 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact623 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic21 _ _ _ fact209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact624 : ¬(CompactSpace (sp47)) :=
  propLogic21 _ _ _ fact212 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact625 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic21 _ _ _ fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact626 : ¬(PrespectralSpace (sp47)) :=
  propLogic21 _ _ _ fact201 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact627 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic30 _ _ _ fact578 Shared00.fact556 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact628 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic21 _ _ _ fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact629 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic21 _ _ _ fact200 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact630 : ¬(Finite (sp47)) :=
  propLogic21 _ _ _ fact220 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact631 : ¬(Countable (sp47)) :=
  propLogic21 _ _ _ fact224 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact632 : FirstCountableTopology (sp47) :=
  propLogic30 _ _ _ fact226 Shared03.fact538 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact633 : ¬(SecondCountableTopology (sp47)) :=
  propLogic21 _ _ _ fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact634 : ¬(BaireSpace (sp47)) :=
  propLogic25 _ _ _ Shared00.fact551 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact635 : T0Space (sp47) :=
  propLogic30 _ _ _ fact234 Shared03.fact566 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact636 : TopologyByExample.TDSpace (sp51) :=
  propLogic67 _ _ _ fact193 Shared02.fact494 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact637 : ¬(T1Space (sp51)) :=
  propLogic32 _ _ _ Shared02.fact497 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact638 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic32 _ _ _ Shared02.fact487 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact639 : ¬(T2Space (sp51)) :=
  propLogic32 _ _ _ Shared02.fact498 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact640 : TopologyByExample.DSpace (sp51) :=
  propLogic67 _ _ _ fact264 Shared02.fact479 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact641 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic32 _ _ _ Shared02.fact499 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact642 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic32 _ _ _ Shared02.fact493 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact643 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic23 _ _ _ fact186 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact644 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic23 _ _ _ fact194 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact645 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic23 _ _ _ fact202 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact646 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic23 _ _ _ fact206 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact647 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic23 _ _ _ fact209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact648 : ¬(CompactSpace (sp51)) :=
  propLogic23 _ _ _ fact212 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact649 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic23 _ _ _ fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact650 : ¬(PrespectralSpace (sp51)) :=
  propLogic23 _ _ _ fact201 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact651 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic67 _ _ _ fact578 Shared02.fact472 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact652 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic23 _ _ _ fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact653 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic23 _ _ _ fact200 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact654 : ¬(Finite (sp51)) :=
  propLogic23 _ _ _ fact220 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact655 : ¬(Countable (sp51)) :=
  propLogic23 _ _ _ fact224 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact656 : FirstCountableTopology (sp51) :=
  propLogic67 _ _ _ fact226 Shared02.fact486 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact657 : ¬(SecondCountableTopology (sp51)) :=
  propLogic23 _ _ _ fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact658 : ¬(BaireSpace (sp51)) :=
  propLogic32 _ _ _ Shared02.fact468 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact659 : T0Space (sp51) :=
  propLogic67 _ _ _ fact234 Shared02.fact496 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact660 : TopologyByExample.TDSpace (sp68) :=
  propLogic29 _ _ _ fact193 Shared03.fact465 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact661 : T1Space (sp68) :=
  propLogic29 _ _ _ fact192 Shared03.fact424 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact662 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic24 _ _ _ Shared02.fact794 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact663 : ¬(T2Space (sp68)) :=
  propLogic24 _ _ _ Shared02.fact809 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact664 : TopologyByExample.DSpace (sp68) :=
  propLogic29 _ _ _ fact264 Shared03.fact438 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact665 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic24 _ _ _ Shared03.fact461 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact666 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic24 _ _ _ Shared03.fact462 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact667 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic24 _ _ _ Shared03.fact481 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact668 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic24 _ _ _ Shared03.fact549 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact669 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic24 _ _ _ Shared03.fact486 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact670 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic24 _ _ _ Shared03.fact485 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact671 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic28 _ _ _ fact209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact672 : ¬(CompactSpace (sp68)) :=
  propLogic28 _ _ _ fact212 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact673 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic28 _ _ _ fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact674 : ¬(PrespectralSpace (sp68)) :=
  propLogic28 _ _ _ fact201 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact675 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic29 _ _ _ fact578 Shared03.fact1196 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact676 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic28 _ _ _ fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact677 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic24 _ _ _ Shared02.fact813 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact678 : ¬(Finite (sp68)) :=
  propLogic24 _ _ _ Shared03.fact529 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact679 : ¬(Countable (sp68)) :=
  propLogic28 _ _ _ fact224 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact680 : FirstCountableTopology (sp68) :=
  propLogic29 _ _ _ fact226 Shared03.fact446 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact681 : ¬(SecondCountableTopology (sp68)) :=
  propLogic28 _ _ _ fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact682 : ¬(BaireSpace (sp68)) :=
  propLogic24 _ _ _ Shared03.fact427 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact683 : T0Space (sp68) :=
  propLogic29 _ _ _ fact234 Shared03.fact469 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact684 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic26 _ _ fact563 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition685 : Nonempty (sp63) := by
  have h1394 : Nonempty TopologyByExample.HalfDisc := condition273
  let : Nonempty TopologyByExample.HalfDisc := h1394
  have h1393 : Nonempty (sp63) := inferInstance
  exact h1393
private theorem fact686 : ¬(T1Space (sp41)) :=
  have _h1395 : Nonempty (sp63) := condition685
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact687 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h1398 : Nonempty (sp63) := condition685
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact688 : ¬(T2Space (sp41)) :=
  have _h1401 : Nonempty (sp63) := condition685
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact689 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic26 _ _ fact567 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact690 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic26 _ _ fact568 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact691 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic26 _ _ fact569 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact692 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic26 _ _ fact570 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact693 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic26 _ _ fact571 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact694 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic26 _ _ fact572 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact695 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic26 _ _ fact573 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact696 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic26 _ _ fact574 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact697 : CompactSpace (sp41) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact698 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic26 _ _ fact576 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact699 : ¬(PrespectralSpace (sp41)) :=
  propLogic26 _ _ fact577 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact700 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic31 _ _ fact579 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact701 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic26 _ _ fact580 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact702 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h1430 : Nonempty (sp63) := condition685
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact703 : ¬(Finite (sp41)) :=
  propLogic26 _ _ fact582 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact704 : ¬(Countable (sp41)) :=
  propLogic26 _ _ fact583 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact705 : FirstCountableTopology (sp41) :=
  propLogic31 _ _ fact584 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact706 : ¬(SecondCountableTopology (sp41)) :=
  propLogic26 _ _ fact585 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact707 : ¬(BaireSpace (sp41)) :=
  propLogic26 _ _ fact586 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact708 : T0Space (sp41) :=
  propLogic31 _ _ fact587 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact709 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic26 _ _ fact612 («conditional_rule.open-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition710 : Nonempty (sp47) := by
  have h1448 : Nonempty TopologyByExample.HalfDisc := condition273
  let : Nonempty TopologyByExample.HalfDisc := h1448
  have h1447 : Nonempty (sp47) := inferInstance
  exact h1447
private theorem fact711 : ¬(T1Space (sp26)) :=
  have _h1449 : Nonempty (sp47) := condition710
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact712 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h1452 : Nonempty (sp47) := condition710
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact713 : ¬(T2Space (sp26)) :=
  have _h1455 : Nonempty (sp47) := condition710
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact714 : TopologyByExample.DSpace (sp26) :=
  propLogic31 _ _ fact616 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact715 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic26 _ _ fact617 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact716 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic26 _ _ fact618 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact717 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic26 _ _ fact619 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact718 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic26 _ _ fact620 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact719 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic26 _ _ fact621 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact720 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic26 _ _ fact622 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact721 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic26 _ _ fact623 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact722 : CompactSpace (sp26) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact723 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic26 _ _ fact625 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact724 : ¬(PrespectralSpace (sp26)) :=
  propLogic26 _ _ fact626 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact725 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic31 _ _ fact627 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact726 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic26 _ _ fact628 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact727 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h1484 : Nonempty (sp47) := condition710
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact728 : ¬(Finite (sp26)) :=
  propLogic26 _ _ fact630 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact729 : ¬(Countable (sp26)) :=
  propLogic26 _ _ fact631 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact730 : FirstCountableTopology (sp26) :=
  propLogic31 _ _ fact632 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact731 : ¬(SecondCountableTopology (sp26)) :=
  propLogic26 _ _ fact633 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact732 : ¬(BaireSpace (sp26)) :=
  propLogic26 _ _ fact634 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact733 : T0Space (sp26) :=
  propLogic31 _ _ fact635 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact734 : TopologyByExample.TDSpace (sp52) :=
  propLogic31 _ _ fact660 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition735 : Nonempty (sp68) := by
  have h1502 : Nonempty TopologyByExample.HalfDisc := condition273
  let : Nonempty TopologyByExample.HalfDisc := h1502
  have h1501 : Nonempty (sp68) := inferInstance
  exact h1501
private theorem fact736 : ¬(T1Space (sp52)) :=
  have _h1503 : Nonempty (sp68) := condition735
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact737 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1506 : Nonempty (sp68) := condition735
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact738 : ¬(T2Space (sp52)) :=
  have _h1509 : Nonempty (sp68) := condition735
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact739 : TopologyByExample.DSpace (sp52) :=
  propLogic31 _ _ fact664 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact740 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic26 _ _ fact665 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact741 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic26 _ _ fact666 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact742 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic26 _ _ fact667 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact743 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic26 _ _ fact668 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact744 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic26 _ _ fact669 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact745 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic26 _ _ fact670 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact746 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic26 _ _ fact671 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact747 : CompactSpace (sp52) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact748 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic26 _ _ fact673 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact749 : ¬(PrespectralSpace (sp52)) :=
  propLogic26 _ _ fact674 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact750 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic31 _ _ fact675 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact751 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic26 _ _ fact676 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact752 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1538 : Nonempty (sp68) := condition735
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact753 : ¬(Finite (sp52)) :=
  propLogic26 _ _ fact678 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact754 : ¬(Countable (sp52)) :=
  propLogic26 _ _ fact679 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact755 : FirstCountableTopology (sp52) :=
  propLogic31 _ _ fact680 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact756 : ¬(SecondCountableTopology (sp52)) :=
  propLogic26 _ _ fact681 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact757 : ¬(BaireSpace (sp52)) :=
  propLogic26 _ _ fact682 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact758 : T0Space (sp52) :=
  propLogic31 _ _ fact683 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact759 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic25 _ _ _ Shared03.fact560 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact760 : ¬(T1Space (sp45)) :=
  propLogic25 _ _ _ Shared00.fact590 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact761 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic25 _ _ _ Shared00.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact762 : ¬(T2Space (sp45)) :=
  propLogic25 _ _ _ Shared00.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact763 : TopologyByExample.DSpace (sp45) :=
  propLogic30 _ _ _ fact453 Shared03.fact524 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact764 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic25 _ _ _ Shared03.fact569 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact765 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic25 _ _ _ Shared03.fact557 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact766 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic21 _ _ _ fact515 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact767 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic21 _ _ _ fact517 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact768 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic21 _ _ _ fact520 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact769 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic21 _ _ _ fact519 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact770 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic30 _ _ _ fact466 Shared00.fact565 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact771 : CompactSpace (sp45) :=
  propLogic30 _ _ _ fact462 Shared00.fact559 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact772 : LocallyCompactSpace (sp45) :=
  propLogic30 _ _ _ fact465 Shared00.fact580 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact773 : ¬(PrespectralSpace (sp45)) :=
  propLogic21 _ _ _ fact480 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact774 : TopologyByExample.CoherentSpace TopologyByExample.Helly.Space :=
  propLogic0 _ _ fact473 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Helly.Space)))
private theorem fact775 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic30 _ _ _ fact774 Shared00.fact556 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact776 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic21 _ _ _ fact529 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact777 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic21 _ _ _ fact479 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact778 : ¬(Finite (sp45)) :=
  propLogic21 _ _ _ fact532 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact779 : ¬(Countable (sp45)) :=
  propLogic21 _ _ _ fact513 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact780 : FirstCountableTopology (sp45) :=
  propLogic30 _ _ _ fact492 Shared03.fact538 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact781 : ¬(SecondCountableTopology (sp45)) :=
  propLogic21 _ _ _ fact496 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : ¬(BaireSpace (sp45)) :=
  propLogic25 _ _ _ Shared00.fact551 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact783 : T0Space (sp45) :=
  propLogic30 _ _ _ fact500 Shared03.fact566 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : TopologyByExample.TDSpace (sp67) :=
  propLogic29 _ _ _ fact503 Shared03.fact465 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact785 : T1Space (sp67) :=
  propLogic29 _ _ _ fact452 Shared03.fact424 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact786 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic24 _ _ _ Shared02.fact794 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact787 : ¬(T2Space (sp67)) :=
  propLogic24 _ _ _ Shared02.fact809 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact788 : TopologyByExample.DSpace (sp67) :=
  propLogic29 _ _ _ fact453 Shared03.fact438 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact789 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic24 _ _ _ Shared03.fact461 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact790 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic24 _ _ _ Shared03.fact462 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact791 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic24 _ _ _ Shared03.fact481 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact792 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic24 _ _ _ Shared03.fact549 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact793 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic24 _ _ _ Shared03.fact486 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact794 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic24 _ _ _ Shared03.fact485 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact795 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic29 _ _ _ fact466 Shared03.fact826 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact796 : CompactSpace (sp67) :=
  propLogic29 _ _ _ fact462 Shared03.fact818 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact797 : LocallyCompactSpace (sp67) :=
  propLogic29 _ _ _ fact465 Shared03.fact825 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact798 : ¬(PrespectralSpace (sp67)) :=
  propLogic28 _ _ _ fact480 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact799 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic29 _ _ _ fact774 Shared03.fact1196 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact800 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic28 _ _ _ fact529 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact801 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic24 _ _ _ Shared02.fact813 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact802 : ¬(Finite (sp67)) :=
  propLogic24 _ _ _ Shared03.fact529 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact803 : ¬(Countable (sp67)) :=
  propLogic28 _ _ _ fact513 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact804 : FirstCountableTopology (sp67) :=
  propLogic29 _ _ _ fact492 Shared03.fact446 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact805 : ¬(SecondCountableTopology (sp67)) :=
  propLogic28 _ _ _ fact496 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact806 : ¬(BaireSpace (sp67)) :=
  propLogic24 _ _ _ Shared03.fact427 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact807 : T0Space (sp67) :=
  propLogic29 _ _ _ fact500 Shared03.fact469 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact808 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic26 _ _ Shared03.fact212 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition809 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h1653 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h1653
private theorem fact810 : ¬(T1Space (sp61)) :=
  have _h1654 : Nonempty TopologyByExample.HofmannLawsonSpace := condition809
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact811 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1657 : Nonempty TopologyByExample.HofmannLawsonSpace := condition809
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact812 : ¬(T2Space (sp61)) :=
  have _h1660 : Nonempty TopologyByExample.HofmannLawsonSpace := condition809
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact813 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic26 _ _ Shared03.fact204 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact814 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic26 _ _ Shared03.fact207 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact815 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic26 _ _ Shared03.fact211 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact816 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic26 _ _ Shared03.fact195 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact817 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic26 _ _ Shared03.fact210 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact818 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic26 _ _ Shared03.fact198 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact819 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic26 _ _ Shared03.fact197 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact820 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic31 _ _ Shared03.fact203 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact821 : CompactSpace (sp61) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact822 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic26 _ _ Shared03.fact196 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact823 : ¬(PrespectralSpace (sp61)) :=
  propLogic26 _ _ Shared03.fact202 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact824 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic31 _ _ Shared03.fact200 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact825 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic26 _ _ Shared03.fact209 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact826 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1689 : Nonempty TopologyByExample.HofmannLawsonSpace := condition809
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact827 : ¬(Finite (sp61)) :=
  propLogic26 _ _ Shared03.fact205 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact828 : ¬(Countable (sp61)) :=
  propLogic26 _ _ Shared03.fact194 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact829 : FirstCountableTopology (sp61) :=
  propLogic31 _ _ Shared03.fact206 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact830 : SecondCountableTopology (sp61) :=
  propLogic31 _ _ Shared03.fact193 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact831 : ¬(BaireSpace (sp61)) :=
  propLogic26 _ _ Shared03.fact199 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact832 : T0Space (sp61) :=
  propLogic31 _ _ Shared03.fact192 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact833 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact834 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact833 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact835 : TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact834 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact836 : TopologyByExample.TDSpace (sp49) :=
  propLogic8 _ _ _ fact835 Shared03.fact315 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition837 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h1710 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h1710
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition838 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1712 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1712
private theorem fact839 : ¬(T1Space (sp49)) :=
  have _h1711 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  have _h1713 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic32 _ _ _ Shared03.fact316 («conditional_rule.product-t1» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact840 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h1716 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  have _h1717 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic65 _ _ _ Shared03.fact310 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact841 : ¬(T2Space (sp49)) :=
  have _h1720 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  have _h1721 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic32 _ _ _ Shared03.fact317 («conditional_rule.product-t2» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact842 : TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact834 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact843 : TopologyByExample.DSpace (sp49) :=
  propLogic8 _ _ _ fact842 Shared03.fact307 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact844 : TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact833 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact845 : TopologyByExample.SoberSpace (sp49) :=
  propLogic8 _ _ _ fact844 Shared03.fact313 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact846 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic3 _ _ fact845 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact847 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
private theorem fact848 : ¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact847 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact849 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h1736 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  have _h1737 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact848 («conditional_rule.product-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact850 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic9 _ _ _ fact835 fact848 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact851 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h1742 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  have _h1743 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic33 _ _ _ _ _ fact850 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact852 : ¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic9 _ _ _ fact835 fact848 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact853 : ¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact852 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact854 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h1750 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  have _h1751 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact853 («conditional_rule.product-b-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact855 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h1754 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  have _h1755 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact852 («conditional_rule.product-c-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact856 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact857 : TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact856 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact858 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic8 _ _ _ fact857 Shared03.fact305 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact859 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
private theorem fact860 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact859 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact861 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact860 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact862 : ¬(CompactSpace (sp49)) :=
  have _h1766 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  have _h1767 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact861 («conditional_rule.product-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact863 : LocallyCompactSpace (sp49) :=
  propLogic8 _ _ _ fact856 Shared03.fact304 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact864 : TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact833 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact865 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact866 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
private theorem fact867 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact866 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact868 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic40 _ _ _ fact865 fact867 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact869 : ¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic7 _ _ _ fact864 fact868 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact870 : ¬(PrespectralSpace (sp49)) :=
  have _h1780 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  have _h1781 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact869 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact871 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h1784 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  have _h1785 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic27 _ _ _ _ _ Shared03.fact301 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact872 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact861 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact873 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h1790 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  have _h1791 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact872 («conditional_rule.product-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact874 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h1794 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  have _h1795 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact868 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact875 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ fact847 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact876 : ¬(Finite TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact875 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact877 : ¬(Finite (sp49)) :=
  have _h1802 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  have _h1803 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact876 («conditional_rule.product-finite» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact878 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
private theorem fact879 : ¬(Countable TopologyByExample.GillmanJerisonLambda) :=
  propLogic35 _ _ _ fact834 fact878 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact880 : ¬(Countable (sp49)) :=
  have _h1808 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  have _h1809 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact879 («conditional_rule.product-countable» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact881 : ¬(FirstCountableTopology (sp49)) :=
  have _h1812 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic14 _ _ fact847 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact882 : ¬(SecondCountableTopology (sp49)) :=
  have _h1815 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic14 _ _ fact875 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact883 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact856 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact884 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic8 _ _ _ fact833 fact883 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact885 : BaireSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic8 _ _ _ fact884 fact883 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact886 : BaireSpace (sp49) :=
  have _h1824 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  have _h1825 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic56 _ _ _ _ _ _ _ fact885 Shared03.fact304 Shared03.fact319 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact887 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact834 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact888 : T0Space (sp49) :=
  propLogic8 _ _ _ fact887 Shared03.fact314 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact889 : TopologyByExample.TDSpace (sp57) :=
  propLogic17 _ _ fact835 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact890 : ¬(T1Space (sp57)) :=
  have _h1834 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact891 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h1837 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact892 : ¬(T2Space (sp57)) :=
  have _h1840 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact893 : TopologyByExample.DSpace (sp57) :=
  propLogic17 _ _ fact842 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact894 : TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact864 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact895 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic17 _ _ fact894 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact896 : TopologyByExample.SoberSpace (sp57) :=
  propLogic17 _ _ fact844 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact897 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic14 _ _ fact848 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact898 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic98 _ _ _ fact850 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact899 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic15 _ _ fact853 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact900 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic15 _ _ fact852 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact901 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic17 _ _ fact857 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact902 : ¬(CompactSpace (sp57)) :=
  propLogic15 _ _ fact861 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact903 : LocallyCompactSpace (sp57) :=
  propLogic17 _ _ fact856 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact904 : ¬(PrespectralSpace (sp57)) :=
  propLogic15 _ _ fact869 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact905 : TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic0 _ _ fact864 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact906 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic17 _ _ fact905 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact907 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic15 _ _ fact872 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact908 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h1873 : Nonempty TopologyByExample.GillmanJerisonLambda := condition837
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact909 : ¬(Finite (sp57)) :=
  propLogic15 _ _ fact876 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact910 : ¬(Countable (sp57)) :=
  propLogic15 _ _ fact879 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact911 : ¬(FirstCountableTopology (sp57)) :=
  propLogic15 _ _ fact847 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact912 : ¬(SecondCountableTopology (sp57)) :=
  propLogic15 _ _ fact875 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact913 : BaireSpace (sp57) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact914 : T0Space (sp57) :=
  propLogic17 _ _ fact887 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact915 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic26 _ _ fact174 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact916 : ¬(T1Space (sp9)) :=
  have _h1890 : Nonempty (sp29) := condition347
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact917 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h1893 : Nonempty (sp29) := condition347
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact918 : ¬(T2Space (sp9)) :=
  have _h1896 : Nonempty (sp29) := condition347
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact919 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic26 _ _ fact178 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact920 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic26 _ _ fact179 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact921 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic26 _ _ fact180 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact922 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic22 _ _ fact187 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact923 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic34 _ _ _ fact195 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact924 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic26 _ _ fact203 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact925 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic26 _ _ fact207 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact926 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic26 _ _ fact210 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact927 : ¬(CompactSpace (sp9)) :=
  propLogic26 _ _ fact213 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact928 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic26 _ _ fact214 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact929 : ¬(PrespectralSpace (sp9)) :=
  propLogic26 _ _ fact215 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact930 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic26 _ _ fact216 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact931 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic26 _ _ fact218 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact932 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1925 : Nonempty (sp29) := condition347
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact933 : ¬(Finite (sp9)) :=
  propLogic26 _ _ fact221 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact934 : ¬(Countable (sp9)) :=
  propLogic26 _ _ fact225 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact935 : FirstCountableTopology (sp9) :=
  propLogic31 _ _ fact227 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact936 : ¬(SecondCountableTopology (sp9)) :=
  propLogic26 _ _ fact232 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact937 : BaireSpace (sp9) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact938 : T0Space (sp9) :=
  propLogic31 _ _ fact235 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact939 : TopologyByExample.TDSpace (sp25) :=
  propLogic30 _ _ _ fact193 Shared02.fact687 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact940 : ¬(T1Space (sp25)) :=
  propLogic25 _ _ _ Shared02.fact691 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact941 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic25 _ _ _ Shared02.fact672 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact942 : ¬(T2Space (sp25)) :=
  propLogic25 _ _ _ Shared02.fact693 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact943 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic25 _ _ _ Shared02.fact664 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact944 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic25 _ _ _ Shared02.fact694 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact945 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic25 _ _ _ Shared02.fact684 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact946 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic21 _ _ _ fact186 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact947 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic21 _ _ _ fact194 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact948 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic21 _ _ _ fact202 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact949 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic21 _ _ _ fact206 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact950 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic21 _ _ _ fact209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact951 : ¬(CompactSpace (sp25)) :=
  propLogic21 _ _ _ fact212 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact952 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic21 _ _ _ fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact953 : ¬(PrespectralSpace (sp25)) :=
  propLogic21 _ _ _ fact201 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact954 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic25 _ _ _ Shared02.fact649 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact955 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic21 _ _ _ fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact956 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic21 _ _ _ fact200 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact957 : ¬(Finite (sp25)) :=
  propLogic21 _ _ _ fact220 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact958 : ¬(Countable (sp25)) :=
  propLogic21 _ _ _ fact224 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact959 : FirstCountableTopology (sp25) :=
  propLogic30 _ _ _ fact226 Shared02.fact670 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact960 : ¬(SecondCountableTopology (sp25)) :=
  propLogic21 _ _ _ fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact961 : BaireSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.baireSpace
private theorem fact962 : BaireSpace (sp25) :=
  propLogic30 _ _ _ fact961 Shared02.fact646 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact963 : T0Space (sp25) :=
  propLogic30 _ _ _ fact234 Shared02.fact689 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact964 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic26 _ _ fact260 («conditional_rule.closed-extension-t-d» (X := (sp12)))
private theorem fact965 : ¬(T1Space (sp3)) :=
  have _h1990 : Nonempty (sp12) := condition398
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp12)))
private theorem fact966 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1993 : Nonempty (sp12) := condition398
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp12)))
private theorem fact967 : ¬(T2Space (sp3)) :=
  have _h1996 : Nonempty (sp12) := condition398
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp12)))
private theorem fact968 : TopologyByExample.DSpace (sp3) :=
  propLogic31 _ _ fact266 («conditional_rule.closed-extension-d-space» (X := (sp12)))
private theorem fact969 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic26 _ _ fact267 («conditional_rule.closed-extension-well-filtered» (X := (sp12)))
private theorem fact970 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic26 _ _ fact268 («conditional_rule.closed-extension-sober» (X := (sp12)))
private theorem fact971 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic22 _ _ fact269 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp12)))
private theorem fact972 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic34 _ _ _ fact270 («conditional_rule.closed-extension-scott» (X := (sp12)))
private theorem fact973 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic26 _ _ fact271 («conditional_rule.closed-extension-b-space» (X := (sp12)))
private theorem fact974 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic26 _ _ fact272 («conditional_rule.closed-extension-c-space» (X := (sp12)))
private theorem fact975 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic26 _ _ fact276 («conditional_rule.closed-extension-core-compact» (X := (sp12)))
private theorem fact976 : ¬(CompactSpace (sp3)) :=
  propLogic26 _ _ fact278 («conditional_rule.closed-extension-compact» (X := (sp12)))
private theorem fact977 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic26 _ _ fact280 («conditional_rule.closed-extension-locally-compact» (X := (sp12)))
private theorem fact978 : ¬(PrespectralSpace (sp3)) :=
  propLogic26 _ _ fact282 («conditional_rule.closed-extension-compact-open-basis» (X := (sp12)))
private theorem fact979 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic26 _ _ fact284 («conditional_rule.closed-extension-coherent» (X := (sp12)))
private theorem fact980 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic26 _ _ fact286 («conditional_rule.closed-extension-noetherian» (X := (sp12)))
private theorem fact981 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2025 : Nonempty (sp12) := condition398
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp12)))
private theorem fact982 : ¬(Finite (sp3)) :=
  propLogic26 _ _ fact288 («conditional_rule.closed-extension-finite» (X := (sp12)))
private theorem fact983 : ¬(Countable (sp3)) :=
  propLogic26 _ _ fact290 («conditional_rule.closed-extension-countable» (X := (sp12)))
private theorem fact984 : FirstCountableTopology (sp3) :=
  propLogic31 _ _ fact292 («conditional_rule.closed-extension-first-countable» (X := (sp12)))
private theorem fact985 : ¬(SecondCountableTopology (sp3)) :=
  propLogic26 _ _ fact294 («conditional_rule.closed-extension-second-countable» (X := (sp12)))
private theorem fact986 : BaireSpace (sp3) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp12)))
private theorem fact987 : T0Space (sp3) :=
  propLogic31 _ _ fact297 («conditional_rule.closed-extension-t0» (X := (sp12)))
private theorem fact988 : TopologyByExample.TDSpace (sp17) :=
  propLogic31 _ _ fact322 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact989 : ¬(T1Space (sp17)) :=
  have _h2042 : Nonempty (sp44) := condition423
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact990 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2045 : Nonempty (sp44) := condition423
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact991 : ¬(T2Space (sp17)) :=
  have _h2048 : Nonempty (sp44) := condition423
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact992 : TopologyByExample.DSpace (sp17) :=
  propLogic31 _ _ fact326 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact993 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic26 _ _ fact327 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact994 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic26 _ _ fact328 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact995 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic22 _ _ fact329 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact996 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic34 _ _ _ fact330 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact997 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic26 _ _ fact331 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact998 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic26 _ _ fact332 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact999 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic26 _ _ fact333 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1000 : ¬(CompactSpace (sp17)) :=
  propLogic26 _ _ fact334 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1001 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic26 _ _ fact335 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1002 : ¬(PrespectralSpace (sp17)) :=
  propLogic26 _ _ fact336 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1003 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic26 _ _ fact337 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1004 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic26 _ _ fact338 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1005 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2077 : Nonempty (sp44) := condition423
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1006 : ¬(Finite (sp17)) :=
  propLogic26 _ _ fact340 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1007 : ¬(Countable (sp17)) :=
  propLogic26 _ _ fact341 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1008 : FirstCountableTopology (sp17) :=
  propLogic31 _ _ fact342 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1009 : ¬(SecondCountableTopology (sp17)) :=
  propLogic26 _ _ fact343 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1010 : BaireSpace (sp17) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1011 : T0Space (sp17) :=
  propLogic31 _ _ fact345 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1012 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact951 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : ¬(T1Space (sp36)) :=
  propLogic24 _ _ _ Shared03.fact954 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1014 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact942 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1015 : ¬(T2Space (sp36)) :=
  propLogic24 _ _ _ Shared03.fact956 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1016 : TopologyByExample.DSpace (sp36) :=
  propLogic29 _ _ _ fact264 Shared03.fact938 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1017 : TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact196 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1018 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic29 _ _ _ fact1017 Shared03.fact957 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1019 : TopologyByExample.SoberSpace (sp36) :=
  propLogic29 _ _ _ fact208 Shared03.fact950 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1020 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic28 _ _ _ fact186 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1021 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic28 _ _ _ fact194 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1022 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic28 _ _ _ fact202 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1023 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic28 _ _ _ fact206 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1024 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic28 _ _ _ fact209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1025 : ¬(CompactSpace (sp36)) :=
  propLogic28 _ _ _ fact212 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1026 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic28 _ _ _ fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1027 : ¬(PrespectralSpace (sp36)) :=
  propLogic28 _ _ _ fact201 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1028 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic24 _ _ _ Shared03.fact930 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1029 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic28 _ _ _ fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1030 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic28 _ _ _ fact200 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1031 : ¬(Finite (sp36)) :=
  propLogic28 _ _ _ fact220 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1032 : ¬(Countable (sp36)) :=
  propLogic28 _ _ _ fact224 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1033 : FirstCountableTopology (sp36) :=
  propLogic29 _ _ _ fact226 Shared03.fact940 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1034 : ¬(SecondCountableTopology (sp36)) :=
  propLogic28 _ _ _ fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1035 : BaireSpace (sp36) :=
  propLogic29 _ _ _ fact961 Shared03.fact925 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1036 : T0Space (sp36) :=
  propLogic29 _ _ _ fact234 Shared03.fact952 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1037 : TopologyByExample.TDSpace (sp55) :=
  propLogic8 _ _ _ fact193 Shared03.fact315 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1038 : ¬(T1Space (sp55)) :=
  have _h2144 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2145 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic32 _ _ _ Shared03.fact316 («conditional_rule.product-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1039 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2148 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2149 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic65 _ _ _ Shared03.fact310 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1040 : ¬(T2Space (sp55)) :=
  have _h2152 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2153 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic32 _ _ _ Shared03.fact317 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1041 : TopologyByExample.DSpace (sp55) :=
  propLogic8 _ _ _ fact264 Shared03.fact307 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1042 : TopologyByExample.SoberSpace (sp55) :=
  propLogic8 _ _ _ fact208 Shared03.fact313 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1043 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic3 _ _ fact1042 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp55)))
private theorem fact1044 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h2162 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2163 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact186 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1045 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h2166 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2167 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic33 _ _ _ _ _ fact194 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1046 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h2170 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2171 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact202 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1047 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h2174 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2175 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact206 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1048 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  have _h2178 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2179 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact209 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1049 : ¬(CompactSpace (sp55)) :=
  have _h2182 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2183 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact212 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1050 : ¬(LocallyCompactSpace (sp55)) :=
  have _h2186 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2187 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic48 _ _ _ fact205 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1051 : ¬(PrespectralSpace (sp55)) :=
  have _h2190 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2191 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact201 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1052 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h2194 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2195 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic27 _ _ _ _ _ Shared03.fact301 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1053 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h2198 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2199 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact217 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1054 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2202 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2203 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact200 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1055 : ¬(Finite (sp55)) :=
  have _h2206 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2207 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact220 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1056 : ¬(Countable (sp55)) :=
  have _h2210 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2211 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact224 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1057 : FirstCountableTopology (sp55) :=
  propLogic8 _ _ _ fact226 Shared03.fact309 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1058 : ¬(SecondCountableTopology (sp55)) :=
  have _h2216 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic14 _ _ fact231 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1059 : BaireSpace (sp55) :=
  have _h2219 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2220 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic56 _ _ _ _ _ _ _ fact961 Shared03.fact304 Shared03.fact319 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1060 : T0Space (sp55) :=
  propLogic8 _ _ _ fact234 Shared03.fact314 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1061 : TopologyByExample.TDSpace (sp58) :=
  propLogic39 _ _ _ fact193 Shared03.fact466 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1062 : T1Space (sp58) :=
  propLogic39 _ _ _ fact192 Shared03.fact411 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1063 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h2229 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2230 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic62 _ _ _ Shared03.fact830 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1064 : ¬(T2Space (sp58)) :=
  have _h2233 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2234 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact834 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1065 : TopologyByExample.SoberSpace (sp58) :=
  propLogic39 _ _ _ fact208 Shared02.fact644 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1066 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic3 _ _ fact1065 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp58)))
private theorem fact1067 : ¬(AlexandrovDiscrete (sp58)) :=
  have _h2241 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2242 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact414 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1068 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  have _h2245 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2246 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic64 _ _ _ _ _ Shared03.fact456 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1069 : ¬(TopologyByExample.BSpace (sp58)) :=
  have _h2249 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2250 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact420 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1070 : ¬(TopologyByExample.CSpace (sp58)) :=
  have _h2253 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2254 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact419 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1071 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h2257 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2258 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact412 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1072 : ¬(Finite (sp58)) :=
  have _h2261 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2262 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact442 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1073 : BaireSpace (sp58) :=
  have _h2265 : Nonempty TopologyByExample.HalfDisc := condition273
  have _h2266 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic66 _ _ _ _ _ _ _ fact961 Shared03.fact827 Shared02.fact645 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1074 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic15 _ _ fact346 («conditional_rule.closed-extension-t-d» (X := (sp10)))
private theorem fact1075 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic15 _ _ fact351 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1076 : ¬(T1Space (sp1)) :=
  propLogic2 _ _ fact1075 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1077 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic15 _ _ fact362 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1078 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic2 _ _ fact1077 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1079 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp10)))
private theorem fact1080 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp10)) :=
  have _h2283 : Nonempty (sp29) := condition347
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp29)))
private theorem fact1081 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic14 _ _ fact1080 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp10)))
private theorem fact1082 : ¬(T2Space (sp1)) :=
  propLogic43 _ _ _ fact1079 fact1081 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1083 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic15 _ _ fact352 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1084 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic15 _ _ fact353 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1085 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic14 _ _ fact354 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1086 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic98 _ _ _ fact355 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1087 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic15 _ _ fact356 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1088 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic15 _ _ fact357 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1089 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic15 _ _ fact358 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1090 : CompactSpace (sp1) :=
  propLogic17 _ _ fact359 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1091 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic15 _ _ fact360 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1092 : ¬(PrespectralSpace (sp1)) :=
  propLogic15 _ _ fact361 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1093 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic15 _ _ fact363 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1094 : PreconnectedSpace (sp1) :=
  propLogic0 _ _ fact1079 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact1095 : ¬(SecondCountableTopology (sp1)) :=
  propLogic15 _ _ fact368 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1096 : ¬(IndiscreteTopology (sp1)) :=
  propLogic1 _ _ fact1095 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp1)))
private theorem fact1097 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic40 _ _ _ fact1094 fact1096 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp1)))
private theorem fact1098 : ¬(Finite (sp1)) :=
  propLogic15 _ _ fact365 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1099 : ¬(Countable (sp1)) :=
  propLogic15 _ _ fact366 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1100 : FirstCountableTopology (sp1) :=
  propLogic17 _ _ fact367 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1101 : BaireSpace (sp1) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1102 : T0Space (sp1) :=
  propLogic17 _ _ fact370 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1103 : TopologyByExample.TDSpace (sp8) :=
  propLogic31 _ _ fact939 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1104 : Nonempty (sp25) := by
  have h2331 : Nonempty TopologyByExample.HalfDisc := condition273
  let : Nonempty TopologyByExample.HalfDisc := h2331
  have h2330 : Nonempty (sp25) := inferInstance
  exact h2330
private theorem fact1105 : ¬(T1Space (sp8)) :=
  have _h2332 : Nonempty (sp25) := condition1104
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact1106 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2335 : Nonempty (sp25) := condition1104
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact1107 : ¬(T2Space (sp8)) :=
  have _h2338 : Nonempty (sp25) := condition1104
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact1108 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic26 _ _ fact943 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact1109 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic26 _ _ fact944 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact1110 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic26 _ _ fact945 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact1111 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic26 _ _ fact946 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact1112 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic26 _ _ fact947 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact1113 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic26 _ _ fact948 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact1114 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic26 _ _ fact949 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact1115 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic26 _ _ fact950 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact1116 : CompactSpace (sp8) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact1117 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic26 _ _ fact952 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact1118 : ¬(PrespectralSpace (sp8)) :=
  propLogic26 _ _ fact953 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact1119 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic26 _ _ fact954 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact1120 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic26 _ _ fact955 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact1121 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2367 : Nonempty (sp25) := condition1104
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1122 : ¬(Finite (sp8)) :=
  propLogic26 _ _ fact957 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact1123 : ¬(Countable (sp8)) :=
  propLogic26 _ _ fact958 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact1124 : FirstCountableTopology (sp8) :=
  propLogic31 _ _ fact959 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact1125 : ¬(SecondCountableTopology (sp8)) :=
  propLogic26 _ _ fact960 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact1126 : BaireSpace (sp8) :=
  propLogic31 _ _ fact962 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact1127 : T0Space (sp8) :=
  propLogic31 _ _ fact963 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact1128 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic15 _ _ fact396 («conditional_rule.closed-extension-t-d» (X := (sp4)))
private theorem fact1129 : ¬(T1Space (sp0)) :=
  propLogic2 _ _ fact1128 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1130 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic15 _ _ fact413 («conditional_rule.closed-extension-coherent» (X := (sp4)))
private theorem fact1131 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic2 _ _ fact1130 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1132 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp4)))
private theorem fact1133 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp4)) :=
  have _h2394 : Nonempty (sp12) := condition398
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp12)))
private theorem fact1134 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic14 _ _ fact1133 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp4)))
private theorem fact1135 : ¬(T2Space (sp0)) :=
  propLogic43 _ _ _ fact1132 fact1134 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1136 : TopologyByExample.DSpace (sp0) :=
  propLogic17 _ _ fact402 («conditional_rule.closed-extension-d-space» (X := (sp4)))
private theorem fact1137 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic15 _ _ fact403 («conditional_rule.closed-extension-well-filtered» (X := (sp4)))
private theorem fact1138 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic15 _ _ fact404 («conditional_rule.closed-extension-sober» (X := (sp4)))
private theorem fact1139 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic14 _ _ fact405 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp4)))
private theorem fact1140 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic98 _ _ _ fact406 («conditional_rule.closed-extension-scott» (X := (sp4)))
private theorem fact1141 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic15 _ _ fact407 («conditional_rule.closed-extension-b-space» (X := (sp4)))
private theorem fact1142 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic15 _ _ fact408 («conditional_rule.closed-extension-c-space» (X := (sp4)))
private theorem fact1143 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic15 _ _ fact409 («conditional_rule.closed-extension-core-compact» (X := (sp4)))
private theorem fact1144 : CompactSpace (sp0) :=
  propLogic17 _ _ fact410 («conditional_rule.closed-extension-compact» (X := (sp4)))
private theorem fact1145 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic15 _ _ fact411 («conditional_rule.closed-extension-locally-compact» (X := (sp4)))
private theorem fact1146 : ¬(PrespectralSpace (sp0)) :=
  propLogic15 _ _ fact412 («conditional_rule.closed-extension-compact-open-basis» (X := (sp4)))
private theorem fact1147 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic15 _ _ fact414 («conditional_rule.closed-extension-noetherian» (X := (sp4)))
private theorem fact1148 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact1132 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact1149 : ¬(SecondCountableTopology (sp0)) :=
  propLogic15 _ _ fact419 («conditional_rule.closed-extension-second-countable» (X := (sp4)))
private theorem fact1150 : ¬(IndiscreteTopology (sp0)) :=
  propLogic1 _ _ fact1149 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp0)))
private theorem fact1151 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic40 _ _ _ fact1148 fact1150 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp0)))
private theorem fact1152 : ¬(Finite (sp0)) :=
  propLogic15 _ _ fact416 («conditional_rule.closed-extension-finite» (X := (sp4)))
private theorem fact1153 : ¬(Countable (sp0)) :=
  propLogic15 _ _ fact417 («conditional_rule.closed-extension-countable» (X := (sp4)))
private theorem fact1154 : FirstCountableTopology (sp0) :=
  propLogic17 _ _ fact418 («conditional_rule.closed-extension-first-countable» (X := (sp4)))
private theorem fact1155 : BaireSpace (sp0) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp4)))
private theorem fact1156 : T0Space (sp0) :=
  propLogic17 _ _ fact421 («conditional_rule.closed-extension-t0» (X := (sp4)))
private theorem fact1157 : TopologyByExample.TDSpace (sp5) :=
  propLogic17 _ _ fact422 («conditional_rule.closed-extension-t-d» (X := (sp22)))
private theorem fact1158 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp22)))
private theorem fact1159 : PreconnectedSpace (sp5) :=
  propLogic0 _ _ fact1158 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp5)))
private theorem fact1160 : TopologyByExample.HasIsolatedPoint (sp5) :=
  propLogic16 _ («conditional_rule.closed-extension-isolated-point» (X := (sp22)))
private theorem fact1161 : PreconnectedSpace (sp22) :=
  propLogic16 _ («conditional_rule.open-extension-connected» (X := (sp44)))
private theorem fact1162 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact198 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact1163 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact1162 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1164 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic40 _ _ _ fact182 fact1163 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
private theorem fact1165 : ¬(TotallyDisconnectedSpace (sp44)) :=
  propLogic21 _ _ _ fact1164 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1166 : ¬(TopologyByExample.HasDispersionPoint (sp22)) :=
  propLogic114 _ _ fact1165 («conditional_rule.open-extension-dispersion-point» (X := (sp44)))
private theorem fact1167 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
private theorem fact1168 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic115 _ _ _ fact1167 fact228 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
private theorem fact1169 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact1168 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
private theorem fact1170 : ¬(CompletelyNormalSpace (sp44)) :=
  propLogic21 _ _ _ fact1169 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1171 : ¬(CompletelyNormalSpace (sp22)) :=
  propLogic26 _ _ fact1170 («conditional_rule.open-extension-completely-normal» (X := (sp44)))
private theorem fact1172 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic116 _ _ _ _ fact424 fact1166 fact1171 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp22)) (h1 := h1) (h3 := h3))
private theorem fact1173 : ¬(TopologyByExample.BiconnectedSpace (sp5)) :=
  propLogic117 _ _ _ fact1161 fact1172 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp22)))
private theorem fact1174 : ¬(Subsingleton (sp5)) :=
  propLogic2 _ _ fact1173 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp5)))
private theorem fact1175 : ¬(T1Space (sp5)) :=
  propLogic49 _ _ _ _ fact1159 fact1160 fact1174 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp5)))
private theorem fact1176 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic15 _ _ fact438 («conditional_rule.closed-extension-coherent» (X := (sp22)))
private theorem fact1177 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic2 _ _ fact1176 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp5)))
private theorem fact1178 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp22)) :=
  have _h2483 : Nonempty (sp44) := condition423
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp44)))
private theorem fact1179 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic14 _ _ fact1178 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp22)))
private theorem fact1180 : ¬(T2Space (sp5)) :=
  propLogic43 _ _ _ fact1158 fact1179 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1181 : TopologyByExample.DSpace (sp5) :=
  propLogic17 _ _ fact427 («conditional_rule.closed-extension-d-space» (X := (sp22)))
private theorem fact1182 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic15 _ _ fact428 («conditional_rule.closed-extension-well-filtered» (X := (sp22)))
private theorem fact1183 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic15 _ _ fact429 («conditional_rule.closed-extension-sober» (X := (sp22)))
private theorem fact1184 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic14 _ _ fact430 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp22)))
private theorem fact1185 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic98 _ _ _ fact431 («conditional_rule.closed-extension-scott» (X := (sp22)))
private theorem fact1186 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic15 _ _ fact432 («conditional_rule.closed-extension-b-space» (X := (sp22)))
private theorem fact1187 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic15 _ _ fact433 («conditional_rule.closed-extension-c-space» (X := (sp22)))
private theorem fact1188 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic15 _ _ fact434 («conditional_rule.closed-extension-core-compact» (X := (sp22)))
private theorem fact1189 : CompactSpace (sp5) :=
  propLogic17 _ _ fact435 («conditional_rule.closed-extension-compact» (X := (sp22)))
private theorem fact1190 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic15 _ _ fact436 («conditional_rule.closed-extension-locally-compact» (X := (sp22)))
private theorem fact1191 : ¬(PrespectralSpace (sp5)) :=
  propLogic15 _ _ fact437 («conditional_rule.closed-extension-compact-open-basis» (X := (sp22)))
private theorem fact1192 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic15 _ _ fact439 («conditional_rule.closed-extension-noetherian» (X := (sp22)))
private theorem fact1193 : ¬(SecondCountableTopology (sp5)) :=
  propLogic15 _ _ fact444 («conditional_rule.closed-extension-second-countable» (X := (sp22)))
private theorem fact1194 : ¬(IndiscreteTopology (sp5)) :=
  propLogic1 _ _ fact1193 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp5)))
private theorem fact1195 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic40 _ _ _ fact1159 fact1194 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp5)))
private theorem fact1196 : ¬(Finite (sp5)) :=
  propLogic15 _ _ fact441 («conditional_rule.closed-extension-finite» (X := (sp22)))
private theorem fact1197 : ¬(Countable (sp5)) :=
  propLogic15 _ _ fact442 («conditional_rule.closed-extension-countable» (X := (sp22)))
private theorem fact1198 : FirstCountableTopology (sp5) :=
  propLogic17 _ _ fact443 («conditional_rule.closed-extension-first-countable» (X := (sp22)))
private theorem fact1199 : BaireSpace (sp5) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp22)))
private theorem fact1200 : T0Space (sp5) :=
  propLogic17 _ _ fact446 («conditional_rule.closed-extension-t0» (X := (sp22)))
private theorem fact1201 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic26 _ _ fact1012 («conditional_rule.open-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1202 : Nonempty (sp36) := by
  have h2531 : Nonempty TopologyByExample.HalfDisc := condition273
  let : Nonempty TopologyByExample.HalfDisc := h2531
  have h2530 : Nonempty (sp36) := inferInstance
  exact h2530
private theorem fact1203 : ¬(T1Space (sp16)) :=
  have _h2532 : Nonempty (sp36) := condition1202
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp36)))
private theorem fact1204 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h2535 : Nonempty (sp36) := condition1202
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp36)))
private theorem fact1205 : ¬(T2Space (sp16)) :=
  have _h2538 : Nonempty (sp36) := condition1202
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp36)))
private theorem fact1206 : TopologyByExample.DSpace (sp16) :=
  propLogic31 _ _ fact1016 («conditional_rule.open-extension-d-space» (X := (sp36)))
private theorem fact1207 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic31 _ _ fact1018 («conditional_rule.open-extension-well-filtered» (X := (sp36)))
private theorem fact1208 : TopologyByExample.SoberSpace (sp16) :=
  propLogic31 _ _ fact1019 («conditional_rule.open-extension-sober» (X := (sp36)))
private theorem fact1209 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic26 _ _ fact1020 («conditional_rule.open-extension-alexandrov» (X := (sp36)))
private theorem fact1210 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic26 _ _ fact1021 («conditional_rule.open-extension-scott» (X := (sp36)))
private theorem fact1211 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic26 _ _ fact1022 («conditional_rule.open-extension-b-space» (X := (sp36)))
private theorem fact1212 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic26 _ _ fact1023 («conditional_rule.open-extension-c-space» (X := (sp36)))
private theorem fact1213 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic26 _ _ fact1024 («conditional_rule.open-extension-core-compact» (X := (sp36)))
private theorem fact1214 : CompactSpace (sp16) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp36)))
private theorem fact1215 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic26 _ _ fact1026 («conditional_rule.open-extension-locally-compact» (X := (sp36)))
private theorem fact1216 : ¬(PrespectralSpace (sp16)) :=
  propLogic26 _ _ fact1027 («conditional_rule.open-extension-compact-open-basis» (X := (sp36)))
private theorem fact1217 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic26 _ _ fact1028 («conditional_rule.open-extension-coherent» (X := (sp36)))
private theorem fact1218 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic26 _ _ fact1029 («conditional_rule.open-extension-noetherian» (X := (sp36)))
private theorem fact1219 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h2567 : Nonempty (sp36) := condition1202
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1220 : ¬(Finite (sp16)) :=
  propLogic26 _ _ fact1031 («conditional_rule.open-extension-finite» (X := (sp36)))
private theorem fact1221 : ¬(Countable (sp16)) :=
  propLogic26 _ _ fact1032 («conditional_rule.open-extension-countable» (X := (sp36)))
private theorem fact1222 : FirstCountableTopology (sp16) :=
  propLogic31 _ _ fact1033 («conditional_rule.open-extension-first-countable» (X := (sp36)))
private theorem fact1223 : ¬(SecondCountableTopology (sp16)) :=
  propLogic26 _ _ fact1034 («conditional_rule.open-extension-second-countable» (X := (sp36)))
private theorem fact1224 : BaireSpace (sp16) :=
  propLogic31 _ _ fact1035 («conditional_rule.open-extension-baire» (X := (sp36)))
private theorem fact1225 : T0Space (sp16) :=
  propLogic31 _ _ fact1036 («conditional_rule.open-extension-t0» (X := (sp36)))
private theorem fact1226 : TopologyByExample.TDSpace (sp32) :=
  propLogic31 _ _ fact1061 («conditional_rule.open-extension-t-d» (X := (sp58)))
private theorem fact1227 : ¬(T1Space (sp32)) :=
  have _h2584 : Nonempty (sp58) := condition397
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact1228 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2587 : Nonempty (sp58) := condition397
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact1229 : ¬(T2Space (sp32)) :=
  have _h2590 : Nonempty (sp58) := condition397
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact1230 : TopologyByExample.DSpace (sp32) :=
  propLogic31 _ _ fact265 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact1231 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic31 _ _ fact1066 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact1232 : TopologyByExample.SoberSpace (sp32) :=
  propLogic31 _ _ fact1065 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact1233 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic26 _ _ fact1067 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact1234 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic26 _ _ fact1068 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact1235 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic26 _ _ fact1069 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact1236 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic26 _ _ fact1070 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact1237 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic26 _ _ fact275 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact1238 : CompactSpace (sp32) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact1239 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic26 _ _ fact279 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact1240 : ¬(PrespectralSpace (sp32)) :=
  propLogic26 _ _ fact281 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact1241 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic26 _ _ fact283 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact1242 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic26 _ _ fact285 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact1243 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2619 : Nonempty (sp58) := condition397
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1244 : ¬(Finite (sp32)) :=
  propLogic26 _ _ fact1072 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact1245 : ¬(Countable (sp32)) :=
  propLogic26 _ _ fact289 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact1246 : FirstCountableTopology (sp32) :=
  propLogic31 _ _ fact291 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact1247 : ¬(SecondCountableTopology (sp32)) :=
  propLogic26 _ _ fact293 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact1248 : BaireSpace (sp32) :=
  propLogic31 _ _ fact1073 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact1249 : T0Space (sp32) :=
  propLogic31 _ _ fact296 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact1250 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic26 _ _ fact447 («conditional_rule.closed-extension-t-d» (X := (sp11)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1251 : Nonempty (sp56) := by
  have h2638 : Nonempty TopologyByExample.Helly.Space := condition481
  let : Nonempty TopologyByExample.Helly.Space := h2638
  have h2639 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2639
  have h2637 : Nonempty (sp56) := inferInstance
  exact h2637
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1252 : Nonempty (sp11) := by
  have h2640 : Nonempty (sp56) := condition1251
  let : Nonempty (sp56) := h2640
  have h2636 : Nonempty (sp11) := inferInstance
  exact h2636
private theorem fact1253 : ¬(T1Space (sp2)) :=
  have _h2641 : Nonempty (sp11) := condition1252
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp11)))
private theorem fact1254 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h2644 : Nonempty (sp11) := condition1252
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp11)))
private theorem fact1255 : ¬(T2Space (sp2)) :=
  have _h2647 : Nonempty (sp11) := condition1252
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp11)))
private theorem fact1256 : TopologyByExample.DSpace (sp2) :=
  propLogic31 _ _ fact455 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact1257 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic26 _ _ fact456 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact1258 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic26 _ _ fact457 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact1259 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic22 _ _ fact458 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact1260 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic34 _ _ _ fact459 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact1261 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic26 _ _ fact460 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact1262 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic26 _ _ fact461 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact1263 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic31 _ _ fact468 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact1264 : CompactSpace (sp2) :=
  propLogic31 _ _ fact470 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact1265 : LocallyCompactSpace (sp2) :=
  propLogic31 _ _ fact472 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact1266 : ¬(PrespectralSpace (sp2)) :=
  propLogic26 _ _ fact483 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact1267 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic26 _ _ fact485 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact1268 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic26 _ _ fact487 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact1269 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h2676 : Nonempty (sp11) := condition1252
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp11)))
private theorem fact1270 : ¬(Finite (sp2)) :=
  propLogic26 _ _ fact489 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact1271 : ¬(Countable (sp2)) :=
  propLogic26 _ _ fact491 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact1272 : FirstCountableTopology (sp2) :=
  propLogic31 _ _ fact494 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact1273 : ¬(SecondCountableTopology (sp2)) :=
  propLogic26 _ _ fact498 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact1274 : BaireSpace (sp2) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact1275 : T0Space (sp2) :=
  propLogic31 _ _ fact502 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact1276 : TopologyByExample.TDSpace (sp14) :=
  propLogic31 _ _ fact539 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1277 : Nonempty (sp40) := by
  have h2694 : Nonempty TopologyByExample.Helly.Space := condition481
  let : Nonempty TopologyByExample.Helly.Space := h2694
  have h2693 : Nonempty (sp40) := inferInstance
  exact h2693
private theorem fact1278 : ¬(T1Space (sp14)) :=
  have _h2695 : Nonempty (sp40) := condition1277
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1279 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2698 : Nonempty (sp40) := condition1277
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1280 : ¬(T2Space (sp14)) :=
  have _h2701 : Nonempty (sp40) := condition1277
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1281 : TopologyByExample.DSpace (sp14) :=
  propLogic31 _ _ fact543 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1282 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic26 _ _ fact544 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1283 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic26 _ _ fact545 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1284 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic22 _ _ fact546 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1285 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic34 _ _ _ fact547 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1286 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic26 _ _ fact548 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1287 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic26 _ _ fact549 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1288 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic31 _ _ fact550 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1289 : CompactSpace (sp14) :=
  propLogic31 _ _ fact551 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1290 : LocallyCompactSpace (sp14) :=
  propLogic31 _ _ fact552 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1291 : ¬(PrespectralSpace (sp14)) :=
  propLogic26 _ _ fact553 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1292 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic26 _ _ fact554 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1293 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic26 _ _ fact555 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1294 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2730 : Nonempty (sp40) := condition1277
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1295 : ¬(Finite (sp14)) :=
  propLogic26 _ _ fact557 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1296 : ¬(Countable (sp14)) :=
  propLogic26 _ _ fact558 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1297 : FirstCountableTopology (sp14) :=
  propLogic31 _ _ fact559 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1298 : ¬(SecondCountableTopology (sp14)) :=
  propLogic26 _ _ fact560 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1299 : BaireSpace (sp14) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1300 : T0Space (sp14) :=
  propLogic31 _ _ fact562 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1301 : TopologyByExample.TDSpace (sp54) :=
  propLogic8 _ _ _ fact503 Shared03.fact315 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1302 : ¬(T1Space (sp54)) :=
  have _h2747 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2748 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic32 _ _ _ Shared03.fact316 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1303 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2751 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2752 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic65 _ _ _ Shared03.fact310 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1304 : ¬(T2Space (sp54)) :=
  have _h2755 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2756 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic32 _ _ _ Shared03.fact317 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1305 : TopologyByExample.DSpace (sp54) :=
  propLogic8 _ _ _ fact453 Shared03.fact307 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1306 : TopologyByExample.SoberSpace (sp54) :=
  propLogic8 _ _ _ fact528 Shared03.fact313 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1307 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic3 _ _ fact1306 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact1308 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h2765 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2766 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact515 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1309 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h2769 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2770 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic33 _ _ _ _ _ fact517 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1310 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h2773 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2774 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact520 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1311 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h2777 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2778 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact519 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1312 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic8 _ _ _ fact466 Shared03.fact305 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1313 : CompactSpace (sp54) :=
  propLogic8 _ _ _ fact462 Shared03.fact302 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1314 : LocallyCompactSpace (sp54) :=
  propLogic8 _ _ _ fact465 Shared03.fact304 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1315 : ¬(PrespectralSpace (sp54)) :=
  have _h2787 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2788 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact480 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1316 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h2791 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2792 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic27 _ _ _ _ _ Shared03.fact301 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1317 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h2795 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2796 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact529 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1318 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2799 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2800 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact479 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1319 : ¬(Finite (sp54)) :=
  have _h2803 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2804 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact532 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1320 : ¬(Countable (sp54)) :=
  have _h2807 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2808 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic23 _ _ _ fact513 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1321 : FirstCountableTopology (sp54) :=
  propLogic8 _ _ _ fact492 Shared03.fact309 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1322 : ¬(SecondCountableTopology (sp54)) :=
  have _h2813 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic14 _ _ fact496 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1323 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact462 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact1324 : BaireSpace TopologyByExample.Helly.Space :=
  propLogic8 _ _ _ fact1323 fact464 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.Helly.Space)))
private theorem fact1325 : BaireSpace (sp54) :=
  have _h2820 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2821 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition838
  propLogic56 _ _ _ _ _ _ _ fact1324 Shared03.fact304 Shared03.fact319 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1326 : T0Space (sp54) :=
  propLogic8 _ _ _ fact500 Shared03.fact314 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1327 : TopologyByExample.TDSpace (sp56) :=
  propLogic39 _ _ _ fact503 Shared03.fact466 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1328 : T1Space (sp56) :=
  propLogic39 _ _ _ fact452 Shared03.fact411 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1329 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2830 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2831 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic62 _ _ _ Shared03.fact830 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1330 : ¬(T2Space (sp56)) :=
  have _h2834 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2835 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact834 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1331 : TopologyByExample.SoberSpace (sp56) :=
  propLogic39 _ _ _ fact528 Shared02.fact644 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1332 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic3 _ _ fact1331 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp56)))
private theorem fact1333 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h2842 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2843 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact414 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1334 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h2846 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2847 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic64 _ _ _ _ _ Shared03.fact456 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1335 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h2850 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2851 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact420 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1336 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h2854 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2855 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact419 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1337 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2858 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2859 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact412 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1338 : ¬(Finite (sp56)) :=
  have _h2862 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2863 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic24 _ _ _ Shared03.fact442 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1339 : BaireSpace (sp56) :=
  have _h2866 : Nonempty TopologyByExample.Helly.Space := condition481
  have _h2867 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition274
  propLogic66 _ _ _ _ _ _ _ fact1324 Shared03.fact827 Shared02.fact645 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1340 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic26 _ _ fact563 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1341 : ¬(T1Space (sp38)) :=
  have _h2872 : Nonempty (sp63) := condition685
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1342 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h2875 : Nonempty (sp63) := condition685
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1343 : ¬(T2Space (sp38)) :=
  have _h2878 : Nonempty (sp63) := condition685
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1344 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic26 _ _ fact567 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1345 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic26 _ _ fact568 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1346 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic26 _ _ fact569 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1347 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic22 _ _ fact570 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1348 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic34 _ _ _ fact571 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1349 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic26 _ _ fact572 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1350 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic26 _ _ fact573 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1351 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic26 _ _ fact574 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1352 : ¬(CompactSpace (sp38)) :=
  propLogic26 _ _ fact575 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1353 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic26 _ _ fact576 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1354 : ¬(PrespectralSpace (sp38)) :=
  propLogic26 _ _ fact577 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1355 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic31 _ _ fact579 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1356 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic26 _ _ fact580 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1357 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h2907 : Nonempty (sp63) := condition685
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1358 : ¬(Finite (sp38)) :=
  propLogic26 _ _ fact582 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1359 : ¬(Countable (sp38)) :=
  propLogic26 _ _ fact583 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1360 : FirstCountableTopology (sp38) :=
  propLogic31 _ _ fact584 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1361 : ¬(SecondCountableTopology (sp38)) :=
  propLogic26 _ _ fact585 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1362 : BaireSpace (sp38) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1363 : T0Space (sp38) :=
  propLogic31 _ _ fact587 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1364 : TopologyByExample.TDSpace (sp53) :=
  propLogic29 _ _ _ fact193 Shared02.fact685 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1365 : ¬(T1Space (sp53)) :=
  propLogic24 _ _ _ Shared03.fact806 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1366 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic24 _ _ _ Shared03.fact796 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1367 : ¬(T2Space (sp53)) :=
  propLogic24 _ _ _ Shared03.fact808 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1368 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic24 _ _ _ Shared03.fact787 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1369 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic24 _ _ _ Shared03.fact795 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1370 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic24 _ _ _ Shared03.fact802 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1371 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic28 _ _ _ fact186 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1372 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic24 _ _ _ Shared03.fact789 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1373 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic28 _ _ _ fact202 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1374 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic28 _ _ _ fact206 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1375 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic28 _ _ _ fact209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1376 : ¬(CompactSpace (sp53)) :=
  propLogic28 _ _ _ fact212 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1377 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic28 _ _ _ fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1378 : ¬(PrespectralSpace (sp53)) :=
  propLogic28 _ _ _ fact201 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1379 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic29 _ _ _ fact578 Shared01.fact224 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1380 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic28 _ _ _ fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1381 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic24 _ _ _ Shared03.fact816 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1382 : ¬(Finite (sp53)) :=
  propLogic24 _ _ _ Shared03.fact790 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1383 : ¬(Countable (sp53)) :=
  propLogic24 _ _ _ Shared03.fact785 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1384 : FirstCountableTopology (sp53) :=
  propLogic29 _ _ _ fact226 Shared03.fact792 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1385 : ¬(SecondCountableTopology (sp53)) :=
  propLogic24 _ _ _ Shared03.fact800 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1386 : BaireSpace (sp53) :=
  propLogic29 _ _ _ fact961 Shared03.fact768 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1387 : T0Space (sp53) :=
  propLogic29 _ _ _ fact234 Shared03.fact794 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1388 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic26 _ _ fact612 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1389 : ¬(T1Space (sp23)) :=
  have _h2972 : Nonempty (sp47) := condition710
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1390 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h2975 : Nonempty (sp47) := condition710
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1391 : ¬(T2Space (sp23)) :=
  have _h2978 : Nonempty (sp47) := condition710
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1392 : TopologyByExample.DSpace (sp23) :=
  propLogic31 _ _ fact616 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1393 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic26 _ _ fact617 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1394 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic26 _ _ fact618 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1395 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic22 _ _ fact619 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1396 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic34 _ _ _ fact620 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1397 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic26 _ _ fact621 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1398 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic26 _ _ fact622 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1399 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic26 _ _ fact623 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1400 : ¬(CompactSpace (sp23)) :=
  propLogic26 _ _ fact624 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1401 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic26 _ _ fact625 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1402 : ¬(PrespectralSpace (sp23)) :=
  propLogic26 _ _ fact626 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1403 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic31 _ _ fact627 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1404 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic26 _ _ fact628 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1405 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h3007 : Nonempty (sp47) := condition710
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1406 : ¬(Finite (sp23)) :=
  propLogic26 _ _ fact630 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1407 : ¬(Countable (sp23)) :=
  propLogic26 _ _ fact631 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1408 : FirstCountableTopology (sp23) :=
  propLogic31 _ _ fact632 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1409 : ¬(SecondCountableTopology (sp23)) :=
  propLogic26 _ _ fact633 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1410 : BaireSpace (sp23) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1411 : T0Space (sp23) :=
  propLogic31 _ _ fact635 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1412 : TopologyByExample.TDSpace (sp50) :=
  propLogic31 _ _ fact660 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1413 : ¬(T1Space (sp50)) :=
  have _h3024 : Nonempty (sp68) := condition735
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1414 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3027 : Nonempty (sp68) := condition735
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1415 : ¬(T2Space (sp50)) :=
  have _h3030 : Nonempty (sp68) := condition735
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1416 : TopologyByExample.DSpace (sp50) :=
  propLogic31 _ _ fact664 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1417 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic26 _ _ fact665 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1418 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic26 _ _ fact666 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1419 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic22 _ _ fact667 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1420 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic34 _ _ _ fact668 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1421 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic26 _ _ fact669 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1422 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic26 _ _ fact670 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1423 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic26 _ _ fact671 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1424 : ¬(CompactSpace (sp50)) :=
  propLogic26 _ _ fact672 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1425 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic26 _ _ fact673 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1426 : ¬(PrespectralSpace (sp50)) :=
  propLogic26 _ _ fact674 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1427 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic31 _ _ fact675 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1428 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic26 _ _ fact676 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1429 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3059 : Nonempty (sp68) := condition735
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1430 : ¬(Finite (sp50)) :=
  propLogic26 _ _ fact678 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1431 : ¬(Countable (sp50)) :=
  propLogic26 _ _ fact679 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1432 : FirstCountableTopology (sp50) :=
  propLogic31 _ _ fact680 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1433 : ¬(SecondCountableTopology (sp50)) :=
  propLogic26 _ _ fact681 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1434 : BaireSpace (sp50) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1435 : T0Space (sp50) :=
  propLogic31 _ _ fact683 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1436 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic32 _ _ _ Shared03.fact46 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1437 : ¬(T1Space (sp62)) :=
  propLogic32 _ _ _ Shared03.fact953 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1438 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic32 _ _ _ Shared03.fact941 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1439 : ¬(T2Space (sp62)) :=
  propLogic32 _ _ _ Shared03.fact955 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1440 : TopologyByExample.DSpace (sp62) :=
  propLogic67 _ _ _ fact264 Shared03.fact523 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1441 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic67 _ _ _ fact1017 Shared03.fact770 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1442 : TopologyByExample.SoberSpace (sp62) :=
  propLogic67 _ _ _ fact208 Shared03.fact769 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1443 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic23 _ _ _ fact186 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1444 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic23 _ _ _ fact194 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1445 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic23 _ _ _ fact202 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1446 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic23 _ _ _ fact206 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1447 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic23 _ _ _ fact209 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1448 : ¬(CompactSpace (sp62)) :=
  propLogic23 _ _ _ fact212 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1449 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic23 _ _ _ fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1450 : ¬(PrespectralSpace (sp62)) :=
  propLogic23 _ _ _ fact201 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1451 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic67 _ _ _ fact578 Shared03.fact64 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1452 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic23 _ _ _ fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1453 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic23 _ _ _ fact200 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1454 : ¬(Finite (sp62)) :=
  propLogic23 _ _ _ fact220 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1455 : ¬(Countable (sp62)) :=
  propLogic23 _ _ _ fact224 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1456 : FirstCountableTopology (sp62) :=
  propLogic67 _ _ _ fact226 Shared03.fact537 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1457 : ¬(SecondCountableTopology (sp62)) :=
  propLogic23 _ _ _ fact231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1458 : BaireSpace (sp62) :=
  propLogic67 _ _ _ fact961 Shared02.fact396 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1459 : T0Space (sp62) :=
  propLogic67 _ _ _ fact234 Shared03.fact45 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1460 : TopologyByExample.TDSpace (sp65) :=
  propLogic17 _ _ fact193 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1461 : ¬(T1Space (sp65)) :=
  have _h3124 : Nonempty TopologyByExample.HalfDisc := condition273
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1462 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h3127 : Nonempty TopologyByExample.HalfDisc := condition273
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1463 : ¬(T2Space (sp65)) :=
  have _h3130 : Nonempty TopologyByExample.HalfDisc := condition273
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1464 : TopologyByExample.DSpace (sp65) :=
  propLogic17 _ _ fact264 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1465 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic17 _ _ fact1017 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1466 : TopologyByExample.SoberSpace (sp65) :=
  propLogic17 _ _ fact208 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1467 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic14 _ _ fact186 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HalfDisc)))
private theorem fact1468 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic98 _ _ _ fact194 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1469 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic15 _ _ fact202 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1470 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic15 _ _ fact206 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1471 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic15 _ _ fact209 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1472 : ¬(CompactSpace (sp65)) :=
  propLogic15 _ _ fact212 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1473 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic15 _ _ fact205 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1474 : ¬(PrespectralSpace (sp65)) :=
  propLogic15 _ _ fact201 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1475 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic17 _ _ fact578 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1476 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic15 _ _ fact217 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1477 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h3159 : Nonempty TopologyByExample.HalfDisc := condition273
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1478 : ¬(Finite (sp65)) :=
  propLogic15 _ _ fact220 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1479 : ¬(Countable (sp65)) :=
  propLogic15 _ _ fact224 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1480 : FirstCountableTopology (sp65) :=
  propLogic17 _ _ fact226 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1481 : ¬(SecondCountableTopology (sp65)) :=
  propLogic15 _ _ fact231 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1482 : BaireSpace (sp65) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1483 : T0Space (sp65) :=
  propLogic17 _ _ fact234 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1484 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic26 _ _ Shared02.fact565 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1485 : Nonempty TopologyByExample.LongRay := by
  have h3177 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h3177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1486 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) := by
  have h3178 : Nonempty TopologyByExample.LongRay := condition1485
  let : Nonempty TopologyByExample.LongRay := h3178
  have h3176 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) := inferInstance
  exact h3176
private theorem fact1487 : ¬(T1Space (sp34)) :=
  have _h3179 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) := condition1486
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1488 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h3182 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) := condition1486
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1489 : ¬(T2Space (sp34)) :=
  have _h3185 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) := condition1486
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1490 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic26 _ _ Shared02.fact538 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1491 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic26 _ _ Shared02.fact572 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1492 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic26 _ _ Shared02.fact562 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1493 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic22 _ _ Shared02.fact508 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1494 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic34 _ _ _ Shared02.fact554 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1495 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic26 _ _ Shared02.fact513 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1496 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic26 _ _ Shared02.fact515 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1497 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic31 _ _ Shared02.fact533 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1498 : ¬(CompactSpace (sp34)) :=
  propLogic26 _ _ Shared01.fact1007 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1499 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic26 _ _ Shared02.fact548 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1500 : ¬(PrespectralSpace (sp34)) :=
  propLogic26 _ _ Shared02.fact526 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1501 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic31 _ _ Shared02.fact522 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1502 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic26 _ _ Shared02.fact551 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1503 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h3214 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) := condition1486
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1504 : ¬(Finite (sp34)) :=
  propLogic26 _ _ Shared02.fact542 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1505 : ¬(Countable (sp34)) :=
  propLogic26 _ _ Shared02.fact535 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1506 : FirstCountableTopology (sp34) :=
  propLogic31 _ _ Shared02.fact546 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1507 : ¬(SecondCountableTopology (sp34)) :=
  propLogic26 _ _ Shared02.fact559 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1508 : BaireSpace (sp34) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1509 : T0Space (sp34) :=
  propLogic31 _ _ Shared02.fact569 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1510 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic15 _ _ fact684 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1511 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic15 _ _ fact689 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1512 : ¬(T1Space (sp15)) :=
  propLogic2 _ _ fact1511 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp15)))
private theorem fact1513 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic15 _ _ fact690 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1514 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic1 _ _ fact1513 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp15)))
private theorem fact1515 : TopologyByExample.PathPreconnectedSpace (sp15) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp41)))
private theorem fact1516 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp41)) :=
  have _h3243 : Nonempty (sp63) := condition685
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1517 : ¬(TopologyByExample.ArcConnectedSpace (sp15)) :=
  propLogic14 _ _ fact1516 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp41)))
private theorem fact1518 : ¬(T2Space (sp15)) :=
  propLogic43 _ _ _ fact1515 fact1517 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp15)))
private theorem fact1519 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic15 _ _ fact691 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1520 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic14 _ _ fact692 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1521 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic98 _ _ _ fact693 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1522 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic15 _ _ fact694 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1523 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic15 _ _ fact695 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1524 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic15 _ _ fact696 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1525 : CompactSpace (sp15) :=
  propLogic17 _ _ fact697 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1526 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic15 _ _ fact698 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1527 : ¬(PrespectralSpace (sp15)) :=
  propLogic15 _ _ fact699 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1528 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic17 _ _ fact700 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1529 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic15 _ _ fact701 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1530 : PreconnectedSpace (sp15) :=
  propLogic0 _ _ fact1515 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp15)))
private theorem fact1531 : ¬(SecondCountableTopology (sp15)) :=
  propLogic15 _ _ fact706 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1532 : ¬(IndiscreteTopology (sp15)) :=
  propLogic1 _ _ fact1531 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp15)))
private theorem fact1533 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic40 _ _ _ fact1530 fact1532 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp15)))
private theorem fact1534 : ¬(Finite (sp15)) :=
  propLogic15 _ _ fact703 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1535 : ¬(Countable (sp15)) :=
  propLogic15 _ _ fact704 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1536 : FirstCountableTopology (sp15) :=
  propLogic17 _ _ fact705 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1537 : BaireSpace (sp15) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1538 : T0Space (sp15) :=
  propLogic17 _ _ fact708 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1539 : TopologyByExample.TDSpace (sp28) :=
  propLogic31 _ _ fact1364 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1540 : Nonempty (sp53) := by
  have h3291 : Nonempty TopologyByExample.HalfDisc := condition273
  let : Nonempty TopologyByExample.HalfDisc := h3291
  have h3290 : Nonempty (sp53) := inferInstance
  exact h3290
private theorem fact1541 : ¬(T1Space (sp28)) :=
  have _h3292 : Nonempty (sp53) := condition1540
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact1542 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h3295 : Nonempty (sp53) := condition1540
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact1543 : ¬(T2Space (sp28)) :=
  have _h3298 : Nonempty (sp53) := condition1540
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact1544 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic26 _ _ fact1368 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact1545 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic26 _ _ fact1369 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact1546 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic26 _ _ fact1370 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact1547 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic26 _ _ fact1371 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact1548 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic26 _ _ fact1372 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact1549 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic26 _ _ fact1373 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact1550 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic26 _ _ fact1374 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact1551 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic26 _ _ fact1375 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact1552 : CompactSpace (sp28) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact1553 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic26 _ _ fact1377 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact1554 : ¬(PrespectralSpace (sp28)) :=
  propLogic26 _ _ fact1378 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact1555 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic31 _ _ fact1379 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact1556 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic26 _ _ fact1380 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact1557 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h3327 : Nonempty (sp53) := condition1540
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1558 : ¬(Finite (sp28)) :=
  propLogic26 _ _ fact1382 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact1559 : ¬(Countable (sp28)) :=
  propLogic26 _ _ fact1383 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact1560 : FirstCountableTopology (sp28) :=
  propLogic31 _ _ fact1384 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact1561 : ¬(SecondCountableTopology (sp28)) :=
  propLogic26 _ _ fact1385 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact1562 : BaireSpace (sp28) :=
  propLogic31 _ _ fact1386 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact1563 : T0Space (sp28) :=
  propLogic31 _ _ fact1387 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact1564 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic15 _ _ fact709 («conditional_rule.closed-extension-t-d» (X := (sp26)))
private theorem fact1565 : ¬(T1Space (sp7)) :=
  propLogic2 _ _ fact1564 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp7)))
private theorem fact1566 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic15 _ _ fact715 («conditional_rule.closed-extension-well-filtered» (X := (sp26)))
private theorem fact1567 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic1 _ _ fact1566 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp7)))
private theorem fact1568 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp26)))
private theorem fact1569 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp26)) :=
  have _h3354 : Nonempty (sp47) := condition710
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp47)))
private theorem fact1570 : ¬(TopologyByExample.ArcConnectedSpace (sp7)) :=
  propLogic14 _ _ fact1569 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp26)))
private theorem fact1571 : ¬(T2Space (sp7)) :=
  propLogic43 _ _ _ fact1568 fact1570 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp7)))
private theorem fact1572 : TopologyByExample.DSpace (sp7) :=
  propLogic17 _ _ fact714 («conditional_rule.closed-extension-d-space» (X := (sp26)))
private theorem fact1573 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic15 _ _ fact716 («conditional_rule.closed-extension-sober» (X := (sp26)))
private theorem fact1574 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic14 _ _ fact717 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp26)))
private theorem fact1575 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic98 _ _ _ fact718 («conditional_rule.closed-extension-scott» (X := (sp26)))
private theorem fact1576 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic15 _ _ fact719 («conditional_rule.closed-extension-b-space» (X := (sp26)))
private theorem fact1577 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic15 _ _ fact720 («conditional_rule.closed-extension-c-space» (X := (sp26)))
private theorem fact1578 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic15 _ _ fact721 («conditional_rule.closed-extension-core-compact» (X := (sp26)))
private theorem fact1579 : CompactSpace (sp7) :=
  propLogic17 _ _ fact722 («conditional_rule.closed-extension-compact» (X := (sp26)))
private theorem fact1580 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic15 _ _ fact723 («conditional_rule.closed-extension-locally-compact» (X := (sp26)))
private theorem fact1581 : ¬(PrespectralSpace (sp7)) :=
  propLogic15 _ _ fact724 («conditional_rule.closed-extension-compact-open-basis» (X := (sp26)))
private theorem fact1582 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic17 _ _ fact725 («conditional_rule.closed-extension-coherent» (X := (sp26)))
private theorem fact1583 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic15 _ _ fact726 («conditional_rule.closed-extension-noetherian» (X := (sp26)))
private theorem fact1584 : PreconnectedSpace (sp7) :=
  propLogic0 _ _ fact1568 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact1585 : ¬(SecondCountableTopology (sp7)) :=
  propLogic15 _ _ fact731 («conditional_rule.closed-extension-second-countable» (X := (sp26)))
private theorem fact1586 : ¬(IndiscreteTopology (sp7)) :=
  propLogic1 _ _ fact1585 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp7)))
private theorem fact1587 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic40 _ _ _ fact1584 fact1586 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp7)))
private theorem fact1588 : ¬(Finite (sp7)) :=
  propLogic15 _ _ fact728 («conditional_rule.closed-extension-finite» (X := (sp26)))
private theorem fact1589 : ¬(Countable (sp7)) :=
  propLogic15 _ _ fact729 («conditional_rule.closed-extension-countable» (X := (sp26)))
private theorem fact1590 : FirstCountableTopology (sp7) :=
  propLogic17 _ _ fact730 («conditional_rule.closed-extension-first-countable» (X := (sp26)))
private theorem fact1591 : BaireSpace (sp7) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp26)))
private theorem fact1592 : T0Space (sp7) :=
  propLogic17 _ _ fact733 («conditional_rule.closed-extension-t0» (X := (sp26)))
private theorem fact1593 : TopologyByExample.TDSpace (sp27) :=
  propLogic17 _ _ fact734 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1594 : TopologyByExample.PathPreconnectedSpace (sp27) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp52)))
private theorem fact1595 : PreconnectedSpace (sp27) :=
  propLogic0 _ _ fact1594 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp27)))
private theorem fact1596 : TopologyByExample.HasIsolatedPoint (sp27) :=
  propLogic16 _ («conditional_rule.closed-extension-isolated-point» (X := (sp52)))
private theorem fact1597 : PreconnectedSpace (sp52) :=
  propLogic16 _ («conditional_rule.open-extension-connected» (X := (sp68)))
private theorem fact1598 : ¬(TotallyDisconnectedSpace (sp68)) :=
  propLogic24 _ _ _ Shared01.fact287 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1599 : ¬(TopologyByExample.HasDispersionPoint (sp52)) :=
  propLogic114 _ _ fact1598 («conditional_rule.open-extension-dispersion-point» (X := (sp68)))
private theorem fact1600 : ¬(CompletelyNormalSpace (sp68)) :=
  propLogic24 _ _ _ Shared01.fact272 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1601 : ¬(CompletelyNormalSpace (sp52)) :=
  propLogic26 _ _ fact1600 («conditional_rule.open-extension-completely-normal» (X := (sp68)))
private theorem fact1602 : ¬(TopologyByExample.BiconnectedSpace (sp52)) :=
  propLogic116 _ _ _ _ fact736 fact1599 fact1601 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp52)) (h1 := h1) (h3 := h3))
private theorem fact1603 : ¬(TopologyByExample.BiconnectedSpace (sp27)) :=
  propLogic117 _ _ _ fact1597 fact1602 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp52)))
private theorem fact1604 : ¬(Subsingleton (sp27)) :=
  propLogic2 _ _ fact1603 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp27)))
private theorem fact1605 : ¬(T1Space (sp27)) :=
  propLogic49 _ _ _ _ fact1595 fact1596 fact1604 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp27)))
private theorem fact1606 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic15 _ _ fact740 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1607 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic1 _ _ fact1606 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp27)))
private theorem fact1608 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp52)) :=
  have _h3433 : Nonempty (sp68) := condition735
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1609 : ¬(TopologyByExample.ArcConnectedSpace (sp27)) :=
  propLogic14 _ _ fact1608 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp52)))
private theorem fact1610 : ¬(T2Space (sp27)) :=
  propLogic43 _ _ _ fact1594 fact1609 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp27)))
private theorem fact1611 : TopologyByExample.DSpace (sp27) :=
  propLogic17 _ _ fact739 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1612 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic15 _ _ fact741 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1613 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic14 _ _ fact742 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1614 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic98 _ _ _ fact743 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1615 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic15 _ _ fact744 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1616 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic15 _ _ fact745 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1617 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic15 _ _ fact746 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1618 : CompactSpace (sp27) :=
  propLogic17 _ _ fact747 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1619 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic15 _ _ fact748 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1620 : ¬(PrespectralSpace (sp27)) :=
  propLogic15 _ _ fact749 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1621 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic17 _ _ fact750 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1622 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic15 _ _ fact751 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1623 : ¬(SecondCountableTopology (sp27)) :=
  propLogic15 _ _ fact756 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1624 : ¬(IndiscreteTopology (sp27)) :=
  propLogic1 _ _ fact1623 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp27)))
private theorem fact1625 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic40 _ _ _ fact1595 fact1624 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp27)))
private theorem fact1626 : ¬(Finite (sp27)) :=
  propLogic15 _ _ fact753 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1627 : ¬(Countable (sp27)) :=
  propLogic15 _ _ fact754 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1628 : FirstCountableTopology (sp27) :=
  propLogic17 _ _ fact755 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1629 : BaireSpace (sp27) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1630 : T0Space (sp27) :=
  propLogic17 _ _ fact758 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1631 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic26 _ _ fact1436 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1632 : Nonempty (sp62) := by
  have h3481 : Nonempty TopologyByExample.HalfDisc := condition273
  let : Nonempty TopologyByExample.HalfDisc := h3481
  have h3480 : Nonempty (sp62) := inferInstance
  exact h3480
private theorem fact1633 : ¬(T1Space (sp39)) :=
  have _h3482 : Nonempty (sp62) := condition1632
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact1634 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h3485 : Nonempty (sp62) := condition1632
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact1635 : ¬(T2Space (sp39)) :=
  have _h3488 : Nonempty (sp62) := condition1632
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact1636 : TopologyByExample.DSpace (sp39) :=
  propLogic31 _ _ fact1440 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact1637 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic31 _ _ fact1441 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact1638 : TopologyByExample.SoberSpace (sp39) :=
  propLogic31 _ _ fact1442 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact1639 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic26 _ _ fact1443 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact1640 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic26 _ _ fact1444 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact1641 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic26 _ _ fact1445 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact1642 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic26 _ _ fact1446 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact1643 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic26 _ _ fact1447 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact1644 : CompactSpace (sp39) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact1645 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic26 _ _ fact1449 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact1646 : ¬(PrespectralSpace (sp39)) :=
  propLogic26 _ _ fact1450 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact1647 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic31 _ _ fact1451 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact1648 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic26 _ _ fact1452 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact1649 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h3517 : Nonempty (sp62) := condition1632
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact1650 : ¬(Finite (sp39)) :=
  propLogic26 _ _ fact1454 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact1651 : ¬(Countable (sp39)) :=
  propLogic26 _ _ fact1455 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact1652 : FirstCountableTopology (sp39) :=
  propLogic31 _ _ fact1456 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact1653 : ¬(SecondCountableTopology (sp39)) :=
  propLogic26 _ _ fact1457 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact1654 : BaireSpace (sp39) :=
  propLogic31 _ _ fact1458 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact1655 : T0Space (sp39) :=
  propLogic31 _ _ fact1459 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact1656 : TopologyByExample.TDSpace (sp66) :=
  propLogic31 _ _ fact193 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1657 : ¬(T1Space (sp66)) :=
  have _h3534 : Nonempty TopologyByExample.HalfDisc := condition273
  propLogic18 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1658 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h3537 : Nonempty TopologyByExample.HalfDisc := condition273
  propLogic18 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1659 : ¬(T2Space (sp66)) :=
  have _h3540 : Nonempty TopologyByExample.HalfDisc := condition273
  propLogic18 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1660 : TopologyByExample.DSpace (sp66) :=
  propLogic31 _ _ fact264 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1661 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic31 _ _ fact1017 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1662 : TopologyByExample.SoberSpace (sp66) :=
  propLogic31 _ _ fact208 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1663 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic26 _ _ fact186 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact1664 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic26 _ _ fact194 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1665 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic26 _ _ fact202 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1666 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic26 _ _ fact206 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1667 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic26 _ _ fact209 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1668 : CompactSpace (sp66) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1669 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic26 _ _ fact205 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1670 : ¬(PrespectralSpace (sp66)) :=
  propLogic26 _ _ fact201 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1671 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic31 _ _ fact578 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1672 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic26 _ _ fact217 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1673 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h3569 : Nonempty TopologyByExample.HalfDisc := condition273
  propLogic18 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1674 : ¬(Finite (sp66)) :=
  propLogic26 _ _ fact220 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1675 : ¬(Countable (sp66)) :=
  propLogic26 _ _ fact224 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1676 : FirstCountableTopology (sp66) :=
  propLogic31 _ _ fact226 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1677 : ¬(SecondCountableTopology (sp66)) :=
  propLogic26 _ _ fact231 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1678 : BaireSpace (sp66) :=
  propLogic31 _ _ fact961 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1679 : T0Space (sp66) :=
  propLogic31 _ _ fact234 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1680 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic15 _ _ Shared02.fact566 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1681 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic15 _ _ Shared02.fact539 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1682 : ¬(T1Space (sp13)) :=
  propLogic2 _ _ fact1681 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp13)))
private theorem fact1683 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic15 _ _ Shared02.fact573 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1684 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic1 _ _ fact1683 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp13)))
private theorem fact1685 : TopologyByExample.PathPreconnectedSpace (sp13) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1686 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) :=
  have _h3598 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)) := condition1486
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1687 : ¬(TopologyByExample.ArcConnectedSpace (sp13)) :=
  propLogic14 _ _ fact1686 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1688 : ¬(T2Space (sp13)) :=
  propLogic43 _ _ _ fact1685 fact1687 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp13)))
private theorem fact1689 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic15 _ _ Shared02.fact563 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1690 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic14 _ _ Shared02.fact509 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1691 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic98 _ _ _ Shared02.fact555 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1692 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic15 _ _ Shared02.fact514 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1693 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic15 _ _ Shared02.fact516 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1694 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic17 _ _ Shared02.fact534 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1695 : CompactSpace (sp13) :=
  propLogic17 _ _ Shared02.fact524 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1696 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic15 _ _ Shared02.fact549 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1697 : ¬(PrespectralSpace (sp13)) :=
  propLogic15 _ _ Shared02.fact527 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1698 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic17 _ _ Shared02.fact523 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1699 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic15 _ _ Shared02.fact552 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1700 : PreconnectedSpace (sp13) :=
  propLogic0 _ _ fact1685 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp13)))
private theorem fact1701 : ¬(SecondCountableTopology (sp13)) :=
  propLogic15 _ _ Shared02.fact560 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1702 : ¬(IndiscreteTopology (sp13)) :=
  propLogic1 _ _ fact1701 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp13)))
private theorem fact1703 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic40 _ _ _ fact1700 fact1702 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp13)))
private theorem fact1704 : ¬(Finite (sp13)) :=
  propLogic15 _ _ Shared02.fact543 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1705 : ¬(Countable (sp13)) :=
  propLogic15 _ _ Shared02.fact536 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1706 : FirstCountableTopology (sp13) :=
  propLogic17 _ _ Shared02.fact547 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1707 : BaireSpace (sp13) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1708 : T0Space (sp13) :=
  propLogic17 _ _ Shared02.fact570 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))
private theorem fact1709 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic26 _ _ fact759 («conditional_rule.closed-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1710 : Nonempty (sp45) := by
  have h3646 : Nonempty TopologyByExample.Helly.Space := condition481
  let : Nonempty TopologyByExample.Helly.Space := h3646
  have h3645 : Nonempty (sp45) := inferInstance
  exact h3645
private theorem fact1711 : ¬(T1Space (sp21)) :=
  have _h3647 : Nonempty (sp45) := condition1710
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1712 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h3650 : Nonempty (sp45) := condition1710
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1713 : ¬(T2Space (sp21)) :=
  have _h3653 : Nonempty (sp45) := condition1710
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1714 : TopologyByExample.DSpace (sp21) :=
  propLogic31 _ _ fact763 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1715 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic26 _ _ fact764 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1716 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic26 _ _ fact765 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1717 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic22 _ _ fact766 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1718 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic34 _ _ _ fact767 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1719 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic26 _ _ fact768 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1720 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic26 _ _ fact769 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1721 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic31 _ _ fact770 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1722 : CompactSpace (sp21) :=
  propLogic31 _ _ fact771 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1723 : LocallyCompactSpace (sp21) :=
  propLogic31 _ _ fact772 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1724 : ¬(PrespectralSpace (sp21)) :=
  propLogic26 _ _ fact773 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1725 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic31 _ _ fact775 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1726 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic26 _ _ fact776 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1727 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h3682 : Nonempty (sp45) := condition1710
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1728 : ¬(Finite (sp21)) :=
  propLogic26 _ _ fact778 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1729 : ¬(Countable (sp21)) :=
  propLogic26 _ _ fact779 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1730 : FirstCountableTopology (sp21) :=
  propLogic31 _ _ fact780 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1731 : ¬(SecondCountableTopology (sp21)) :=
  propLogic26 _ _ fact781 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1732 : BaireSpace (sp21) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1733 : T0Space (sp21) :=
  propLogic31 _ _ fact783 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1734 : TopologyByExample.TDSpace (sp48) :=
  propLogic31 _ _ fact784 («conditional_rule.closed-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1735 : Nonempty (sp67) := by
  have h3700 : Nonempty TopologyByExample.Helly.Space := condition481
  let : Nonempty TopologyByExample.Helly.Space := h3700
  have h3699 : Nonempty (sp67) := inferInstance
  exact h3699
private theorem fact1736 : ¬(T1Space (sp48)) :=
  have _h3701 : Nonempty (sp67) := condition1735
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1737 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h3704 : Nonempty (sp67) := condition1735
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1738 : ¬(T2Space (sp48)) :=
  have _h3707 : Nonempty (sp67) := condition1735
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1739 : TopologyByExample.DSpace (sp48) :=
  propLogic31 _ _ fact788 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1740 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic26 _ _ fact789 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1741 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic26 _ _ fact790 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1742 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic22 _ _ fact791 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1743 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic34 _ _ _ fact792 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1744 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic26 _ _ fact793 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1745 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic26 _ _ fact794 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1746 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic31 _ _ fact795 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1747 : CompactSpace (sp48) :=
  propLogic31 _ _ fact796 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1748 : LocallyCompactSpace (sp48) :=
  propLogic31 _ _ fact797 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1749 : ¬(PrespectralSpace (sp48)) :=
  propLogic26 _ _ fact798 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1750 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic31 _ _ fact799 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1751 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic26 _ _ fact800 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1752 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h3736 : Nonempty (sp67) := condition1735
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1753 : ¬(Finite (sp48)) :=
  propLogic26 _ _ fact802 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1754 : ¬(Countable (sp48)) :=
  propLogic26 _ _ fact803 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1755 : FirstCountableTopology (sp48) :=
  propLogic31 _ _ fact804 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1756 : ¬(SecondCountableTopology (sp48)) :=
  propLogic26 _ _ fact805 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1757 : BaireSpace (sp48) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1758 : T0Space (sp48) :=
  propLogic31 _ _ fact807 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1759 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic32 _ _ _ Shared03.fact46 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1760 : ¬(T1Space (sp60)) :=
  propLogic32 _ _ _ Shared03.fact953 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1761 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic32 _ _ _ Shared03.fact941 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1762 : ¬(T2Space (sp60)) :=
  propLogic32 _ _ _ Shared03.fact955 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1763 : TopologyByExample.DSpace (sp60) :=
  propLogic67 _ _ _ fact453 Shared03.fact523 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1764 : TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact473 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Helly.Space)))
private theorem fact1765 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic67 _ _ _ fact1764 Shared03.fact770 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1766 : TopologyByExample.SoberSpace (sp60) :=
  propLogic67 _ _ _ fact528 Shared03.fact769 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1767 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic23 _ _ _ fact515 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1768 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic23 _ _ _ fact517 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1769 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic23 _ _ _ fact520 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1770 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic23 _ _ _ fact519 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1771 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic67 _ _ _ fact466 Shared03.fact82 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1772 : CompactSpace (sp60) :=
  propLogic67 _ _ _ fact462 Shared03.fact702 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1773 : LocallyCompactSpace (sp60) :=
  propLogic67 _ _ _ fact465 Shared03.fact81 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1774 : ¬(PrespectralSpace (sp60)) :=
  propLogic23 _ _ _ fact480 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1775 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic67 _ _ _ fact774 Shared03.fact64 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1776 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic23 _ _ _ fact529 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1777 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic23 _ _ _ fact479 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1778 : ¬(Finite (sp60)) :=
  propLogic23 _ _ _ fact532 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1779 : ¬(Countable (sp60)) :=
  propLogic23 _ _ _ fact513 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1780 : FirstCountableTopology (sp60) :=
  propLogic67 _ _ _ fact492 Shared03.fact537 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1781 : ¬(SecondCountableTopology (sp60)) :=
  propLogic23 _ _ _ fact496 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1782 : BaireSpace (sp60) :=
  propLogic67 _ _ _ fact1324 Shared02.fact396 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1783 : T0Space (sp60) :=
  propLogic67 _ _ _ fact500 Shared03.fact45 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1784 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic15 _ _ Shared03.fact212 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1785 : ¬(T1Space (sp59)) :=
  have _h3803 : Nonempty TopologyByExample.HofmannLawsonSpace := condition809
  propLogic18 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1786 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h3806 : Nonempty TopologyByExample.HofmannLawsonSpace := condition809
  propLogic18 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1787 : ¬(T2Space (sp59)) :=
  have _h3809 : Nonempty TopologyByExample.HofmannLawsonSpace := condition809
  propLogic18 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1788 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic15 _ _ Shared03.fact204 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1789 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic15 _ _ Shared03.fact207 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1790 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic15 _ _ Shared03.fact211 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1791 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic14 _ _ Shared03.fact195 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1792 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic98 _ _ _ Shared03.fact210 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1793 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic15 _ _ Shared03.fact198 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1794 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic15 _ _ Shared03.fact197 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1795 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic17 _ _ Shared03.fact203 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1796 : ¬(CompactSpace (sp59)) :=
  propLogic15 _ _ Shared03.fact201 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1797 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic15 _ _ Shared03.fact196 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1798 : ¬(PrespectralSpace (sp59)) :=
  propLogic15 _ _ Shared03.fact202 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1799 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic17 _ _ Shared03.fact200 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1800 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic15 _ _ Shared03.fact209 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1801 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h3838 : Nonempty TopologyByExample.HofmannLawsonSpace := condition809
  propLogic18 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1802 : ¬(Finite (sp59)) :=
  propLogic15 _ _ Shared03.fact205 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1803 : ¬(Countable (sp59)) :=
  propLogic15 _ _ Shared03.fact194 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1804 : FirstCountableTopology (sp59) :=
  propLogic17 _ _ Shared03.fact206 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1805 : SecondCountableTopology (sp59) :=
  propLogic17 _ _ Shared03.fact193 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1806 : BaireSpace (sp59) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1807 : T0Space (sp59) :=
  propLogic17 _ _ Shared03.fact192 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1808 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic15 _ _ fact808 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1809 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic15 _ _ fact813 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1810 : ¬(T1Space (sp31)) :=
  propLogic2 _ _ fact1809 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp31)))
private theorem fact1811 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic15 _ _ fact814 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1812 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic1 _ _ fact1811 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp31)))
private theorem fact1813 : TopologyByExample.PathPreconnectedSpace (sp31) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp61)))
private theorem fact1814 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp61)) :=
  have _h3867 : Nonempty TopologyByExample.HofmannLawsonSpace := condition809
  propLogic18 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1815 : ¬(TopologyByExample.ArcConnectedSpace (sp31)) :=
  propLogic14 _ _ fact1814 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp61)))
private theorem fact1816 : ¬(T2Space (sp31)) :=
  propLogic43 _ _ _ fact1813 fact1815 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp31)))
private theorem fact1817 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic15 _ _ fact815 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1818 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic14 _ _ fact816 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1819 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic98 _ _ _ fact817 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1820 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic15 _ _ fact818 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1821 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic15 _ _ fact819 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1822 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic17 _ _ fact820 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1823 : CompactSpace (sp31) :=
  propLogic17 _ _ fact821 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1824 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic15 _ _ fact822 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1825 : ¬(PrespectralSpace (sp31)) :=
  propLogic15 _ _ fact823 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1826 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic17 _ _ fact824 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1827 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic15 _ _ fact825 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1828 : PreconnectedSpace (sp31) :=
  propLogic0 _ _ fact1813 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp31)))
private theorem fact1829 : ¬(IndiscreteTopology (sp31)) :=
  propLogic1 _ _ fact1827 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp31)))
private theorem fact1830 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic40 _ _ _ fact1828 fact1829 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp31)))
private theorem fact1831 : ¬(Finite (sp31)) :=
  propLogic15 _ _ fact827 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1832 : ¬(Countable (sp31)) :=
  propLogic15 _ _ fact828 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1833 : FirstCountableTopology (sp31) :=
  propLogic17 _ _ fact829 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1834 : SecondCountableTopology (sp31) :=
  propLogic17 _ _ fact830 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1835 : BaireSpace (sp31) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1836 : T0Space (sp31) :=
  propLogic17 _ _ fact832 («conditional_rule.closed-extension-t0» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1837 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h3914 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h3915 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3914
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h3915
  have h3913 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3914
    let h_nonempty := h3915
    exact (inferInstance))
  exact h3913
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1838 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h3917 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h3917
private theorem fact1839 : ¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3916 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1837
  have _h3918 : Nonempty TopologyByExample.TwoLimitSequence := condition1838
  propLogic23 _ _ _ Shared03.fact1027 («conditional_rule.product-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1840 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := by
  have h3921 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1837
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3921
  have h3922 : Nonempty TopologyByExample.TwoLimitSequence := condition1838
  let : Nonempty TopologyByExample.TwoLimitSequence := h3922
  have h3920 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := inferInstance
  exact h3920
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1841 : Nonempty TopologyByExample.Gao.Space := by
  have h3924 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h3924
private theorem fact1842 : ¬(TopologyByExample.TDSpace (sp30)) :=
  have _h3923 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h3925 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic23 _ _ _ fact1839 («conditional_rule.product-t-d» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1843 : Countable TopologyByExample.Gao.Space := inferInstance
private theorem fact1844 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
private theorem fact1845 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact1844 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1846 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic40 _ _ _ fact1843 fact1845 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1847 : ¬(T1Space (sp30)) :=
  have _h3932 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h3933 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic32 _ _ _ fact1846 («conditional_rule.product-t1» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1848 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1849 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
private theorem fact1850 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h3939 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic1 _ _ fact1849 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
private theorem fact1851 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Gao.Space) :=
  propLogic45 _ _ _ fact1848 fact1850 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem fact1852 : ¬(TopologyByExample.KCSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1851 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1853 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3943 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h3944 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic65 _ _ _ fact1852 («conditional_rule.product-kc-space-factors» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1854 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact1843 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1855 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic45 _ _ _ fact1854 fact1845 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1856 : ¬(T2Space (sp30)) :=
  have _h3951 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h3952 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic32 _ _ _ fact1855 («conditional_rule.product-t2» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1857 : ¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3956 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1837
  have _h3957 : Nonempty TopologyByExample.TwoLimitSequence := condition1838
  propLogic23 _ _ _ Shared03.fact1015 («conditional_rule.product-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1858 : ¬(TopologyByExample.DSpace (sp30)) :=
  have _h3959 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h3960 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic23 _ _ _ fact1857 («conditional_rule.product-d-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1859 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  have _h3963 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h3964 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic52 _ _ _ _ _ fact1851 («conditional_rule.product-well-filtered-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1860 : ¬(TopologyByExample.SoberSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1851 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1861 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  have _h3969 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h3970 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic32 _ _ _ fact1860 («conditional_rule.product-sober» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1862 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
private theorem fact1863 : ¬(AlexandrovDiscrete TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1862 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1864 : ¬(AlexandrovDiscrete (sp30)) :=
  have _h3975 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h3976 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic32 _ _ _ fact1863 («conditional_rule.product-alexandrov» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1865 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3980 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1837
  have _h3981 : Nonempty TopologyByExample.TwoLimitSequence := condition1838
  propLogic52 _ _ _ _ _ Shared03.fact1151 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1866 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  have _h3983 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h3984 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic33 _ _ _ _ _ fact1865 («conditional_rule.product-scott-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1867 : ¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3988 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1837
  have _h3989 : Nonempty TopologyByExample.TwoLimitSequence := condition1838
  propLogic23 _ _ _ Shared03.fact1007 («conditional_rule.product-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1868 : ¬(TopologyByExample.BSpace (sp30)) :=
  have _h3991 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h3992 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic23 _ _ _ fact1867 («conditional_rule.product-b-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1869 : ¬(TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3996 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1837
  have _h3997 : Nonempty TopologyByExample.TwoLimitSequence := condition1838
  propLogic32 _ _ _ Shared03.fact1117 («conditional_rule.product-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1870 : ¬(TopologyByExample.CSpace (sp30)) :=
  have _h3999 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h4000 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic23 _ _ _ fact1869 («conditional_rule.product-c-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1871 : TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic8 _ _ _ Shared03.fact1013 Shared03.fact1134 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1872 : TopologyByExample.CoreCompactSpace TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact1848 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1873 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic8 _ _ _ fact1871 fact1872 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1874 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact1844 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1875 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1874 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1876 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1875 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1877 : ¬(CompactSpace (sp30)) :=
  have _h4015 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h4016 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic32 _ _ _ fact1876 («conditional_rule.product-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1878 : LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic8 _ _ _ Shared03.fact1012 Shared03.fact1133 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1879 : LocallyCompactSpace (sp30) :=
  propLogic8 _ _ _ fact1878 fact1848 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1880 : ¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4024 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1837
  have _h4025 : Nonempty TopologyByExample.TwoLimitSequence := condition1838
  propLogic23 _ _ _ Shared03.fact1006 («conditional_rule.product-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1881 : ¬(PrespectralSpace (sp30)) :=
  have _h4027 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h4028 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic23 _ _ _ fact1880 («conditional_rule.product-compact-open-basis» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1882 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h4032 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1837
  have _h4033 : Nonempty TopologyByExample.TwoLimitSequence := condition1838
  propLogic27 _ _ _ _ _ Shared03.fact1126 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1883 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  have _h4035 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h4036 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic51 _ _ _ _ _ fact1882 («conditional_rule.product-coherent-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1884 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact1876 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1885 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  have _h4041 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h4042 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic32 _ _ _ fact1884 («conditional_rule.product-noetherian» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1886 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1887 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact1886 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1888 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic40 _ _ _ fact1887 fact1862 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1889 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h4049 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h4050 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic32 _ _ _ fact1888 («conditional_rule.product-zero-dimensional» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1890 : ¬(Finite TopologyByExample.Gao.Space) :=
  propLogic2 _ _ fact1863 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Gao.Space)))
private theorem fact1891 : ¬(Finite (sp30)) :=
  have _h4055 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h4056 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic32 _ _ _ fact1890 («conditional_rule.product-finite» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1892 : Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic8 _ _ _ Shared03.fact1014 Shared03.fact1139 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1893 : Countable (sp30) :=
  propLogic8 _ _ _ fact1892 fact1843 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1894 : FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic8 _ _ _ Shared03.fact1021 Shared03.fact1144 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1895 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
private theorem fact1896 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic0 _ _ fact1895 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
private theorem fact1897 : FirstCountableTopology (sp30) :=
  propLogic8 _ _ _ fact1894 fact1896 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1898 : SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic8 _ _ _ Shared03.fact1020 Shared03.fact1137 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1899 : SecondCountableTopology (sp30) :=
  propLogic8 _ _ _ fact1898 fact1895 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1900 : ¬(BaireSpace (sp30)) :=
  have _h4073 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1840
  have _h4074 : Nonempty TopologyByExample.Gao.Space := condition1841
  propLogic50 _ _ _ _ _ _ _ fact1850 («conditional_rule.product-baire-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1901 : T0Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic8 _ _ _ Shared03.fact1018 Shared03.fact1161 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1902 : T0Space TopologyByExample.Gao.Space := inferInstance
private theorem fact1903 : T0Space (sp30) :=
  propLogic8 _ _ _ fact1901 fact1902 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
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
-- 00001100000010010000000: open-extension(sum(spec-reals, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact125, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36912 : Nat).testBit i.val) :=
  Core.mk_realises 36912 (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_true fact130) (dec_true fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact149, realises81⟩
-- 11001100000000000001000: sum(two-limit-sequence, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524339 : Nat).testBit i.val) :=
  Core.mk_realises 524339 (dec_true fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524339 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact173, realises138⟩
-- 00000000000000000000100: sum(half-disc, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact187, fact195, fact203, fact207, fact210, fact213, fact214, fact215, fact216, fact218, fact219, fact221, fact225, fact227, fact232, fact233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  Core.mk_realises 1048576 (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact187) (dec_false fact195) (dec_false fact203) (dec_false fact207) (dec_false fact210) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact218) (dec_false fact219) (dec_false fact221) (dec_false fact225) (dec_true fact227) (dec_false fact232) (dec_false fact233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact235, realises211⟩
-- 10000000000000000000100: sum(half-disc, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  Core.mk_realises 1048577 (dec_true fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_false fact257) (dec_false fact258)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact259, realises212⟩
-- 00001000000000000000100: sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact260, fact261, fact262, fact263, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact276, fact278, fact280, fact282, fact284, fact286, fact287, fact288, fact290, fact292, fact294, fact295⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  Core.mk_realises 1048592 (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact276) (dec_false fact278) (dec_false fact280) (dec_false fact282) (dec_false fact284) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact290) (dec_true fact292) (dec_false fact294) (dec_false fact295)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact297, realises213⟩
-- 10001000000000000000100: sum(half-disc, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  Core.mk_realises 1048593 (dec_true fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact321, realises214⟩
-- 11001000000000000000100: sum(half-disc, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  Core.mk_realises 1048595 (dec_true fact322) (dec_true fact323) (dec_false fact324) (dec_false fact325) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_true fact342) (dec_false fact343) (dec_false fact344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact345, realises215⟩
-- 00000000000010000000100: open-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact346, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  Core.mk_realises 1052672 (dec_false fact346) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_true fact367) (dec_false fact368) (dec_false fact369)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact370, realises220⟩
-- 10000000000010000000100: open-extension(sum(half-disc, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact371, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  Core.mk_realises 1052673 (dec_true fact371) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_true fact392) (dec_false fact393) (dec_false fact394)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact395, realises221⟩
-- 00001000000010000000100: open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact396, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  Core.mk_realises 1052688 (dec_false fact396) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_true fact418) (dec_false fact419) (dec_false fact420)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact421, realises222⟩
-- 10001000000010000000100: open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact422, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  Core.mk_realises 1052689 (dec_true fact422) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_true fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_true fact443) (dec_false fact444) (dec_false fact445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact446, realises223⟩
-- 00001000000111000000100: sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact447, fact448, fact449, fact450, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact468, fact470, fact472, fact483, fact485, fact487, fact488, fact489, fact491, fact494, fact498, fact499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  Core.mk_realises 1062928 (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_true fact468) (dec_true fact470) (dec_true fact472) (dec_false fact483) (dec_false fact485) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact491) (dec_true fact494) (dec_false fact498) (dec_false fact499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact502, realises237⟩
-- 10001000000111000000100: sum(helly-space, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact516, fact518, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact530, fact531, fact533, fact534, fact535, fact536, fact537⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  Core.mk_realises 1062929 (dec_true fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_true fact508) (dec_false fact509) (dec_false fact510) (dec_false fact516) (dec_false fact518) (dec_false fact521) (dec_false fact522) (dec_true fact523) (dec_true fact524) (dec_true fact525) (dec_false fact526) (dec_false fact527) (dec_false fact530) (dec_false fact531) (dec_false fact533) (dec_false fact534) (dec_true fact535) (dec_false fact536) (dec_false fact537)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact538, realises238⟩
-- 11001000000111000000100: sum(helly-space, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  Core.mk_realises 1062931 (dec_true fact539) (dec_true fact540) (dec_false fact541) (dec_false fact542) (dec_true fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_true fact550) (dec_true fact551) (dec_true fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_true fact559) (dec_false fact560) (dec_false fact561)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact562, realises239⟩
-- 00000000000000010000100: sum(half-disc, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness263 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises263 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  Core.mk_realises 1081344 (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_true fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_true fact584) (dec_false fact585) (dec_false fact586)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact587, realises263⟩
-- 10000000000000010000100: sum(half-disc, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness264 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises264 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  Core.mk_realises 1081345 (dec_true fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_true fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_true fact608) (dec_false fact609) (dec_false fact610)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact611, realises264⟩
-- 00001000000000010000100: sum(half-disc, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness265 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises265 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  Core.mk_realises 1081360 (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_true fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_true fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_true fact632) (dec_false fact633) (dec_false fact634)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact635, realises265⟩
-- 10001000000000010000100: sum(half-disc, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness266 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises266 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  Core.mk_realises 1081361 (dec_true fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_true fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_true fact656) (dec_false fact657) (dec_false fact658)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact659, realises266⟩
-- 11001000000000010000100: sum(half-disc, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness267 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises267 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  Core.mk_realises 1081363 (dec_true fact660) (dec_true fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_true fact680) (dec_false fact681) (dec_false fact682)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, fact683, realises267⟩
-- 00000000000010010000100: open-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness272 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact684, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises272 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  Core.mk_realises 1085440 (dec_false fact684) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_true fact697) (dec_false fact698) (dec_false fact699) (dec_true fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705) (dec_false fact706) (dec_false fact707)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact708, realises272⟩
-- 00001000000010010000100: open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness274 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact709, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises274 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  Core.mk_realises 1085456 (dec_false fact709) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_true fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_true fact722) (dec_false fact723) (dec_false fact724) (dec_true fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_true fact730) (dec_false fact731) (dec_false fact732)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact733, realises274⟩
-- 10001000000010010000100: open-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness275 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact734, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises275 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  Core.mk_realises 1085457 (dec_true fact734) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_true fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747) (dec_false fact748) (dec_false fact749) (dec_true fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_true fact755) (dec_false fact756) (dec_false fact757)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact758, realises275⟩
-- 00001000000111010000100: sum(helly-space, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness289 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises289 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  Core.mk_realises 1095696 (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_true fact770) (dec_true fact771) (dec_true fact772) (dec_false fact773) (dec_true fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_true fact780) (dec_false fact781) (dec_false fact782)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact783, realises289⟩
-- 11001000000111010000100: sum(helly-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness291 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises291 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  Core.mk_realises 1095699 (dec_true fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_true fact795) (dec_true fact796) (dec_true fact797) (dec_false fact798) (dec_true fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_true fact804) (dec_false fact805) (dec_false fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, fact807, realises291⟩
-- 00000000000100010000110: hofmann-lawson-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness379 : (¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T1Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T2Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(CompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Finite TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Countable TopologyByExample.HofmannLawsonSpace)) ∧ (FirstCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (SecondCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (¬(BaireSpace TopologyByExample.HofmannLawsonSpace)) := ⟨Shared03.fact212, Shared03.fact213, Shared03.fact208, Shared03.fact214, Shared03.fact204, Shared03.fact207, Shared03.fact211, Shared03.fact195, Shared03.fact210, Shared03.fact198, Shared03.fact197, Shared03.fact203, Shared03.fact201, Shared03.fact196, Shared03.fact202, Shared03.fact200, Shared03.fact209, Shared03.fact216, Shared03.fact205, Shared03.fact194, Shared03.fact206, Shared03.fact193, Shared03.fact199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises379 : Core.studyRow (TopologyByExample.HofmannLawsonSpace) = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  Core.mk_realises 3180544 (dec_false Shared03.fact212) (dec_false Shared03.fact213) (dec_false Shared03.fact208) (dec_false Shared03.fact214) (dec_false Shared03.fact204) (dec_false Shared03.fact207) (dec_false Shared03.fact211) (dec_false Shared03.fact195) (dec_false Shared03.fact210) (dec_false Shared03.fact198) (dec_false Shared03.fact197) (dec_true Shared03.fact203) (dec_false Shared03.fact201) (dec_false Shared03.fact196) (dec_false Shared03.fact202) (dec_true Shared03.fact200) (dec_false Shared03.fact209) (dec_false Shared03.fact216) (dec_false Shared03.fact205) (dec_false Shared03.fact194) (dec_true Shared03.fact206) (dec_true Shared03.fact193) (dec_false Shared03.fact199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow379 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HofmannLawsonSpace), inferInstance, Shared03.fact192, realises379⟩
-- 00000000000110010000110: open-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness386 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact808, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises386 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  Core.mk_realises 3184640 (dec_false fact808) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_true fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_true fact829) (dec_true fact830) (dec_false fact831)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow386 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3184640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact832, realises386⟩
-- 10001110000101000000001: product(gillman-jerison-lambda, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness532 : (TopologyByExample.TDSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact836, fact839, fact840, fact841, fact843, fact846, fact845, fact849, fact851, fact854, fact855, fact858, fact862, fact863, fact870, fact871, fact873, fact874, fact877, fact880, fact881, fact882, fact886⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises532 : Core.studyRow ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  Core.mk_realises 4204657 (dec_true fact836) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_true fact843) (dec_true fact846) (dec_true fact845) (dec_false fact849) (dec_false fact851) (dec_false fact854) (dec_false fact855) (dec_true fact858) (dec_false fact862) (dec_true fact863) (dec_false fact870) (dec_false fact871) (dec_false fact873) (dec_false fact874) (dec_false fact877) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact886)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow532 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact888, realises532⟩
-- 10001110000101010000001: closed-extension(gillman-jerison-lambda)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness615 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) := ⟨fact889, fact890, fact891, fact892, fact893, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises615 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)) = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  Core.mk_realises 4237425 (dec_true fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_true fact893) (dec_true fact895) (dec_true fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901) (dec_false fact902) (dec_true fact903) (dec_false fact904) (dec_true fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow615 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)), inferInstance, fact914, realises615⟩
-- 11111110000101010000001: gillman-jerison-lambda
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness616 : (TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda) ∧ (T1Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda) ∧ (T2Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(CompactSpace TopologyByExample.GillmanJerisonLambda)) ∧ (LocallyCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Finite TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Countable TopologyByExample.GillmanJerisonLambda)) ∧ (¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (BaireSpace TopologyByExample.GillmanJerisonLambda) := ⟨fact835, fact834, fact864, fact833, fact842, fact894, fact844, fact848, fact850, fact853, fact852, fact857, fact861, fact856, fact869, fact905, fact872, fact868, fact876, fact879, fact847, fact875, fact885⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises616 : Core.studyRow (TopologyByExample.GillmanJerisonLambda) = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  Core.mk_realises 4237439 (dec_true fact835) (dec_true fact834) (dec_true fact864) (dec_true fact833) (dec_true fact842) (dec_true fact894) (dec_true fact844) (dec_false fact848) (dec_false fact850) (dec_false fact853) (dec_false fact852) (dec_true fact857) (dec_false fact861) (dec_true fact856) (dec_false fact869) (dec_true fact905) (dec_false fact872) (dec_false fact868) (dec_false fact876) (dec_false fact879) (dec_false fact847) (dec_false fact875) (dec_true fact885)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow616 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.GillmanJerisonLambda), inferInstance, fact887, realises616⟩
-- 00000000000000000000101: closed-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness741 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises741 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  Core.mk_realises 5242880 (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_true fact935) (dec_false fact936) (dec_true fact937)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow741 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact938, realises741⟩
-- 10000000000000000000101: sum(half-disc, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness742 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact962⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises742 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  Core.mk_realises 5242881 (dec_true fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_true fact959) (dec_false fact960) (dec_true fact962)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow742 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact963, realises742⟩
-- 00001000000000000000101: closed-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness743 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises743 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  Core.mk_realises 5242896 (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_true fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_true fact984) (dec_false fact985) (dec_true fact986)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow743 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact987, realises743⟩
-- 10001000000000000000101: closed-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness744 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises744 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  Core.mk_realises 5242897 (dec_true fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_true fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008) (dec_false fact1009) (dec_true fact1010)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow744 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1011, realises744⟩
-- 00001110000000000000101: sum(half-disc, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness745 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1012, fact1013, fact1014, fact1015, fact1016, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises745 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  Core.mk_realises 5242992 (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_true fact1016) (dec_true fact1018) (dec_true fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033) (dec_false fact1034) (dec_true fact1035)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow745 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1036, realises745⟩
-- 10001110000000000000101: product(half-disc, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness746 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1037, fact1038, fact1039, fact1040, fact1041, fact1043, fact1042, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises746 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  Core.mk_realises 5242993 (dec_true fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_true fact1041) (dec_true fact1043) (dec_true fact1042) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_true fact1057) (dec_false fact1058) (dec_true fact1059)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow746 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1060, realises746⟩
-- 11001110000000000000101: product(half-disc, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness747 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1061, fact1062, fact1063, fact1064, fact265, fact1066, fact1065, fact1067, fact1068, fact1069, fact1070, fact275, fact277, fact279, fact281, fact283, fact285, fact1071, fact1072, fact289, fact291, fact293, fact1073⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises747 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  Core.mk_realises 5242995 (dec_true fact1061) (dec_true fact1062) (dec_false fact1063) (dec_false fact1064) (dec_true fact265) (dec_true fact1066) (dec_true fact1065) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact275) (dec_false fact277) (dec_false fact279) (dec_false fact281) (dec_false fact283) (dec_false fact285) (dec_false fact1071) (dec_false fact1072) (dec_false fact289) (dec_true fact291) (dec_false fact293) (dec_true fact1073)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow747 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact296, realises747⟩
-- 00000000000010000000101: closed-extension(open-extension(sum(half-disc, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness749 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1074, fact1076, fact1078, fact1082, fact1075, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1077, fact1093, fact1097, fact1098, fact1099, fact1100, fact1095, fact1101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises749 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  Core.mk_realises 5246976 (dec_false fact1074) (dec_false fact1076) (dec_false fact1078) (dec_false fact1082) (dec_false fact1075) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1077) (dec_false fact1093) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_true fact1100) (dec_false fact1095) (dec_true fact1101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow749 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1102, realises749⟩
-- 10000000000010000000101: open-extension(sum(half-disc, product(closed-ray-omega-one, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness750 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1103, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises750 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  Core.mk_realises 5246977 (dec_true fact1103) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_true fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_true fact1124) (dec_false fact1125) (dec_true fact1126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow750 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1127, realises750⟩
-- 00001000000010000000101: closed-extension(open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness751 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1128, fact1129, fact1131, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1130, fact1147, fact1151, fact1152, fact1153, fact1154, fact1149, fact1155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises751 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  Core.mk_realises 5246992 (dec_false fact1128) (dec_false fact1129) (dec_false fact1131) (dec_false fact1135) (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1130) (dec_false fact1147) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_true fact1154) (dec_false fact1149) (dec_true fact1155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow751 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1156, realises751⟩
-- 10001000000010000000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness752 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1157, fact1175, fact1177, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1176, fact1192, fact1195, fact1196, fact1197, fact1198, fact1193, fact1199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises752 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  Core.mk_realises 5246993 (dec_true fact1157) (dec_false fact1175) (dec_false fact1177) (dec_false fact1180) (dec_true fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_true fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1176) (dec_false fact1192) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_true fact1198) (dec_false fact1193) (dec_true fact1199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow752 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1200, realises752⟩
-- 00001110000010000000101: open-extension(sum(half-disc, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness753 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1201, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises753 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  Core.mk_realises 5247088 (dec_false fact1201) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206) (dec_true fact1207) (dec_true fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_true fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_true fact1222) (dec_false fact1223) (dec_true fact1224)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow753 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1225, realises753⟩
-- 10001110000010000000101: open-extension(product(half-disc, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness754 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises754 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  Core.mk_realises 5247089 (dec_true fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_true fact1231) (dec_true fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_true fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_false fact1247) (dec_true fact1248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow754 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1249, realises754⟩
-- 00001000000111000000101: closed-extension(sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness770 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1250, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises770 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  Core.mk_realises 5257232 (dec_false fact1250) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_true fact1263) (dec_true fact1264) (dec_true fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_true fact1272) (dec_false fact1273) (dec_true fact1274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow770 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1275, realises770⟩
-- 10001000000111000000101: closed-extension(sum(helly-space, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness771 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1276, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises771 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  Core.mk_realises 5257233 (dec_true fact1276) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_true fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_true fact1289) (dec_true fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_true fact1299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow771 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1300, realises771⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1301, fact1302, fact1303, fact1304, fact1305, fact1307, fact1306, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1325⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_true fact1307) (dec_true fact1306) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_true fact1312) (dec_true fact1313) (dec_true fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1321) (dec_false fact1322) (dec_true fact1325)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1326, realises773⟩
-- 11001110000111000000101: product(helly-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness774 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1327, fact1328, fact1329, fact1330, fact454, fact1332, fact1331, fact1333, fact1334, fact1335, fact1336, fact467, fact469, fact471, fact482, fact484, fact486, fact1337, fact1338, fact490, fact493, fact497, fact1339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises774 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  Core.mk_realises 5257331 (dec_true fact1327) (dec_true fact1328) (dec_false fact1329) (dec_false fact1330) (dec_true fact454) (dec_true fact1332) (dec_true fact1331) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_true fact467) (dec_true fact469) (dec_true fact471) (dec_false fact482) (dec_false fact484) (dec_false fact486) (dec_false fact1337) (dec_false fact1338) (dec_false fact490) (dec_true fact493) (dec_false fact497) (dec_true fact1339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow774 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact501, realises774⟩
-- 00000000000000010000101: closed-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness810 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises810 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  Core.mk_realises 5275648 (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_true fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_true fact1360) (dec_false fact1361) (dec_true fact1362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow810 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1363, realises810⟩
-- 10000000000000010000101: sum(half-disc, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness811 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises811 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  Core.mk_realises 5275649 (dec_true fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_true fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_false fact1385) (dec_true fact1386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow811 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1387, realises811⟩
-- 00001000000000010000101: closed-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness812 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises812 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  Core.mk_realises 5275664 (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_true fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_true fact1408) (dec_false fact1409) (dec_true fact1410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow812 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1411, realises812⟩
-- 10001000000000010000101: closed-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness813 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises813 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  Core.mk_realises 5275665 (dec_true fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_true fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_false fact1433) (dec_true fact1434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow813 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1435, realises813⟩
-- 00001110000000010000101: sum(half-disc, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness814 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises814 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  Core.mk_realises 5275760 (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_true fact1441) (dec_true fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_true fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_true fact1456) (dec_false fact1457) (dec_true fact1458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow814 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1459, realises814⟩
-- 10001110000000010000101: closed-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness815 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) := ⟨fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises815 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  Core.mk_realises 5275761 (dec_true fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_true fact1465) (dec_true fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_true fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_true fact1480) (dec_false fact1481) (dec_true fact1482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow815 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)), inferInstance, fact1483, realises815⟩
-- 11111110000000010000101: half-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness816 : (TopologyByExample.TDSpace TopologyByExample.HalfDisc) ∧ (T1Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSpace TopologyByExample.HalfDisc) ∧ (T2Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.DSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.SoberSpace TopologyByExample.HalfDisc) ∧ (¬(AlexandrovDiscrete TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(CompactSpace TopologyByExample.HalfDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(PrespectralSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HalfDisc) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HalfDisc)) ∧ (¬(Finite TopologyByExample.HalfDisc)) ∧ (¬(Countable TopologyByExample.HalfDisc)) ∧ (FirstCountableTopology TopologyByExample.HalfDisc) ∧ (¬(SecondCountableTopology TopologyByExample.HalfDisc)) ∧ (BaireSpace TopologyByExample.HalfDisc) := ⟨fact193, fact192, fact196, fact191, fact264, fact1017, fact208, fact186, fact194, fact202, fact206, fact209, fact212, fact205, fact201, fact578, fact217, fact200, fact220, fact224, fact226, fact231, fact961⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises816 : Core.studyRow (TopologyByExample.HalfDisc) = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  Core.mk_realises 5275775 (dec_true fact193) (dec_true fact192) (dec_true fact196) (dec_true fact191) (dec_true fact264) (dec_true fact1017) (dec_true fact208) (dec_false fact186) (dec_false fact194) (dec_false fact202) (dec_false fact206) (dec_false fact209) (dec_false fact212) (dec_false fact205) (dec_false fact201) (dec_true fact578) (dec_false fact217) (dec_false fact200) (dec_false fact220) (dec_false fact224) (dec_true fact226) (dec_false fact231) (dec_true fact961)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow816 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HalfDisc), inferInstance, fact234, realises816⟩
-- 00000000000100010000101: closed-extension(sum(long-ray, hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness817 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1484, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises817 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  Core.mk_realises 5277696 (dec_false fact1484) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_true fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_true fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_false fact1507) (dec_true fact1508)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow817 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5277696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1509, realises817⟩
-- 00000000000010010000101: closed-extension(open-extension(sum(half-disc, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness818 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1510, fact1512, fact1514, fact1518, fact1511, fact1513, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1533, fact1534, fact1535, fact1536, fact1531, fact1537⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises818 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  Core.mk_realises 5279744 (dec_false fact1510) (dec_false fact1512) (dec_false fact1514) (dec_false fact1518) (dec_false fact1511) (dec_false fact1513) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_true fact1525) (dec_false fact1526) (dec_false fact1527) (dec_true fact1528) (dec_false fact1529) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_false fact1531) (dec_true fact1537)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow818 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1538, realises818⟩
-- 10000000000010010000101: open-extension(sum(half-disc, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness819 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1539, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises819 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  Core.mk_realises 5279745 (dec_true fact1539) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_true fact1552) (dec_false fact1553) (dec_false fact1554) (dec_true fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_false fact1561) (dec_true fact1562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow819 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1563, realises819⟩
-- 00001000000010010000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness820 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1564, fact1565, fact1567, fact1571, fact1572, fact1566, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1587, fact1588, fact1589, fact1590, fact1585, fact1591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises820 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  Core.mk_realises 5279760 (dec_false fact1564) (dec_false fact1565) (dec_false fact1567) (dec_false fact1571) (dec_true fact1572) (dec_false fact1566) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_false fact1580) (dec_false fact1581) (dec_true fact1582) (dec_false fact1583) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_true fact1590) (dec_false fact1585) (dec_true fact1591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow820 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1592, realises820⟩
-- 10001000000010010000101: closed-extension(open-extension(sum(half-disc, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness821 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1593, fact1605, fact1607, fact1610, fact1611, fact1606, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1625, fact1626, fact1627, fact1628, fact1623, fact1629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises821 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  Core.mk_realises 5279761 (dec_true fact1593) (dec_false fact1605) (dec_false fact1607) (dec_false fact1610) (dec_true fact1611) (dec_false fact1606) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_true fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621) (dec_false fact1622) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_false fact1623) (dec_true fact1629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow821 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1630, realises821⟩
-- 00001110000010010000101: open-extension(sum(half-disc, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness822 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1631, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises822 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  Core.mk_realises 5279856 (dec_false fact1631) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_true fact1644) (dec_false fact1645) (dec_false fact1646) (dec_true fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_true fact1652) (dec_false fact1653) (dec_true fact1654)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow822 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1655, realises822⟩
-- 10001110000010010000101: open-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness823 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) := ⟨fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises823 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  Core.mk_realises 5279857 (dec_true fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_true fact1660) (dec_true fact1661) (dec_true fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_true fact1668) (dec_false fact1669) (dec_false fact1670) (dec_true fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_true fact1676) (dec_false fact1677) (dec_true fact1678)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow823 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)), inferInstance, fact1679, realises823⟩
-- 00000000000110010000101: closed-extension(open-extension(sum(long-ray, hofmann-lawson-space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness824 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace))))) := ⟨fact1680, fact1682, fact1684, fact1688, fact1681, fact1683, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1703, fact1704, fact1705, fact1706, fact1701, fact1707⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises824 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))) = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  Core.mk_realises 5281792 (dec_false fact1680) (dec_false fact1682) (dec_false fact1684) (dec_false fact1688) (dec_false fact1681) (dec_false fact1683) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_true fact1694) (dec_true fact1695) (dec_false fact1696) (dec_false fact1697) (dec_true fact1698) (dec_false fact1699) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_true fact1706) (dec_false fact1701) (dec_true fact1707)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow824 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5281792 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.HofmannLawsonSpace)))), inferInstance, fact1708, realises824⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1709, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1709) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_true fact1714) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_true fact1721) (dec_true fact1722) (dec_true fact1723) (dec_false fact1724) (dec_true fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_true fact1730) (dec_false fact1731) (dec_true fact1732)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1733, realises839⟩
-- 10001000000111010000101: closed-extension(sum(helly-space, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness840 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1734, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises840 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  Core.mk_realises 5290001 (dec_true fact1734) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_true fact1739) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_true fact1746) (dec_true fact1747) (dec_true fact1748) (dec_false fact1749) (dec_true fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_true fact1755) (dec_false fact1756) (dec_true fact1757)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow840 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1758, realises840⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1759, fact1760, fact1761, fact1762, fact1763, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_true fact1763) (dec_true fact1765) (dec_true fact1766) (dec_false fact1767) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_true fact1771) (dec_true fact1772) (dec_true fact1773) (dec_false fact1774) (dec_true fact1775) (dec_false fact1776) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_true fact1780) (dec_false fact1781) (dec_true fact1782)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1783, realises841⟩
-- 11111110000111010000101: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness843 : (TopologyByExample.TDSpace TopologyByExample.Helly.Space) ∧ (T1Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.Helly.Space) ∧ (T2Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.DSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.Helly.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace TopologyByExample.Helly.Space) ∧ (LocallyCompactSpace TopologyByExample.Helly.Space) ∧ (¬(PrespectralSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (¬(SecondCountableTopology TopologyByExample.Helly.Space)) ∧ (BaireSpace TopologyByExample.Helly.Space) := ⟨fact503, fact452, fact473, fact451, fact453, fact1764, fact528, fact515, fact517, fact520, fact519, fact466, fact462, fact465, fact480, fact774, fact529, fact479, fact532, fact513, fact492, fact496, fact1324⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises843 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  Core.mk_realises 5290111 (dec_true fact503) (dec_true fact452) (dec_true fact473) (dec_true fact451) (dec_true fact453) (dec_true fact1764) (dec_true fact528) (dec_false fact515) (dec_false fact517) (dec_false fact520) (dec_false fact519) (dec_true fact466) (dec_true fact462) (dec_true fact465) (dec_false fact480) (dec_true fact774) (dec_false fact529) (dec_false fact479) (dec_false fact532) (dec_false fact513) (dec_true fact492) (dec_false fact496) (dec_true fact1324)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow843 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, fact500, realises843⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_true fact1795) (dec_false fact1796) (dec_false fact1797) (dec_false fact1798) (dec_true fact1799) (dec_false fact1800) (dec_false fact1801) (dec_false fact1802) (dec_false fact1803) (dec_true fact1804) (dec_true fact1805) (dec_true fact1806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact1807, realises958⟩
-- 00000000000110010000111: closed-extension(open-extension(hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness965 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1808, fact1810, fact1812, fact1816, fact1809, fact1811, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises965 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  Core.mk_realises 7378944 (dec_false fact1808) (dec_false fact1810) (dec_false fact1812) (dec_false fact1816) (dec_false fact1809) (dec_false fact1811) (dec_false fact1817) (dec_false fact1818) (dec_false fact1819) (dec_false fact1820) (dec_false fact1821) (dec_true fact1822) (dec_true fact1823) (dec_false fact1824) (dec_false fact1825) (dec_true fact1826) (dec_false fact1827) (dec_false fact1830) (dec_false fact1831) (dec_false fact1832) (dec_true fact1833) (dec_true fact1834) (dec_true fact1835)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow965 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1836, realises965⟩
-- 00000000000101000001110: product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1123 : (¬(TopologyByExample.TDSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T1Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T2Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(CompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (LocallyCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(PrespectralSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(Finite (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (Countable (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (FirstCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (SecondCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(BaireSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) := ⟨fact1842, fact1847, fact1853, fact1856, fact1858, fact1859, fact1861, fact1864, fact1866, fact1868, fact1870, fact1873, fact1877, fact1879, fact1881, fact1883, fact1885, fact1889, fact1891, fact1893, fact1897, fact1899, fact1900⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1123 : Core.studyRow (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  Core.mk_realises 3680256 (dec_false fact1842) (dec_false fact1847) (dec_false fact1853) (dec_false fact1856) (dec_false fact1858) (dec_false fact1859) (dec_false fact1861) (dec_false fact1864) (dec_false fact1866) (dec_false fact1868) (dec_false fact1870) (dec_true fact1873) (dec_false fact1877) (dec_true fact1879) (dec_false fact1881) (dec_false fact1883) (dec_false fact1885) (dec_false fact1889) (dec_false fact1891) (dec_true fact1893) (dec_true fact1897) (dec_true fact1899) (dec_false fact1900)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)), inferInstance, fact1903, realises1123⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
